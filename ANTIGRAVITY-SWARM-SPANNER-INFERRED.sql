-- INFERRED schema. Not taken from Google. Do not present this as observed.
-- Antigravity / Jetski native swarm board, Cloud Spanner backend (GoogleSQL dialect).
--
-- Sources this inference is built on:
--   * Go type metadata (board.Anchor, CreateSpec, JoinRequest, AddMembersRequest, NewMember,
--     PostRequest, Member, MemberState, Message, Control, Channel) in language_server 2.41.1
--   * The board.Store (23 methods) and board.RemoteStore (Join, Kill) interfaces
--   * Real local files (swarm.json, members.json, board.jsonl): 10 swarms on 2 hosts
--   * Strings in the binary: "this swarm is not on the Spanner board, or this LS has no node id",
--     "cannot join: the Spanner board is not ready"
-- Not recovered: table names, key order, indexes, interleaving, TTL, change streams.
-- Neither build examined contains Spanner client code (the reconstruction calls it "compiled out").
-- Each column is tagged with a confidence level:
--   [F] the field exists in the Go type
--   [B] behavior seen in local files
--   [I] Spanner idiom assumed by us

-- One row per swarm. Head is a counter in the swarm row, because observed sequence numbers have no gaps [B].
CREATE TABLE Swarms (
  SwarmId                    STRING(MAX) NOT NULL,   -- [F] = the coordinator's conversation ID [B]
  Title                      STRING(MAX),            -- [F] Roster.Title / SetTitle
  CoordinatorConversationId  STRING(MAX) NOT NULL,   -- [F] CreateSpec
  CoordinatorModel           STRING(MAX),            -- [F] CreateSpec
  CreatorNodeId              STRING(MAX),            -- [F] CreateSpec.NodeID (host/LS identity)
  Head                       INT64 NOT NULL,         -- [I] last assigned Seq (Store.Head)
  CreatedAt                  TIMESTAMP NOT NULL OPTIONS (allow_commit_timestamp=true), -- [F] Anchor.CreatedAt
  DeletedAt                  TIMESTAMP,              -- [I] registry keeps "tombstones" and "deleted remote board"
) PRIMARY KEY (SwarmId);

-- Roster. Name is the key, because killed names cannot be reused [B].
CREATE TABLE Members (
  SwarmId             STRING(MAX) NOT NULL,
  Name                STRING(MAX) NOT NULL,          -- [F] map key in Roster.Members
  ConversationId      STRING(MAX) NOT NULL,          -- [F]
  Role                STRING(MAX) NOT NULL,          -- [F] coordinator|worker
  AddedBy             STRING(MAX),                   -- [F]
  NodeId              STRING(MAX),                   -- [F] host running this member
  OwnerKind           STRING(MAX),                   -- [F] e.g. human vs agent (kill refuses human-owned)
  OwnerLabel          STRING(MAX),                   -- [F]
  DesiredState        STRING(32),                    -- [F] RUNNING|KILLED (written by Kill/KillMembers)
  Phase               STRING(32),                    -- [F] RUNNING|KILLED|… (acknowledged by host)
  DesiredModel        STRING(MAX),                   -- [F] SetMemberModel
  AppliedModel        STRING(MAX),                   -- [F] ModelApplied
  WorkspaceMode       STRING(16),                    -- [F] inherit|share|branch
  Workspace           STRING(MAX),                   -- [F]
  Channels            ARRAY<STRING(MAX)>,            -- [F]
  WakeMode            STRING(32),                    -- [F] mentions|working|…  (MemberState)
  WaitSince           INT64,                         -- [F] seq
  LastReadSeq         INT64,                         -- [F] seq
  LastNudgedSeq       INT64,                         -- [F] seq
  LastParkBlockedSeq  INT64,                         -- [F] seq
  UpdatedAt           TIMESTAMP OPTIONS (allow_commit_timestamp=true), -- [F] json:"-" yet the viewer reads updated_at
) PRIMARY KEY (SwarmId, Name),
  INTERLEAVE IN PARENT Swarms ON DELETE CASCADE;     -- [I]

CREATE UNIQUE INDEX MembersByConversation ON Members (SwarmId, ConversationId); -- [I] Join/lookup by conv

-- Append-only board log.
CREATE TABLE Messages (
  SwarmId    STRING(MAX) NOT NULL,
  Seq        INT64 NOT NULL,                         -- [F][B] gapless, starts at 1
  Agent      STRING(MAX) NOT NULL,                   -- [F] author name
  ActorConv  STRING(MAX),                            -- [F] PostRequest.ActorConv
  Text       STRING(MAX) NOT NULL,                   -- [F]
  Kind       STRING(32),                             -- [F] brief|…; empty for ordinary posts [B]
  Channel    STRING(MAX),                            -- [F]
  RequestId  STRING(64),                             -- [F][B] UUID on all 806 local messages
  Control    JSON,                                   -- [F] {op,channel,topic,channels,members,prev,next}
  Time       TIMESTAMP NOT NULL OPTIONS (allow_commit_timestamp=true), -- [F] Message.Time
) PRIMARY KEY (SwarmId, Seq),
  INTERLEAVE IN PARENT Swarms ON DELETE CASCADE;     -- [I]

-- Idempotency for Post and AddMembers. The file store calls findRequest in both [F].
CREATE UNIQUE NULL_FILTERED INDEX MessagesByRequest ON Messages (SwarmId, RequestId); -- [I]
-- Filtered reads (SinceIn/LatestIn/VisibleAfter, by member or channel)
CREATE INDEX MessagesByChannel ON Messages (SwarmId, Channel, Seq);                    -- [I]

CREATE TABLE Channels (
  SwarmId    STRING(MAX) NOT NULL,
  Name       STRING(MAX) NOT NULL,                   -- [F]
  Topic      STRING(MAX),                            -- [F]
  CreatedBy  STRING(MAX) NOT NULL,                   -- [F]
  Archived   BOOL,                                   -- [F]
) PRIMARY KEY (SwarmId, Name),
  INTERLEAVE IN PARENT Swarms ON DELETE CASCADE;     -- [I]

-- Likely transactions (inferred from the method shape):
--   Create      : INSERT Swarms(Head=0) + Members(coordinator)            -- 1 RW txn
--   AddMembers  : read Head, dedupe RequestId, INSERT Members..., INSERT Messages(kind=brief, Seq=Head+1),
--                 UPDATE Swarms.Head                                        -- 1 RW txn
--   Post        : dedupe RequestId, Seq=Head+1, INSERT Messages, UPDATE Head -- 1 RW txn
--   UpdateMember: read-modify-write of the MemberState columns              -- 1 RW txn
--   Kill / KillMembers: UPDATE Members SET DesiredState='KILLED' (no message row) [B: head unchanged]
--   Subscribe / --watch: polling or a change stream on Messages+Members      -- unknown
-- Local client stub: swarm.json {version, backend:"spanner", swarm_id, db:"projects/../instances/../databases/.."}

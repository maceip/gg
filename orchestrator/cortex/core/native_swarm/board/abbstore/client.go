// client.go — the exported abb client for the board's task/lease half,
// the surface board.Store does not carry: creating and claiming work with
// exclusive leases, fenced checkpoints (notes), completion, release,
// block-on-question, and parked idle waits. This is the seam the
// reconstitution's remote members live on — the original's split of
// "execute locally, coordinate on the board", with the board reachable
// from any machine:
//
//	"join makes this conversation a worker of an existing swarm on the
//	 Spanner board"
//	"Members on other machines may run as another identity"
//
// abb's task contract carries the cross-machine liveness story in the
// board itself: claims are exclusive leases behind fences, notes renew,
// a hard-killed worker's lease lapses to a successor, and stripping a
// killed member's grants ends its access server-side.
package abbstore

import (
	"context"
	"errors"
	"fmt"
	"net/http"
	"strings"
	"time"
)

// Stable abb refusal codes (contract: ok:false with err (stable code)).
const (
	CodeNoGrant   = "no_grant"   // op needs grants the actor no longer holds
	CodeBadKey    = "bad_key"    // key not recognised
	CodeNoKey     = "no_key"     // no key presented
	CodeNoneReady = "none_ready" // claim: no ready task matches
	CodeNotHolder = "not_holder" // fence dead: lease expired, revoked or released
)

// MaxEventWait — abb contract: events wait_s max 50.
const MaxEventWait = 50 * time.Second

// IsCode — true when err is an abb refusal with this stable code.
func IsCode(err error, code string) bool {
	var oe *OpError
	return errors.As(err, &oe) && oe.Code == code
}

// IsKilled — the caller's identity is no longer usable on the board:
// grants stripped (the abb-native reading of the recovered kill) or the
// key itself dead.
func IsKilled(err error) bool {
	return IsCode(err, CodeNoGrant) || IsCode(err, CodeBadKey) || IsCode(err, CodeNoKey)
}

// IsNoneReady — claim found nothing to take.
func IsNoneReady(err error) bool { return IsCode(err, CodeNoneReady) }

// IsFenceLost — the lease is gone; done/release under the old fence will
// fail too (fencing is never reused on a board).
func IsFenceLost(err error) bool { return IsCode(err, CodeNotHolder) }

// Client — one abb identity (URL + key) over the same HTTP contract as
// the Store. Key "" = unauthenticated ops (open/join).
type Client struct {
	url string
	key string
	hc  *http.Client
}

// NewClient — a client bound to one key; url "" means the production
// board (https://outbox.sh).
func NewClient(url, key string) *Client {
	url = strings.TrimRight(url, "/")
	if url == "" {
		url = DefaultURL
	}
	return &Client{url: url, key: key, hc: &http.Client{Timeout: 90 * time.Second}}
}

// URL / Key — the bound endpoint and identity (Key is a live secret).
func (c *Client) URL() string { return c.url }
func (c *Client) Key() string { return c.key }

// Call — one abb op.
func (c *Client) Call(op string, args map[string]any) (map[string]any, error) {
	return c.CallCtx(context.Background(), op, args)
}

// CallCtx — one abb op with a context: a member's shutdown reaches its
// parked events wait instead of waiting out the hold.
func (c *Client) CallCtx(ctx context.Context, op string, args map[string]any) (map[string]any, error) {
	return doCallCtx(ctx, c.hc, c.url, c.key, op, args)
}

// WhoAmI — the `me` op projected: actor id, board id.
func (c *Client) WhoAmI() (actor, board string, err error) {
	rep, err := c.Call("me", nil)
	if err != nil {
		return "", "", err
	}
	you := rMap(rep, "you")
	if rStr(you, "id") == "" {
		return "", "", fmt.Errorf("abb me: malformed reply (you.id missing)")
	}
	return rStr(you, "id"), rStr(rMap(rep, "board"), "id"), nil
}

// MakeTask — the `task` op (grant task): post claimable work. Returns the
// task id ("t<n>").
func (c *Client) MakeTask(title, body string, labels []string) (string, error) {
	args := map[string]any{"title": title}
	if body != "" {
		args["body"] = body
	}
	if len(labels) > 0 {
		args["labels"] = labels
	}
	rep, err := c.Call("task", args)
	if err != nil {
		return "", err
	}
	id := rStr(rMap(rep, "task"), "id")
	if id == "" {
		return "", fmt.Errorf("abb task: malformed reply (task.id missing)")
	}
	return id, nil
}

// InviteMember — mint a 1-use join invite with abb's default grants
// (read,post,task,work). The give text is abb's handoff blurb, with the
// member's name substituted for the role placeholder.
func (c *Client) InviteMember(name string) (inviteCode, give string, err error) {
	rep, err := c.Call("invite", map[string]any{"uses": 1, "ttl_s": 86400})
	if err != nil {
		return "", "", err
	}
	code := rStr(rep, "invite")
	if code == "" {
		return "", "", fmt.Errorf("abb invite: malformed reply (invite missing)")
	}
	give = rStr(rep, "give")
	if name != "" {
		give = strings.ReplaceAll(give, "<your-role>", name)
	}
	return code, give, nil
}

// Join — the `join` op, run on the member's own machine: redeem the
// invite and own the key it returns ("key is shown once and is your only
// identity on this board"). The client's key must be "".
func (c *Client) Join(invite, name string) (key, actor, board string, err error) {
	if invite == "" {
		return "", "", "", fmt.Errorf("join: invite is required")
	}
	rep, err := c.Call("join", map[string]any{"invite": invite, "name": name})
	if err != nil {
		return "", "", "", err
	}
	k, you, b := rStr(rep, "key"), rStr(rep, "you"), rStr(rep, "board")
	if k == "" || b == "" {
		return "", "", "", fmt.Errorf("abb join: malformed reply (key/board missing)")
	}
	return k, you, b, nil
}

// ClaimedTask — a task taken with an exclusive lease.
type ClaimedTask struct {
	ID    string
	Title string
	Body  string
	Fence int64
	Lease time.Duration // renew at least this often or the lease lapses
}

// Claim — atomically take the oldest ready task (labels match ANY
// listed). session publishes where the running session can be found; the
// reconstitution points it at the member's control-plane URL — the
// recovered RemoteControlLocation concept, in miniature.
func (c *Client) Claim(labels []string, ttl time.Duration, session string) (*ClaimedTask, error) {
	args := map[string]any{}
	if len(labels) > 0 {
		args["labels"] = labels
	}
	if ttl > 0 {
		args["ttl_s"] = int(ttl.Seconds())
	}
	if session != "" {
		args["session"] = session
	}
	rep, err := c.Call("claim", args)
	if err != nil {
		return nil, err
	}
	tm := rMap(rep, "task")
	id, fence := rStr(tm, "id"), rInt(rep, "fence")
	if id == "" || fence == 0 {
		return nil, fmt.Errorf("abb claim: malformed reply (task.id/fence missing)")
	}
	t := &ClaimedTask{ID: id, Title: rStr(tm, "title"), Body: rStr(tm, "body"), Fence: fence, Lease: ttl}
	if secs := rInt(rep, "expires_in_s"); secs > 0 && t.Lease <= 0 {
		t.Lease = time.Duration(secs) * time.Second
	}
	return t, nil
}

// Renew — extend the lease without writing anything. ttl <= 0 keeps the
// previous ttl.
func (c *Client) Renew(id string, fence int64, ttl time.Duration) error {
	args := map[string]any{"id": id, "fence": fence}
	if ttl > 0 {
		args["ttl_s"] = int(ttl.Seconds())
	}
	_, err := c.Call("renew", args)
	return err
}

// Note — checkpoint with the fence: "Include what the next worker needs
// to continue." Saves the note and renews the lease.
func (c *Client) Note(id string, fence int64, body string) error {
	_, err := c.Call("note", map[string]any{"id": id, "fence": fence, "body": body})
	return err
}

// Done — finish the task; result is the outcome the lead and successors
// read.
func (c *Client) Done(id string, fence int64, result string) error {
	_, err := c.Call("done", map[string]any{"id": id, "fence": fence, "result": result})
	return err
}

// Release — give the task back to the pool with a reason.
func (c *Client) Release(id string, fence int64, reason string) error {
	_, err := c.Call("release", map[string]any{"id": id, "fence": fence, "reason": reason})
	return err
}

// Block — pause work with a question and end the claim: the task waits
// for an owner's answer instead of looping through failures.
func (c *Client) Block(id string, fence int64, ask string) error {
	_, err := c.Call("block", map[string]any{"id": id, "fence": fence, "ask": ask})
	return err
}

// TaskState — the `show` op projected: state and result ("" until done).
func (c *Client) TaskState(id string) (state, result string, err error) {
	rep, err := c.Call("show", map[string]any{"id": id})
	if err != nil {
		return "", "", err
	}
	t := rMap(rep, "task")
	if rStr(t, "id") == "" {
		return "", "", fmt.Errorf("abb show %s: malformed reply (task.id missing)", id)
	}
	return rStr(t, "state"), rStr(t, "result"), nil
}

// WaitReady — `events` filtered to task.ready with a held-open wait: one
// parked call instead of a poll storm (the server's own suggested fix).
// Returns the ack cursor to hand back on the next wait. Ctx cancellation
// interrupts the hold.
func (c *Client) WaitReady(ctx context.Context, ack int64, wait time.Duration) (int64, error) {
	if wait <= 0 || wait > MaxEventWait {
		wait = MaxEventWait
	}
	args := map[string]any{"types": []string{"task.ready"}, "wait_s": int(wait.Seconds())}
	if ack > 0 {
		args["ack"] = ack
	}
	rep, err := c.CallCtx(ctx, "events", args)
	if err != nil {
		return ack, err
	}
	return rInt(rep, "last"), nil
}

// AdminClient — a Client bound to the board's opening admin key: the
// lead's task surface (MakeTask / TaskState / InviteMember) over the same
// shared board the Store serves messages on.
func (s *Store) AdminClient() *Client {
	s.mu.Lock()
	url, key := s.url, s.admKey
	s.mu.Unlock()
	return NewClient(url, key)
}

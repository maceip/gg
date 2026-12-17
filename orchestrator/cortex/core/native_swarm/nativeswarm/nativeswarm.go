// Package nativeswarm reconstitutes
// google3/third_party/jetski/cortex/core/native_swarm/nativeswarm — the
// swarm tool layer (manageSwarmTool, postMessageTool, readBoardTool,
// swarmWaitTool and the swarm engine hooks live there in the binary).
//
// This file reconstitutes its backend seam, recovered verbatim:
//
//	nativeswarm.chooseBackend
//	nativeswarm.openBoard / openSwarm
//	nativeswarm.(*manageSwarmTool).boardPointer / boardRef — the reference
//	  handed to spawned workers so they can find the board
//	"spanner boards are not supported in this build: %w"
//	"unknown board backend %q, from a newer version: %w"
//
// The real binary's backends are the local file store
// (`.system_generated/swarm/board.jsonl`, per-workspace) and a cloud
// Spanner board for multi-host swarms ("`join` makes this conversation a
// worker of an existing swarm on the Spanner board"), with Spanner
// compiled but disabled in the analyzed build. This reconstitution keeps
// the in-process memory board as the default and adds abb — the agent
// bulletin board at outbox.sh — as the networked backend standing where
// Spanner stood. The file backend is not reconstituted; the components
// below note where its behavior is mirrored.
package nativeswarm

import (
	"fmt"

	"github.com/maceip/gg/orchestrator/cortex/core/native_swarm/board"
	"github.com/maceip/gg/orchestrator/cortex/core/native_swarm/board/abbstore"
)

// ChooseBackend — nativeswarm.chooseBackend. The recovered error strings
// are preserved exactly; the set of built backends is this build's.
func ChooseBackend(kind string, o board.BackendOptions) (board.Store, error) {
	switch kind {
	case board.BackendMemoryDefault, board.BackendMemory:
		return board.New(o.SwarmID), nil
	case board.BackendAbb:
		return abbstore.Open(o)
	case "spanner":
		return nil, fmt.Errorf("spanner boards are not supported in this build: %w",
			fmt.Errorf("no spanner client exists in this reconstitution"))
	default:
		return nil, fmt.Errorf("unknown board backend %q, from a newer version: %w",
			kind, fmt.Errorf("known backends: memory, abb"))
	}
}

package main

import (
	"fmt"
	"os"
	"sort"
	"strings"
)

// HeroNode is a mathematically exact quotient node aggregating 1..N real AST
// functions from 13-reconstituted. Every HeroEdge exists iff >=1 real AST edge
// connects a member of From to a member of To.
type HeroNode struct {
	ID          string   `json:"id"`
	D2ID        string   `json:"d2Id"`
	D2Path      string   `json:"d2Path"`
	Domain      string   `json:"domain"`
	Group       string   `json:"group"`
	Label       string   `json:"label"`
	Subtitle    string   `json:"subtitle,omitempty"`
	Hero        bool     `json:"hero"` // focal architectural centerpiece
	MemberCount int      `json:"memberCount"`
	Members     []string `json:"members"` // canonical Node.IDs
	InDegree    int      `json:"inDegree"`
	OutDegree   int      `json:"outDegree"`
}

type HeroEdge struct {
	From          string   `json:"from"`
	To            string   `json:"to"`
	Kind          string   `json:"kind"` // call, go, interface, ref
	Bootstrap     bool     `json:"bootstrap,omitempty"`
	CrossDomain   bool     `json:"crossDomain"`
	Weight        int      `json:"weight"` // number of underlying real AST edges
	InterfaceName string   `json:"interfaceName,omitempty"`
	Interfaces    []string `json:"interfaces,omitempty"`
}

type HeroGraph struct {
	Mode       string     `json:"mode"`
	SourceDir  string     `json:"sourceDir"`
	TotalNodes int        `json:"totalNodes"`
	TotalEdges int        `json:"totalEdges"`
	RawNodes   int        `json:"rawNodes"`
	RawEdges   int        `json:"rawEdges"`
	Nodes      []HeroNode `json:"nodes"`
	Edges      []HeroEdge `json:"edges"`
}

type heroSpec struct {
	id     string
	domain string
	group  string
	label  string
	hero   bool
}

// classifyHeroNode maps every single real AST Node in 13-reconstituted into
// its Cortex-hero architectural card (every one of the 260 nodes is mapped;
// zero nodes dropped or invented).
func classifyHeroNode(n Node) heroSpec {
	switch n.Pkg {
	case "cmd/jetskictl":
		switch n.Label {
		case "memberRunner.RunTask":
			// Thin runner adapter in cmd/jetskictl that invokes cortex.Manager for remote swarm tasks
			return heroSpec{"swarm_member", "swarm", "Native Swarm", "Remote Member Loop", false}
		case "gatewayModel.Complete", "promptsAdapter.CompleteJudgePrompt":
			// Thin adapters in cmd/jetskictl bridging cortex.Model & vetting.Completer into gateway.HTTPModel
			return heroSpec{"gw_adapters", "gateway", "Model Gateway", "Gateway Adapters", false}
		default:
			// All CLI entry & startup DI wiring (main, serve, memberCmd, buildManager, models, call)
			return heroSpec{"cli_bootstrap", "control_plane", "CLI", "jetskictl Bootstrap", true}
		}

	case "language_server":
		switch n.Name {
		case "Handler", "dispatch", "New", "writeJSON", "writeError", "logf", "orEmpty", "Methods":
			return heroSpec{"ls_http", "control_plane", "Control Plane", "Connect-JSON Handler", false}
		default:
			return heroSpec{"ls_invoke", "control_plane", "Control Plane", "Server.invoke (RPC)", true}
		}

	case "cortex":
		switch n.Label {
		case "Engine.RunTurn":
			return heroSpec{"cortex_runturn", "cortex_core", "Cortex Engine", "Engine.RunTurn", true}
		case "New", "Engine.SystemPrompt", "ParseToolCalls", "Engine.trace", "renderResult", "jsonMarshal", "jsonUnmarshal", "normalize":
			return heroSpec{"cortex_prompt_parse", "cortex_core", "Cortex Engine", "Prompt & ToolCall Parser", false}
		case "NewManager", "NewManagerWithBoard", "Manager.Config", "Manager.Engine", "Manager.SetBoard", "Manager.SetRemoteBoard", "Manager.SetModel", "Manager.SetTools", "Manager.SetAdmin", "Manager.RemoteArmed":
			return heroSpec{"cortex_mgr_init", "cortex_core", "Cascade Manager", "Manager Wiring", false}
		case "Manager.NewAgentConversation", "Manager.HandleUserInteraction":
			return heroSpec{"cortex_interact", "cortex_core", "Cascade Manager", "HandleUserInteraction", true}
		case "Manager.ForkConversation", "Manager.RevertToStep":
			return heroSpec{"cortex_branch", "cortex_core", "Cascade Manager", "Fork & RevertToStep", false}
		case "Manager.SaveTrajectory", "Manager.LoadTrajectory", "Manager.DeleteTrajectory", "Manager.GetTrajectory", "Manager.ConversationSummary", "Manager.ResidentTrajectoryCount":
			return heroSpec{"cortex_traj_api", "cortex_core", "Cascade Manager", "Trajectory API", false}
		case "Manager.InvokeSubagent", "Manager.ManageSubagents", "remoteMission":
			return heroSpec{"cortex_subagent_api", "cortex_core", "Cascade Manager", "Invoke & Manage Subagents", true}
		default:
			// EnsureSwarm, SwarmStatus, BoardPost, BoardRead, InviteMember
			return heroSpec{"cortex_swarm_api", "cortex_core", "Cascade Manager", "Swarm & Board RPCs", false}
		}

	case "cortex/trajectory":
		return heroSpec{"cortex_trajectory", "cortex_core", "Cortex State", "Trajectory Store", false}

	case "cortex/core/planexecute":
		return heroSpec{"cortex_planexecute", "cortex_core", "Cortex State", "PlanExecute State", false}

	case "cortex/config", "cortex/modelutils":
		return heroSpec{"cortex_config_tiers", "cortex_core", "Cortex State", "CascadeConfig & Tiers", false}

	case "cortex/policyguardian":
		return heroSpec{"pg_guardian", "policy_safety", "Safety Gate", "Guardian.Check", true}

	case "cortex/policyguardian/fastpath":
		switch n.Name {
		case "ClassifyShell", "classifyShell", "isRoutine", "hasShellHardDeny", "hasShellEscalate":
			return heroSpec{"fp_shell", "policy_safety", "FastPath", "ClassifyShell", false}
		default:
			return heroSpec{"fp_vet", "policy_safety", "FastPath", "VetFileWrite & Checks", false}
		}

	case "cortex/vetting":
		return heroSpec{"vetting_judge", "policy_safety", "Safety Gate", "Vetting.AskJudge", true}

	case "admin_controls":
		return heroSpec{"admin_overrides", "policy_safety", "Governance", "Admin Overrides", false}

	case "cortex/tools":
		if n.Label == "Registry.Dispatch" || n.Label == "New" || n.Label == "Registry.Register" || n.Label == "Registry.Names" || n.Label == "Registry.resolve" {
			return heroSpec{"tools_dispatch", "tools", "Tools", "Tools.Dispatch", true}
		}
		return heroSpec{"tools_builtins", "tools", "Tools", "read · write · search · exec", false}

	case "cortex/subagents":
		return heroSpec{"swarm_hub", "swarm", "Subagents", "Subagents.Hub (128 cap)", true}

	case "cortex/core/native_swarm/nativeswarm":
		return heroSpec{"swarm_backend", "swarm", "Native Swarm", "ChooseBackend", false}

	case "cortex/core/native_swarm/board":
		return heroSpec{"swarm_memboard", "swarm", "Native Swarm", "Memory Board", false}

	case "cortex/core/native_swarm/board/abbstore":
		return heroSpec{"swarm_abbstore", "swarm", "Native Swarm", "ABBStore (outbox.sh)", true}

	case "cortex/core/native_swarm/member":
		return heroSpec{"swarm_member", "swarm", "Native Swarm", "Remote Member Loop", false}

	case "gateway":
		switch n.Label {
		case "HTTPModel.Complete", "HTTPModel.resolveModel", "envOfTier":
			return heroSpec{"gw_complete", "gateway", "Model Gateway", "HTTPModel.Complete", true}
		case "HTTPModel.Catalog", "HTTPModel.openaiCatalog", "HTTPModel.anthropicCatalog", "HTTPModel.geminiCatalog":
			return heroSpec{"gw_catalog", "gateway", "Model Gateway", "HTTPModel.Catalog", false}
		default:
			return heroSpec{"gw_codecs", "gateway", "Model Gateway", "OpenAI · Anthropic · Gemini", false}
		}
	}

	return heroSpec{sanitizeD2Ident(n.Pkg), n.Domain, n.Pkg, n.Pkg, false}
}

func buildHeroGraph(cg CallGraph) HeroGraph {
	nodeToHero := map[string]string{}
	heroNodes := map[string]*HeroNode{}

	for _, n := range cg.Nodes {
		spec := classifyHeroNode(n)
		nodeToHero[n.ID] = spec.id
		hn, ok := heroNodes[spec.id]
		if !ok {
			d2id := sanitizeD2Ident(spec.id)
			hn = &HeroNode{
				ID:     spec.id,
				D2ID:   d2id,
				D2Path: fmt.Sprintf("arch.%s.%s", spec.domain, d2id),
				Domain: spec.domain,
				Group:  spec.group,
				Label:  spec.label,
				Hero:   spec.hero,
			}
			heroNodes[spec.id] = hn
		}
		hn.Members = append(hn.Members, n.ID)
		hn.MemberCount++
	}

	type pair struct{ from, to string }
	edgeAgg := map[pair]*HeroEdge{}
	ifaceSets := map[pair]map[string]bool{}
	kindRank := map[string]int{"ref": 1, "call": 2, "go": 3, "interface": 4}

	for _, e := range cg.Edges {
		hf := nodeToHero[e.From]
		ht := nodeToHero[e.To]
		if hf == "" || ht == "" || hf == ht {
			continue
		}
		p := pair{hf, ht}
		he, ok := edgeAgg[p]
		if !ok {
			cross := heroNodes[hf].Domain != heroNodes[ht].Domain
			he = &HeroEdge{
				From:        hf,
				To:          ht,
				Kind:        e.Kind,
				Bootstrap:   hf == "cli_bootstrap" && cross,
				CrossDomain: cross,
			}
			edgeAgg[p] = he
			ifaceSets[p] = map[string]bool{}
		} else if kindRank[e.Kind] > kindRank[he.Kind] {
			he.Kind = e.Kind
		}
		he.Weight++
		if e.InterfaceName != "" {
			ifaceSets[p][e.InterfaceName] = true
		}
	}

	var edges []HeroEdge
	for p, he := range edgeAgg {
		var ifaces []string
		for name := range ifaceSets[p] {
			ifaces = append(ifaces, name)
		}
		sort.Strings(ifaces)
		he.Interfaces = ifaces
		if len(ifaces) > 0 {
			he.InterfaceName = strings.Join(ifaces, ", ")
		}
		heroNodes[he.From].OutDegree++
		heroNodes[he.To].InDegree++
		edges = append(edges, *he)
	}
	sort.Slice(edges, func(i, j int) bool {
		if edges[i].From != edges[j].From {
			return edges[i].From < edges[j].From
		}
		return edges[i].To < edges[j].To
	})

	var nodes []HeroNode
	for _, hn := range heroNodes {
		sort.Strings(hn.Members)
		if hn.MemberCount > 1 {
			hn.Subtitle = fmt.Sprintf("%d funcs", hn.MemberCount)
		}
		nodes = append(nodes, *hn)
	}
	sort.Slice(nodes, func(i, j int) bool {
		if nodes[i].Domain != nodes[j].Domain {
			return nodes[i].Domain < nodes[j].Domain
		}
		return nodes[i].ID < nodes[j].ID
	})

	return HeroGraph{
		Mode:       "cortex-hero",
		SourceDir:  cg.SourceDir,
		TotalNodes: len(nodes),
		TotalEdges: len(edges),
		RawNodes:   cg.TotalNodes,
		RawEdges:   cg.TotalEdges,
		Nodes:      nodes,
		Edges:      edges,
	}
}

func writeHeroD2(path string, hg HeroGraph, theme Theme) error {
	var b strings.Builder

	b.WriteString("# Jet Ski 13-reconstituted — Cortex-Hero Architectural Call Graph (2x3 Center-Cortex Grid)\n")
	b.WriteString("# Mathematically projected from 260 real Go AST functions & 358 verified call edges.\n")
	b.WriteString("# Edit theme.json and run ./build.sh to restyle palette, typography, and weights.\n\n")
	b.WriteString("direction: right\n")
	if theme.Background != "" {
		fmt.Fprintf(&b, "style.fill: %q\n\n", theme.Background)
	}

	// Column-major order for D2 `grid-columns: 3` puts Cortex dead-center so every
	// primary runtime call path is a short, direct 1-hop bridge:
	//   Col 1: Control Plane & CLI (top)     | Workspace Tools (bottom)
	//   Col 2: CORTEX ENGINE & CASCADE (top) | Subagents & Native Swarm (bottom)
	//   Col 3: Model Gateway (top)           | Policy Guardian · Vetting · Admin (bottom)
	heroDomainOrder := []domainMeta{
		{"control_plane", "CONTROL PLANE & CLI", 1},
		{"tools", "WORKSPACE TOOLS", 2},
		{"cortex_core", "CORTEX ENGINE & CASCADE", 3},
		{"swarm", "SUBAGENTS & NATIVE SWARM", 4},
		{"gateway", "MODEL GATEWAY & PROVIDER CODECS", 5},
		{"policy_safety", "POLICY GUARDIAN · VETTING · ADMIN", 6},
	}

	byDom := map[string][]HeroNode{}
	for _, n := range hg.Nodes {
		byDom[n.Domain] = append(byDom[n.Domain], n)
	}

	b.WriteString("arch: \"\" {\n")
	b.WriteString("  grid-columns: 3\n")
	b.WriteString("  grid-gap: 88\n")
	b.WriteString("  style: {\n    fill: transparent\n    stroke: transparent\n  }\n\n")

	for _, dm := range heroDomainOrder {
		nodes := byDom[dm.Key]
		if len(nodes) == 0 {
			continue
		}
		dt := theme.Domains[dm.Key]
		title := dt.Title
		if title == "" {
			title = dm.Title
		}

		containerStrokeWidth := 3
		domainFontSize := 30
		if dm.Key == "cortex_core" {
			containerStrokeWidth = 5
			domainFontSize = 38
		}

		fmt.Fprintf(&b, "  %s: %q {\n", dm.Key, title)
		b.WriteString("    label.near: top-center\n")
		fmt.Fprintf(&b, "    style: {\n      fill: %q\n      stroke: %q\n      stroke-width: %d\n      border-radius: 20\n      font-color: %q\n      font-size: %d\n      bold: true\n    }\n\n",
			dt.ContainerFill, dt.ContainerStroke, containerStrokeWidth, dt.ContainerText, domainFontSize)

		for _, n := range nodes {
			displayLabel := n.Label
			if n.MemberCount > 1 {
				displayLabel = fmt.Sprintf("%s\n%d funcs", n.Label, n.MemberCount)
			}

			fmt.Fprintf(&b, "    %s: %q {\n", n.D2ID, displayLabel)
			if n.ID == "cortex_runturn" {
				fmt.Fprintf(&b, "      style: {\n        fill: %q\n        stroke: %q\n        stroke-width: 5\n        border-radius: 14\n        font-color: %q\n        font-size: 32\n        bold: true\n        shadow: true\n      }\n",
					dt.EntryFill, dt.EntryStroke, dt.EntryText)
			} else if n.Hero {
				fmt.Fprintf(&b, "      style: {\n        fill: %q\n        stroke: %q\n        stroke-width: 3\n        border-radius: 12\n        font-color: %q\n        font-size: 24\n        bold: true\n        shadow: true\n      }\n",
					dt.EntryFill, dt.EntryStroke, dt.EntryText)
			} else {
				fmt.Fprintf(&b, "      style: {\n        fill: %q\n        stroke: %q\n        stroke-width: 2\n        border-radius: 10\n        font-color: %q\n        font-size: 21\n      }\n",
					dt.NodeFill, dt.NodeStroke, dt.NodeText)
			}
			b.WriteString("    }\n")
		}
		b.WriteString("  }\n\n")
	}
	b.WriteString("}\n\n")

	b.WriteString("# --- AGGREGATED CALL FLOWS ---\n")
	nodeByID := map[string]HeroNode{}
	for _, n := range hg.Nodes {
		nodeByID[n.ID] = n
	}

	for _, e := range hg.Edges {
		fn := nodeByID[e.From]
		tn := nodeByID[e.To]

		if e.Bootstrap {
			// Whisper-quiet startup DI wiring so live runtime call paths remain clear
			fmt.Fprintf(&b, "%s -> %s {\n  style: {\n    stroke: \"#9C9286\"\n    stroke-width: 1\n    stroke-dash: 3\n    opacity: 0.42\n  }\n}\n",
				fn.D2Path, tn.D2Path)
			continue
		}

		edgeKey := "intra"
		switch {
		case e.Kind == "interface":
			edgeKey = "interface"
		case e.Kind == "go":
			edgeKey = "goroutine"
		case e.Kind == "ref":
			edgeKey = "ref"
		case e.CrossDomain:
			edgeKey = "crossDomain"
		default:
			edgeKey = "crossPkg"
		}
		et := theme.Edges[edgeKey]

		sw := et.Width
		if sw < 2 {
			sw = 2
		}
		if e.Weight >= 6 {
			sw = 5
		} else if e.Weight >= 3 {
			sw = 4
		} else if e.CrossDomain || e.Kind == "interface" {
			sw = 3
		}

		label := ""
		if e.Kind == "interface" && e.InterfaceName != "" {
			shortIface := strings.ReplaceAll(e.InterfaceName, "cortex.RemoteBoard", "RemoteBoard")
			shortIface = strings.ReplaceAll(shortIface, ", ", " + ")
			if e.Weight > 1 {
				label = fmt.Sprintf("%s ×%d", shortIface, e.Weight)
			} else {
				label = shortIface
			}
		} else if e.Weight >= 4 {
			label = fmt.Sprintf("×%d", e.Weight)
		}

		labelPart := ""
		if label != "" {
			labelPart = fmt.Sprintf(": %q", label)
		}

		fmt.Fprintf(&b, "%s -> %s%s {\n  style: {\n    stroke: %q\n    stroke-width: %d\n    opacity: %.2f\n",
			fn.D2Path, tn.D2Path, labelPart, et.Stroke, sw, et.Opacity)
		if et.Dash > 0 {
			fmt.Fprintf(&b, "    stroke-dash: %d\n", et.Dash)
		}
		if label != "" {
			fc := "#4A453F"
			if e.Kind == "interface" {
				fc = "#7A1F3D"
			}
			fmt.Fprintf(&b, "    font-color: %q\n    font-size: 17\n    bold: true\n", fc)
		}
		b.WriteString("  }\n}\n")
	}

	return os.WriteFile(path, []byte(b.String()), 0o644)
}

package main

import (
	"bytes"
	"encoding/json"
	"flag"
	"fmt"
	"go/ast"
	"go/importer"
	"go/parser"
	"go/token"
	"go/types"
	"io"
	"os"
	"os/exec"
	"path/filepath"
	"sort"
	"strings"
)

const modulePrefix = "google3/third_party/jetski"

type GoListPkg struct {
	ImportPath string   `json:"ImportPath"`
	Name       string   `json:"Name"`
	Dir        string   `json:"Dir"`
	GoFiles    []string `json:"GoFiles"`
	Imports    []string `json:"Imports"`
}

type Node struct {
	ID        string `json:"id"`
	D2ID      string `json:"d2Id"`
	D2Path    string `json:"d2Path"`
	Pkg       string `json:"pkg"`
	PkgName   string `json:"pkgName"`
	Domain    string `json:"domain"`
	Name      string `json:"name"`
	Receiver  string `json:"receiver,omitempty"`
	Label     string `json:"label"`
	File      string `json:"file"`
	Line      int    `json:"line"`
	EndLine   int    `json:"endLine"`
	Exported  bool   `json:"exported"`
	Kind      string `json:"kind"` // entry, exported, method, helper
	Signature string `json:"signature"`
	InDegree  int    `json:"inDegree"`
	OutDegree int    `json:"outDegree"`
}

type Edge struct {
	From          string `json:"from"`
	To            string `json:"to"`
	Kind          string `json:"kind"` // call, go, interface, ref
	CrossPackage  bool   `json:"crossPackage"`
	CrossDomain   bool   `json:"crossDomain"`
	InterfaceName string `json:"interfaceName,omitempty"`
	Count         int    `json:"count"`
	Lines         []int  `json:"lines"`
}

type PackageSummary struct {
	Pkg        string `json:"pkg"`
	PkgName    string `json:"pkgName"`
	Domain     string `json:"domain"`
	Files      int    `json:"files"`
	NodeCount  int    `json:"nodeCount"`
	Exported   int    `json:"exported"`
	Unexported int    `json:"unexported"`
}

type CallGraph struct {
	Module      string           `json:"module"`
	SourceDir   string           `json:"sourceDir"`
	TotalNodes  int              `json:"totalNodes"`
	TotalEdges  int              `json:"totalEdges"`
	CrossPkg    int              `json:"crossPkgEdges"`
	CrossDomain int              `json:"crossDomainEdges"`
	Packages    []PackageSummary `json:"packages"`
	Nodes       []Node           `json:"nodes"`
	Edges       []Edge           `json:"edges"`
}

func relPkg(importPath string) string {
	s := strings.TrimPrefix(importPath, modulePrefix)
	s = strings.TrimPrefix(s, "/")
	if s == "" {
		return "."
	}
	return s
}

func domainForPkg(pkg string) string {
	switch {
	case pkg == "cmd/jetskictl" || pkg == "language_server":
		return "control_plane"
	case pkg == "gateway":
		return "gateway"
	case pkg == "admin_controls" || strings.HasPrefix(pkg, "cortex/policyguardian") || pkg == "cortex/vetting":
		return "policy_safety"
	case pkg == "cortex/tools":
		return "tools"
	case pkg == "cortex/subagents" || strings.HasPrefix(pkg, "cortex/core/native_swarm"):
		return "swarm"
	default:
		return "cortex_core"
	}
}

func sanitizeD2Ident(s string) string {
	r := strings.NewReplacer(
		"/", "_",
		".", "_",
		"*", "",
		"(", "",
		")", "",
		"-", "_",
		" ", "_",
	)
	out := r.Replace(s)
	// Avoid D2 reserved keywords as bare identifiers
	switch strings.ToLower(out) {
	case "style", "shape", "label", "icon", "link", "tooltip", "class", "classes", "direction", "vars", "near", "width", "height", "top", "left", "grid-rows", "grid-columns", "layers", "scenarios", "steps", "source", "target", "title":
		return "fn_" + out
	}
	return out
}

func funcCanonicalID(fn *types.Func) (id, pkgRel, recvName, shortName string, ok bool) {
	if fn == nil || fn.Pkg() == nil {
		return "", "", "", "", false
	}
	imp := fn.Pkg().Path()
	if !strings.HasPrefix(imp, modulePrefix) {
		return "", "", "", "", false
	}
	pkgRel = relPkg(imp)
	shortName = fn.Name()
	sig, _ := fn.Type().(*types.Signature)
	if sig != nil && sig.Recv() != nil {
		rt := sig.Recv().Type()
		if ptr, isPtr := rt.(*types.Pointer); isPtr {
			rt = ptr.Elem()
		}
		if named, isNamed := rt.(*types.Named); isNamed {
			recvName = named.Obj().Name()
			return fmt.Sprintf("%s.(%s).%s", pkgRel, recvName, shortName), pkgRel, recvName, shortName, true
		}
	}
	return fmt.Sprintf("%s.%s", pkgRel, shortName), pkgRel, "", shortName, true
}

type memImporter struct {
	std  types.Importer
	pkgs map[string]*types.Package
}

func (m *memImporter) Import(path string) (*types.Package, error) {
	if p, ok := m.pkgs[path]; ok {
		return p, nil
	}
	return m.std.Import(path)
}

func listPackages(srcDir string) ([]GoListPkg, error) {
	cmd := exec.Command("go", "list", "-json", "./...")
	cmd.Dir = srcDir
	out, err := cmd.Output()
	if err != nil {
		return nil, fmt.Errorf("go list: %w", err)
	}
	var pkgs []GoListPkg
	dec := json.NewDecoder(bytes.NewReader(out))
	for {
		var p GoListPkg
		if err := dec.Decode(&p); err == io.EOF {
			break
		} else if err != nil {
			return nil, err
		}
		// Skip internal/abbtest unless actually imported by runtime packages
		if relPkg(p.ImportPath) == "internal/abbtest" {
			continue
		}
		pkgs = append(pkgs, p)
	}
	return pkgs, nil
}

func topoSort(pkgs []GoListPkg) ([]GoListPkg, error) {
	byPath := map[string]GoListPkg{}
	for _, p := range pkgs {
		byPath[p.ImportPath] = p
	}
	visited := map[string]int{} // 0=unvisited, 1=visiting, 2=done
	var order []GoListPkg
	var visit func(string) error
	visit = func(path string) error {
		switch visited[path] {
		case 1:
			return fmt.Errorf("import cycle at %s", path)
		case 2:
			return nil
		}
		visited[path] = 1
		p := byPath[path]
		for _, imp := range p.Imports {
			if _, internal := byPath[imp]; internal {
				if err := visit(imp); err != nil {
					return err
				}
			}
		}
		visited[path] = 2
		order = append(order, p)
		return nil
	}
	// Deterministic input order
	sort.Slice(pkgs, func(i, j int) bool { return pkgs[i].ImportPath < pkgs[j].ImportPath })
	for _, p := range pkgs {
		if err := visit(p.ImportPath); err != nil {
			return nil, err
		}
	}
	return order, nil
}

type DomainTheme struct {
	Title           string `json:"title"`
	ContainerFill   string `json:"containerFill"`
	ContainerStroke string `json:"containerStroke"`
	ContainerText   string `json:"containerText"`
	PkgFill         string `json:"pkgFill"`
	PkgStroke       string `json:"pkgStroke"`
	PkgText         string `json:"pkgText"`
	EntryFill       string `json:"entryFill"`
	EntryStroke     string `json:"entryStroke"`
	EntryText       string `json:"entryText"`
	NodeFill        string `json:"nodeFill"`
	NodeStroke      string `json:"nodeStroke"`
	NodeText        string `json:"nodeText"`
	InternalFill    string `json:"internalFill"`
	InternalStroke  string `json:"internalStroke"`
	InternalText    string `json:"internalText"`
}

type EdgeTheme struct {
	Stroke  string  `json:"stroke"`
	Width   int     `json:"width"`
	Opacity float64 `json:"opacity"`
	Dash    int     `json:"dash"`
}

type TypographyTheme struct {
	DomainFontSize    int `json:"domainFontSize"`
	PkgFontSize       int `json:"pkgFontSize"`
	HubFontSize       int `json:"hubFontSize"`
	NodeFontSize      int `json:"nodeFontSize"`
	InternalFontSize  int `json:"internalFontSize"`
	EdgeLabelFontSize int `json:"edgeLabelFontSize"`
}

type Theme struct {
	Name       string                 `json:"name"`
	Background string                 `json:"background"`
	Direction  string                 `json:"direction"`
	Pad        int                    `json:"pad"`
	Typography TypographyTheme        `json:"typography"`
	Domains    map[string]DomainTheme `json:"domains"`
	Edges      map[string]EdgeTheme   `json:"edges"`
}

func main() {
	srcDir := flag.String("src", "../13-reconstituted", "Path to 13-reconstituted Go module")
	themePath := flag.String("theme", "theme.json", "Path to JSON theme file")
	outJSON := flag.String("json", "callgraph.json", "Output JSON path")
	outD2 := flag.String("d2", "callgraph-full.d2", "Output full D2 path")
	outHeroJSON := flag.String("hero-json", "callgraph-cortex.json", "Output Cortex-hero JSON path")
	outHeroD2 := flag.String("hero-d2", "callgraph-cortex.d2", "Output Cortex-hero D2 path")
	flag.Parse()

	themeBytes, err := os.ReadFile(*themePath)
	if err != nil {
		fatal(fmt.Errorf("read theme %s: %w", *themePath, err))
	}
	var theme Theme
	if err := json.Unmarshal(themeBytes, &theme); err != nil {
		fatal(fmt.Errorf("parse theme %s: %w", *themePath, err))
	}

	absSrc, err := filepath.Abs(*srcDir)
	if err != nil {
		fatal(err)
	}

	pkgs, err := listPackages(absSrc)
	if err != nil {
		fatal(err)
	}
	ordered, err := topoSort(pkgs)
	if err != nil {
		fatal(err)
	}

	fset := token.NewFileSet()
	checkedPkgs := map[string]*types.Package{}
	pkgFiles := map[string][]*ast.File{}
	pkgInfos := map[string]*types.Info{}
	pkgMeta := map[string]GoListPkg{}

	imp := &memImporter{
		std:  importer.Default(),
		pkgs: checkedPkgs,
	}

	for _, p := range ordered {
		var files []*ast.File
		for _, gf := range p.GoFiles {
			full := filepath.Join(p.Dir, gf)
			f, err := parser.ParseFile(fset, full, nil, parser.ParseComments)
			if err != nil {
				fatal(fmt.Errorf("parse %s: %w", full, err))
			}
			files = append(files, f)
		}
		info := &types.Info{
			Types:      map[ast.Expr]types.TypeAndValue{},
			Defs:       map[*ast.Ident]types.Object{},
			Uses:       map[*ast.Ident]types.Object{},
			Selections: map[*ast.SelectorExpr]*types.Selection{},
		}
		conf := types.Config{
			Importer: imp,
		}
		tpkg, err := conf.Check(p.ImportPath, fset, files, info)
		if err != nil {
			fatal(fmt.Errorf("typecheck %s: %w", p.ImportPath, err))
		}
		checkedPkgs[p.ImportPath] = tpkg
		pkgFiles[p.ImportPath] = files
		pkgInfos[p.ImportPath] = info
		pkgMeta[p.ImportPath] = p
	}

	// Collect all concrete named types across the module for interface resolution.
	var concreteTypes []types.Type
	for _, p := range ordered {
		scope := checkedPkgs[p.ImportPath].Scope()
		for _, name := range scope.Names() {
			obj := scope.Lookup(name)
			tn, ok := obj.(*types.TypeName)
			if !ok {
				continue
			}
			if _, isIface := tn.Type().Underlying().(*types.Interface); isIface {
				continue
			}
			concreteTypes = append(concreteTypes, tn.Type())
			concreteTypes = append(concreteTypes, types.NewPointer(tn.Type()))
		}
	}

	// Collect all declared functions & methods.
	nodesByID := map[string]*Node{}
	funcObjToID := map[*types.Func]string{}
	pkgSummaries := map[string]*PackageSummary{}

	for _, p := range ordered {
		rp := relPkg(p.ImportPath)
		dom := domainForPkg(rp)
		ps := &PackageSummary{
			Pkg:     rp,
			PkgName: p.Name,
			Domain:  dom,
			Files:   len(p.GoFiles),
		}
		pkgSummaries[rp] = ps

		info := pkgInfos[p.ImportPath]
		for _, f := range pkgFiles[p.ImportPath] {
			for _, decl := range f.Decls {
				fd, ok := decl.(*ast.FuncDecl)
				if !ok || fd.Name == nil {
					continue
				}
				obj, ok := info.Defs[fd.Name].(*types.Func)
				if !ok || obj == nil {
					continue
				}
				id, pkgRel, recvName, shortName, ok := funcCanonicalID(obj)
				if !ok {
					continue
				}
				pos := fset.Position(fd.Pos())
				endPos := fset.Position(fd.End())
				relFile, _ := filepath.Rel(absSrc, pos.Filename)

				exported := ast.IsExported(shortName)
				kind := "helper"
				if (pkgRel == "cmd/jetskictl" && (shortName == "main" || shortName == "serve" || shortName == "memberCmd" || shortName == "models" || shortName == "call")) ||
					(pkgRel == "language_server" && (shortName == "Handler" || shortName == "dispatch" || shortName == "invoke")) {
					kind = "entry"
				} else if recvName != "" && exported {
					kind = "method_exported"
				} else if recvName != "" {
					kind = "method_internal"
				} else if exported {
					kind = "func_exported"
				}

				label := shortName
				if recvName != "" {
					label = recvName + "." + shortName
				}

				sigStr := types.TypeString(obj.Type(), func(other *types.Package) string {
					if other == nil {
						return ""
					}
					return other.Name()
				})

				node := &Node{
					ID:        id,
					D2ID:      sanitizeD2Ident(label),
					Pkg:       pkgRel,
					PkgName:   p.Name,
					Domain:    dom,
					Name:      shortName,
					Receiver:  recvName,
					Label:     label,
					File:      relFile,
					Line:      pos.Line,
					EndLine:   endPos.Line,
					Exported:  exported,
					Kind:      kind,
					Signature: sigStr,
				}
				nodesByID[id] = node
				funcObjToID[obj] = id
				ps.NodeCount++
				if exported {
					ps.Exported++
				} else {
					ps.Unexported++
				}
			}
		}
	}

	// Ensure unique D2ID within each package and populate full D2Path.
	pkgUsedD2 := map[string]map[string]int{}
	for _, n := range nodesByID {
		if pkgUsedD2[n.Pkg] == nil {
			pkgUsedD2[n.Pkg] = map[string]int{}
		}
		base := n.D2ID
		if c := pkgUsedD2[n.Pkg][base]; c > 0 {
			n.D2ID = fmt.Sprintf("%s_%d", base, c+1)
		}
		pkgUsedD2[n.Pkg][base]++
		n.D2Path = fmt.Sprintf("%s.%s.%s", n.Domain, sanitizeD2Ident(n.Pkg), n.D2ID)
	}

	type edgeKey struct {
		from string
		to   string
	}
	edgeMap := map[edgeKey]*Edge{}
	kindRank := map[string]int{"ref": 1, "interface": 2, "go": 3, "call": 4}

	addEdge := func(fromID, toID, kind, ifaceName string, line int) {
		if fromID == "" || toID == "" || fromID == toID {
			return
		}
		fnNode, ok1 := nodesByID[fromID]
		toNode, ok2 := nodesByID[toID]
		if !ok1 || !ok2 {
			return
		}
		k := edgeKey{from: fromID, to: toID}
		e, exists := edgeMap[k]
		if !exists {
			e = &Edge{
				From:          fromID,
				To:            toID,
				Kind:          kind,
				CrossPackage:  fnNode.Pkg != toNode.Pkg,
				CrossDomain:   fnNode.Domain != toNode.Domain,
				InterfaceName: ifaceName,
			}
			edgeMap[k] = e
		} else {
			if kindRank[kind] > kindRank[e.Kind] {
				e.Kind = kind
			}
			if e.InterfaceName == "" && ifaceName != "" {
				e.InterfaceName = ifaceName
			}
		}
		e.Count++
		foundLine := false
		for _, l := range e.Lines {
			if l == line {
				foundLine = true
				break
			}
		}
		if !foundLine {
			e.Lines = append(e.Lines, line)
		}
	}

	// Resolve interface method calls to real concrete implementations in 13-reconstituted.
	resolveInterfaceImpls := func(ifaceMethod *types.Func) ([]string, string) {
		sig, ok := ifaceMethod.Type().(*types.Signature)
		if !ok || sig.Recv() == nil {
			return nil, ""
		}
		recvType := sig.Recv().Type()
		iface, ok := recvType.Underlying().(*types.Interface)
		if !ok {
			return nil, ""
		}
		// Skip empty interface or stdlib generic error/fmt/io interfaces to avoid false-positive edges like Error()/String().
		if iface.NumMethods() == 0 {
			return nil, ""
		}
		ifaceName := types.TypeString(recvType, func(other *types.Package) string {
			if other == nil {
				return ""
			}
			return other.Name()
		})
		// Only resolve interfaces declared inside our own module!
		if named, isNamed := recvType.(*types.Named); isNamed {
			if named.Obj().Pkg() == nil || !strings.HasPrefix(named.Obj().Pkg().Path(), modulePrefix) {
				return nil, ""
			}
		} else {
			// Anonymous interface: only resolve if at least one method exists on our types
			// and it's not a trivial 1-method stdlib-like interface (String/Error/Close/Read/Write).
			switch ifaceMethod.Name() {
			case "Error", "String", "Close", "Read", "Write", "ServeHTTP":
				return nil, ""
			}
		}

		seen := map[string]bool{}
		var targets []string
		for _, ct := range concreteTypes {
			if !types.Implements(ct, iface) {
				continue
			}
			obj, _, _ := types.LookupFieldOrMethod(ct, true, ifaceMethod.Pkg(), ifaceMethod.Name())
			fn, ok := obj.(*types.Func)
			if !ok || fn == nil {
				continue
			}
			if tid, exists := funcObjToID[fn]; exists && !seen[tid] {
				seen[tid] = true
				targets = append(targets, tid)
			}
		}
		sort.Strings(targets)
		return targets, ifaceName
	}

	// Walk every function body to record direct calls, goroutine calls, interface calls, and function/method refs.
	for _, p := range ordered {
		info := pkgInfos[p.ImportPath]
		for _, f := range pkgFiles[p.ImportPath] {
			for _, decl := range f.Decls {
				fd, ok := decl.(*ast.FuncDecl)
				if !ok || fd.Body == nil {
					continue
				}
				callerObj, ok := info.Defs[fd.Name].(*types.Func)
				if !ok || callerObj == nil {
					continue
				}
				callerID, exists := funcObjToID[callerObj]
				if !exists {
					continue
				}

				// Track go-statement call exprs so we can tag them "go"
				goCalls := map[*ast.CallExpr]bool{}
				ast.Inspect(fd.Body, func(n ast.Node) bool {
					if gs, ok := n.(*ast.GoStmt); ok && gs.Call != nil {
						goCalls[gs.Call] = true
					}
					return true
				})

				// Track which idents/selectors are already handled as direct CallExpr.Fun
				handledFun := map[ast.Expr]bool{}

				ast.Inspect(fd.Body, func(n ast.Node) bool {
					ce, ok := n.(*ast.CallExpr)
					if !ok {
						return true
					}
					handledFun[ce.Fun] = true
					line := fset.Position(ce.Pos()).Line
					edgeKind := "call"
					if goCalls[ce] {
						edgeKind = "go"
					}

					switch fun := ce.Fun.(type) {
					case *ast.Ident:
						if obj, ok := info.Uses[fun].(*types.Func); ok {
							if tid, ok := funcObjToID[obj]; ok {
								addEdge(callerID, tid, edgeKind, "", line)
							}
						}
					case *ast.SelectorExpr:
						if sel, ok := info.Selections[fun]; ok {
							if obj, ok := sel.Obj().(*types.Func); ok {
								if tid, ok := funcObjToID[obj]; ok {
									addEdge(callerID, tid, edgeKind, "", line)
								} else {
									// Interface method call!
									targets, ifaceName := resolveInterfaceImpls(obj)
									for _, tid := range targets {
										addEdge(callerID, tid, "interface", ifaceName, line)
									}
								}
							}
						} else if obj, ok := info.Uses[fun.Sel].(*types.Func); ok {
							if tid, ok := funcObjToID[obj]; ok {
								addEdge(callerID, tid, edgeKind, "", line)
							}
						}
					}
					return true
				})

				// Also capture function/method values passed as callbacks/handlers (e.g. mux.HandleFunc(..., s.dispatch))
				ast.Inspect(fd.Body, func(n ast.Node) bool {
					switch expr := n.(type) {
					case *ast.SelectorExpr:
						if handledFun[expr] {
							return true
						}
						if sel, ok := info.Selections[expr]; ok {
							if obj, ok := sel.Obj().(*types.Func); ok {
								if tid, ok := funcObjToID[obj]; ok {
									addEdge(callerID, tid, "ref", "", fset.Position(expr.Pos()).Line)
								}
							}
						} else if obj, ok := info.Uses[expr.Sel].(*types.Func); ok {
							if tid, ok := funcObjToID[obj]; ok {
								addEdge(callerID, tid, "ref", "", fset.Position(expr.Pos()).Line)
							}
						}
					case *ast.Ident:
						if handledFun[expr] {
							return true
						}
						if obj, ok := info.Uses[expr].(*types.Func); ok {
							if tid, ok := funcObjToID[obj]; ok {
								addEdge(callerID, tid, "ref", "", fset.Position(expr.Pos()).Line)
							}
						}
					}
					return true
				})
			}
		}
	}

	// Compute degrees & assemble sorted output slices.
	var edges []Edge
	crossPkg, crossDom := 0, 0
	for _, e := range edgeMap {
		sort.Ints(e.Lines)
		nodesByID[e.From].OutDegree++
		nodesByID[e.To].InDegree++
		if e.CrossPackage {
			crossPkg++
		}
		if e.CrossDomain {
			crossDom++
		}
		edges = append(edges, *e)
	}
	sort.Slice(edges, func(i, j int) bool {
		if edges[i].From != edges[j].From {
			return edges[i].From < edges[j].From
		}
		return edges[i].To < edges[j].To
	})

	var nodes []Node
	for _, n := range nodesByID {
		nodes = append(nodes, *n)
	}
	sort.Slice(nodes, func(i, j int) bool {
		if nodes[i].Pkg != nodes[j].Pkg {
			return nodes[i].Pkg < nodes[j].Pkg
		}
		if nodes[i].Line != nodes[j].Line {
			return nodes[i].Line < nodes[j].Line
		}
		return nodes[i].ID < nodes[j].ID
	})

	var pkgList []PackageSummary
	for _, ps := range pkgSummaries {
		pkgList = append(pkgList, *ps)
	}
	sort.Slice(pkgList, func(i, j int) bool {
		return pkgList[i].Pkg < pkgList[j].Pkg
	})

	cg := CallGraph{
		Module:      modulePrefix,
		SourceDir:   "13-reconstituted",
		TotalNodes:  len(nodes),
		TotalEdges:  len(edges),
		CrossPkg:    crossPkg,
		CrossDomain: crossDom,
		Packages:    pkgList,
		Nodes:       nodes,
		Edges:       edges,
	}

	jb, err := json.MarshalIndent(cg, "", "  ")
	if err != nil {
		fatal(err)
	}
	if err := os.WriteFile(*outJSON, jb, 0o644); err != nil {
		fatal(err)
	}

	// Generate D2 file if requested
	if *outD2 != "" {
		if err := writeD2(*outD2, cg, theme); err != nil {
			fatal(err)
		}
	}

	// Generate Cortex-hero quotient graph (JSON + D2)
	hg := buildHeroGraph(cg)
	if *outHeroJSON != "" {
		hjb, err := json.MarshalIndent(hg, "", "  ")
		if err != nil {
			fatal(err)
		}
		if err := os.WriteFile(*outHeroJSON, hjb, 0o644); err != nil {
			fatal(err)
		}
	}
	if *outHeroD2 != "" {
		if err := writeHeroD2(*outHeroD2, hg, theme); err != nil {
			fatal(err)
		}
	}

	fmt.Printf("Extracted %d packages, %d nodes, %d edges (%d cross-pkg, %d cross-domain) -> Hero: %d nodes, %d edges\n",
		len(pkgList), len(nodes), len(edges), crossPkg, crossDom, hg.TotalNodes, hg.TotalEdges)
	for _, ps := range pkgList {
		fmt.Printf("  %-38s  domain=%-14s  files=%d  nodes=%3d (exported=%2d, internal=%2d)\n",
			ps.Pkg, ps.Domain, ps.Files, ps.NodeCount, ps.Exported, ps.Unexported)
	}
}

type domainMeta struct {
	Key   string
	Title string
	Order int
}

var domainOrder = []domainMeta{
	{"control_plane", "CONTROL PLANE & CLI", 1},
	{"cortex_core", "CORTEX ENGINE & CASCADE", 2},
	{"policy_safety", "POLICY GUARDIAN · VETTING · ADMIN", 3},
	{"tools", "WORKSPACE TOOLS", 4},
	{"swarm", "SUBAGENTS & NATIVE SWARM", 5},
	{"gateway", "MODEL GATEWAY & PROVIDER CODECS", 6},
}

func writeD2(path string, cg CallGraph, theme Theme) error {
	var b strings.Builder

	b.WriteString("# Jet Ski 13-reconstituted — Complete Static Call Graph\n")
	b.WriteString("# Generated directly from Go AST + go/types static analysis of ../13-reconstituted\n")
	b.WriteString("# Edit theme.json and run ./build.sh to restyle palette, typography, and edge weights.\n\n")
	if theme.Direction != "" {
		fmt.Fprintf(&b, "direction: %s\n", theme.Direction)
	} else {
		b.WriteString("direction: right\n")
	}
	if theme.Background != "" {
		fmt.Fprintf(&b, "style.fill: %q\n\n", theme.Background)
	}

	// Group nodes by domain -> pkg
	byDomPkg := map[string]map[string][]Node{}
	nodeD2Path := map[string]string{}
	for _, n := range cg.Nodes {
		if byDomPkg[n.Domain] == nil {
			byDomPkg[n.Domain] = map[string][]Node{}
		}
		byDomPkg[n.Domain][n.Pkg] = append(byDomPkg[n.Domain][n.Pkg], n)
	}

	typo := theme.Typography
	if typo.DomainFontSize == 0 {
		typo.DomainFontSize = 32
	}
	if typo.PkgFontSize == 0 {
		typo.PkgFontSize = 20
	}
	if typo.HubFontSize == 0 {
		typo.HubFontSize = 16
	}
	if typo.NodeFontSize == 0 {
		typo.NodeFontSize = 14
	}
	if typo.InternalFontSize == 0 {
		typo.InternalFontSize = 13
	}
	if typo.EdgeLabelFontSize == 0 {
		typo.EdgeLabelFontSize = 12
	}

	// Emit domain containers -> package containers -> function nodes
	for _, dm := range domainOrder {
		pkgsMap := byDomPkg[dm.Key]
		if len(pkgsMap) == 0 {
			continue
		}
		dt := theme.Domains[dm.Key]
		title := dt.Title
		if title == "" {
			title = dm.Title
		}

		var pkgNames []string
		for pk := range pkgsMap {
			pkgNames = append(pkgNames, pk)
		}
		sort.Strings(pkgNames)

		fmt.Fprintf(&b, "%s: %q {\n", dm.Key, title)
		fmt.Fprintf(&b, "  style: {\n    fill: %q\n    stroke: %q\n    stroke-width: 3\n    border-radius: 16\n    font-color: %q\n    font-size: %d\n    bold: true\n  }\n\n",
			dt.ContainerFill, dt.ContainerStroke, dt.ContainerText, typo.DomainFontSize)

		for _, pk := range pkgNames {
			pkgKey := sanitizeD2Ident(pk)
			nodes := pkgsMap[pk]
			fmt.Fprintf(&b, "  %s: %q {\n", pkgKey, pk)
			fmt.Fprintf(&b, "    style: {\n      fill: %q\n      stroke: %q\n      stroke-width: 2\n      border-radius: 12\n      font-color: %q\n      font-size: %d\n      bold: true\n    }\n",
				dt.PkgFill, dt.PkgStroke, dt.PkgText, typo.PkgFontSize)

			for _, n := range nodes {
				fullPath := fmt.Sprintf("%s.%s.%s", dm.Key, pkgKey, n.D2ID)
				nodeD2Path[n.ID] = fullPath

				// Emphasize real entry points and high-connectivity hubs (degree >= 8)
				isHub := n.Kind == "entry" || (n.InDegree+n.OutDegree) >= 8

				fmt.Fprintf(&b, "    %s: %q {\n", n.D2ID, n.Label)
				switch {
				case isHub:
					fmt.Fprintf(&b, "      style: {\n        fill: %q\n        stroke: %q\n        stroke-width: 2\n        border-radius: 9\n        font-color: %q\n        font-size: %d\n        bold: true\n        shadow: true\n      }\n",
						dt.EntryFill, dt.EntryStroke, dt.EntryText, typo.HubFontSize)
				case n.Exported:
					fmt.Fprintf(&b, "      style: {\n        fill: %q\n        stroke: %q\n        stroke-width: 2\n        border-radius: 8\n        font-color: %q\n        font-size: %d\n      }\n",
						dt.NodeFill, dt.NodeStroke, dt.NodeText, typo.NodeFontSize)
				default:
					fmt.Fprintf(&b, "      style: {\n        fill: %q\n        stroke: %q\n        stroke-width: 1\n        stroke-dash: 4\n        border-radius: 7\n        font-color: %q\n        font-size: %d\n      }\n",
						dt.InternalFill, dt.InternalStroke, dt.InternalText, typo.InternalFontSize)
				}
				b.WriteString("    }\n")
			}
			b.WriteString("  }\n\n")
		}
		b.WriteString("}\n\n")
	}

	// Emit edges with semantic styling
	b.WriteString("# --- CALL EDGES ---\n")
	for _, e := range cg.Edges {
		fromPath := nodeD2Path[e.From]
		toPath := nodeD2Path[e.To]
		if fromPath == "" || toPath == "" {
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
		case e.CrossPackage:
			edgeKey = "crossPkg"
		}
		et := theme.Edges[edgeKey]

		labelPart := ""
		if e.Kind == "interface" && e.InterfaceName != "" {
			labelPart = fmt.Sprintf(": %q", e.InterfaceName)
		} else if e.Kind == "go" {
			labelPart = `: "go"`
		}

		fmt.Fprintf(&b, "%s -> %s%s {\n  style: {\n    stroke: %q\n    stroke-width: %d\n    opacity: %.2f\n",
			fromPath, toPath, labelPart, et.Stroke, et.Width, et.Opacity)
		if et.Dash > 0 {
			fmt.Fprintf(&b, "    stroke-dash: %d\n", et.Dash)
		}
		if e.Kind == "interface" {
			fmt.Fprintf(&b, "    font-color: \"#6F1B37\"\n    font-size: %d\n    italic: true\n", typo.EdgeLabelFontSize)
		} else if e.Kind == "go" {
			fmt.Fprintf(&b, "    font-color: \"#7E2E10\"\n    font-size: %d\n    bold: true\n", typo.EdgeLabelFontSize)
		}
		b.WriteString("  }\n}\n")
	}

	return os.WriteFile(path, []byte(b.String()), 0o644)
}

func fatal(err error) {
	fmt.Fprintf(os.Stderr, "error: %v\n", err)
	os.Exit(1)
}

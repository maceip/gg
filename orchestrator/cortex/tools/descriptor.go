package tools

// Descriptor — tool metadata carried by the registry: name, description, and
// the JSON schema of its arguments. Built-in tools predate descriptors; MCP
// tools arrive with a description and input schema from tools/list, and the
// system prompt renders the description when present.
type Descriptor struct {
	Name        string
	Description string
	InputSchema any
	// MCP marks tools served by an external MCP broker. PolicyGuardian
	// treats them as request-review rather than routine non-shell tools.
	MCP bool
}

// RegisterDescriptor registers a handler together with its descriptor.
func (r *Registry) RegisterDescriptor(d Descriptor, h Handler) {
	if d.Name == "" {
		return
	}
	r.Register(d.Name, h)
	if r.descriptors == nil {
		r.descriptors = map[string]Descriptor{}
	}
	r.descriptors[d.Name] = d
}

// Descriptor returns the descriptor for a registered tool, if any.
func (r *Registry) Descriptor(name string) (Descriptor, bool) {
	if r.descriptors == nil {
		return Descriptor{}, false
	}
	d, ok := r.descriptors[name]
	return d, ok
}

// Descriptors returns all registered descriptors in deterministic name order.
func (r *Registry) Descriptors() []Descriptor {
	out := make([]Descriptor, 0, len(r.handlers))
	for _, name := range r.Names() {
		if d, ok := r.Descriptor(name); ok {
			out = append(out, d)
		}
	}
	return out
}

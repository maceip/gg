# Third-party notices for the Armory release

Armory itself is licensed under Apache-2.0 (see `../LICENSE`). The packaged
offline corpus includes material from the following upstream projects at the
commits pinned in `../arsenal.lock.json`. Their licenses apply to those files,
not to Armory as a whole.

| Project | License | Notes |
|---|---|---|
| argus-validation-benchmarks | Apache-2.0 | Schema and benchmark manifests only. |
| ai-agent-attack-signatures | MIT | Main signature rules and Sigma index only. The optional AGPL rule pack is excluded by default. |
| apts-conformance | Apache-2.0 (harness schemas); CC BY-SA 4.0 (`standard/apts_requirements.json`) | Attribution and ShareAlike apply to the requirements data. |
| agentic-attack-detections | MIT | Contains detection material with caveats; see upstream README for "lead, not verdict" and exposure disclaimers. |
| Awesome-Offensive-AI-Agentic-Landscape | MIT | README index only. |
| impacket | Modified Apache 1.1 (Fortra) | `examples/*.py` indexed read-only; never imported or executed. |

The CPython runtime and Python/native dependencies bundled into a native
armory-mcp binary carry their own licenses (PSF, MIT/BSD/Apache, MPL-2.0 for
certifi, and the QuickJS license plus its attribution requirements). The
release builder records the exact locked dependency set and emits an SBOM plus
license inventory with every artifact.

No upstream source code is executed at build or runtime except the explicitly
reviewed Armory adapters; corpus inputs are parsed as data only.

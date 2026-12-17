# Braided Computational Topology

This repository holds the Jay's Graphic Arts static website, the Braided Computational Topology (BCT) research simulator (`braid_simulator/`), and the IROONLINK3 control-room dashboard.

**What the tests in this repository show (2026-12-17, Linux, Python 3.12, Node 22):** `python -m pytest -m "not performance"` → 270 passed; `python -m pytest -m performance` → 6 passed (timings on this sandbox only, not a performance guarantee); `cd IROONLINK3 && npm test` → 15 passed. Those tests exercise the simulator and the IROONLINK3 API. They do not exercise an AI-run business, invoicing, payment reconciliation, regulatory reporting or compliance, so this README makes no claim about those. The Brick 1 PostgreSQL migration tests in CI were not run here (no PostgreSQL in the sandbox).

---

## Website

The public-facing website lives at the root of this repository and is composed of four pages:

| Page | File | Description |
|---|---|---|
| Home | [`index.html`](index.html) | Hero, services overview, how-it-works, portfolio preview, reliability metrics, testimonials, and CTA |
| Services | [`services.html`](services.html) | Full service catalogue and transparent pricing tiers |
| Portfolio | [`portfolio.html`](portfolio.html) | Filterable project grid and a featured case study |
| Contact | [`contact.html`](contact.html) | Project brief submission form and FAQ |

### Assets

| Path | Contents |
|---|---|
| [`css/style.css`](css/style.css) | Full stylesheet (reset, layout, components, responsive) |
| [`css/fonts.css`](css/fonts.css) | Google Fonts import (Montserrat + Inter) |
| [`js/main.js`](js/main.js) | Navigation scroll behaviour, mobile menu, form handling, scroll animations |

### Deployment

The static website deploys to GitHub Pages through [`.github/workflows/deploy.yml`](.github/workflows/deploy.yml).

- Pushes to `main` that change the site files trigger a Pages deployment automatically
- You can also trigger the workflow manually from the GitHub Actions tab
- The deployed artifact includes the root website pages plus the `css/`, `js/`, and `docs/` directories
- The customer payment page is `pay.html`; it starts a server-created Stripe Checkout session and never handles card data directly
- Stripe and Supabase remain deployment-time dependencies documented in [`docs/STRIPE_SETUP.md`](docs/STRIPE_SETUP.md)
- If you later move the site to a custom domain, update `/robots.txt` and `/sitemap.xml` to use the new canonical URL

### Run locally

Open `index.html` directly in any modern browser, or serve the repository root with a static server:

```bash
# Python 3
python -m http.server 8080
# Then open http://localhost:8080
```

### Integrated local launch

The repository also includes the IROONLINK3 control-room backend in [`IROONLINK3/`](IROONLINK3) and a small desktop launcher that starts both the public site and the control room together.

```bash
# Install Python dev dependencies once
python -m pip install -e '.[dev]'

# Install or refresh the IROONLINK3 control-room dependencies when needed
cd IROONLINK3 && npm ci && cd ..

# Start the desktop launcher
jga-desktop
```

The launcher starts:

- the public website from the repository root on port `8080`
- the IROONLINK3 control room on port `3000`

Desktop launcher prerequisites:

- Python 3.10+ with `tkinter` available
- Node.js 18+
- free local ports for the website and control room

You can still run the control room on its own:

```bash
cd IROONLINK3
npm test
npm start
```

---

## Overview

Modern computers are largely built around trees, graphs, queues, stacks, and linear memory models.

This research investigates an additional architectural family: **Braided Computational Topology (BCT)**.

Rather than representing computation solely as state transitions, BCT explores whether executable braid topologies can preserve:

- Execution history
- Authority
- Verification
- Provenance
- Recovery pathways
- Deterministic replay

…without discarding structural information.

---

## Philosophy

> *Current computers ask: **Where did the data end up?***
>
> *Braided computing asks: **How did the data get there?***

Those are fundamentally different questions.

---

## Repository Structure

```
braided-computational-topology/
│
├── README.md
├── LICENSE
├── CITATION.cff
├── CODE_OF_CONDUCT.md
├── CONTRIBUTING.md
├── BRAIDED_TOPOLOGY_MANIFESTO.md
│
├── docs/
│   ├── WHITE_PAPER.md
│   ├── THESIS.md
│   ├── GLOSSARY.md
│   ├── FAQ.md
│   ├── ROADMAP.md
│   ├── TERMINOLOGY.md
│   ├── HISTORY.md
│   └── REFERENCES.md
│
├── mathematics/
│   ├── BRAID_GROUP_FOUNDATION.md
│   ├── EXECUTABLE_BRAIDS.md
│   ├── BRAID_OPERATIONS.md
│   ├── COMPUTATIONAL_TOPOLOGY.md
│   └── INVARIANTS.md
│
├── architecture/
│   ├── ISA.md
│   ├── MEMORY.md
│   ├── AUTHORITY.md
│   ├── VERIFICATION.md
│   ├── RECOVERY.md
│   ├── ROUTING.md
│   ├── EXECUTION.md
│   └── NODE_TYPES.md
│
├── research/
│   ├── OPEN_PROBLEMS.md
│   ├── FUTURE_WORK.md
│   ├── HYPOTHESES.md
│   ├── AI_APPLICATIONS.md
│   └── BENCHMARK_PLAN.md
│
├── implementation/
│   ├── prototype/
│   ├── simulator/
│   ├── examples/
│   └── benchmarks/
│
├── proofs/
├── tests/
└── papers/
```

---

## Core Laws

These ten laws govern the BCT architecture and are inherited by all subsystems.

| # | Law |
|---|---|
| 1 | No active state becomes trusted without verification. |
| 2 | Evidence is append-only. |
| 3 | Trusted state is reproducible. |
| 4 | Authority cannot be bypassed. |
| 5 | Recovery preserves evidence. |
| 6 | Every trusted state has deterministic recovery. |
| 7 | History is never discarded. |
| 8 | Verification precedes promotion. |
| 9 | Every module has explicit authority. |
| 10 | Governing laws remain immutable. |

---

## Major Concepts

### 1. Braided Topology

A computational topology composed of interacting strands that preserve execution relationships through structured crossings.

### 2. Executable Braids

Braids whose crossings perform computational work rather than serving as passive representations.

### 3. Instruction Families

| Family | Purpose | Status |
|---|---|---|
| Integrity | Verifies state transitions | Defined |
| Routing | Moves information through alternate verified paths | Defined |
| Recovery | Repairs damaged execution | Defined |
| Role Exchange | Transfers authority between strands | Defined |
| Authority | Determines permissions | Defined |
| Memory | Coordinates hot, warm, and cold state | Defined |
| Learning | Adaptive braid reconfiguration | Future research |
| Compression | Braid topology compression | Future research |

---

## Computational Layers

```
Input
  ↓
Authority
  ↓
Verification
  ↓
Execution
  ↓
Recovery
  ↓
Certification
  ↓
Persistence
  ↓
Evidence
```

---

## What Is Established vs. Original

| Established Mathematics (prior work) | Original Research (this project) |
|---|---|
| Braid groups (Artin, 1925) | Executable braid instruction families |
| Algebraic topology | Braided computational architecture |
| Graph theory | Computational braid taxonomy |
| Knot theory | Authority braids |
| Category theory | Verification braids |
| | Recovery braids |
| | Memory braid architecture |
| | Braid ISA |
| | Executable crossings |
| | Computational provenance through braid structures |

---

## Research Questions

1. Can braid topology preserve execution history better than conventional state machines?
2. Can executable braid operations improve recovery fidelity?
3. Can braid architectures improve verification completeness?
4. Can braid instruction families become a practical ISA?
5. Can AI reasoning benefit from specialized braid families?

---

## Current Status

**Classification:** Research Prototype  
**Maturity:** Executable architecture prototype  
**Organization:** JGA Enterprises  
**Researcher:** John E. Arenz, Mendota, Illinois

This is **not**:
- An operating system replacement
- A production runtime
- A commercial processor design

**Current focus:** formal models, benchmarks, independent validation, executable simulator.

---

## Documentation Index

| Document | Description |
|---|---|
| [Manifesto](BRAIDED_TOPOLOGY_MANIFESTO.md) | Entry point — why BCT, what is established, what is hypothetical |
| [White Paper](docs/WHITE_PAPER.md) | Full abstract and motivation |
| [Thesis](docs/THESIS.md) | Extended treatment of the research program |
| [Glossary](docs/GLOSSARY.md) | Definitions of all BCT terms |
| [Terminology](docs/TERMINOLOGY.md) | Precise language guide |
| [Roadmap](docs/ROADMAP.md) | Development milestones |
| [FAQ](docs/FAQ.md) | Common questions answered |
| [History](docs/HISTORY.md) | Development history of this research |
| [References](docs/REFERENCES.md) | Prior art and mathematical foundations |
| [Braid Group Foundation](mathematics/BRAID_GROUP_FOUNDATION.md) | Established mathematics |
| [Executable Braids](mathematics/EXECUTABLE_BRAIDS.md) | Original contribution |
| [Braid Operations](mathematics/BRAID_OPERATIONS.md) | Operational definitions |
| [Computational Topology](mathematics/COMPUTATIONAL_TOPOLOGY.md) | Topology framework |
| [Invariants](mathematics/INVARIANTS.md) | Computational invariant definitions |
| [ISA](architecture/ISA.md) | Braid instruction set architecture |
| [Memory](architecture/MEMORY.md) | Memory braid architecture |
| [Authority](architecture/AUTHORITY.md) | Authority braid model |
| [Verification](architecture/VERIFICATION.md) | Verification architecture |
| [Recovery](architecture/RECOVERY.md) | Recovery braid model |
| [Routing](architecture/ROUTING.md) | Routing braid model |
| [Execution](architecture/EXECUTION.md) | Execution model |
| [Node Types](architecture/NODE_TYPES.md) | Braid node taxonomy |
| [Open Problems](research/OPEN_PROBLEMS.md) | Unsolved research questions |
| [Future Work](research/FUTURE_WORK.md) | Planned research directions |
| [Hypotheses](research/HYPOTHESES.md) | Testable hypotheses |
| [AI Applications](research/AI_APPLICATIONS.md) | AI research directions |
| [Benchmark Plan](research/BENCHMARK_PLAN.md) | Evaluation methodology |

---

## Citation

```bibtex
@misc{arenz2026bct,
  author       = {Arenz, John E.},
  title        = {Braided Computational Topology: A Research Framework for Executable Braid Architectures},
  year         = {2026},
  version      = {1.0},
  organization = {JGA Enterprises},
  address      = {Mendota, Illinois},
  url          = {https://github.com/jgaos2026-gif/braided-computational-topology}
}
```

---

## License

This repository is licensed under the [MIT License](LICENSE).

---

## Motto

> *Computing remembers where it arrived. Braided Computing remembers how it arrived.*


## Run the tests

Run the Python test suite in one step: `./scripts/test.sh` (or `make test`). 276 tests passed on 2026-12-17 (Python 3.12).
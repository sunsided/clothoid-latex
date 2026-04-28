# clothoid-latex

[![License: EUPL-1.2](https://img.shields.io/badge/License-EUPL--1.2-blue.svg)](https://joinup.ec.europa.eu/collection/eupl/eupl-text-eupl-12)

LaTeX documentation for the [`clothoid`](https://crates.io/crates/clothoid) Rust
crate — a library for computing and fitting **Clothoids** (Euler spirals /
Cornu spirals).

## Document Contents

The PDF document (`tex/clothoid.pdf`) covers:

1. **Introduction** — What are clothoids, their history, and where they are used
   (railways, autonomous vehicles, CNC toolpaths, optics).
2. **Mathematical Foundation** — Fresnel integrals, parametric equations,
   direction angle, the general clothoid arc with linearly varying curvature,
   4th-order Runge–Kutta integration, and G² continuity.
3. **Visualizations** — Three TikZ/pgfplots figures:
   - Full Cornu spiral (Euler spiral)
   - Single clothoid arc with curvature profile
   - Comparison of arcs with different scaling parameters
   - Turn-angle vs. arc-length chart
4. **Path Traits** — Sampling at arc-length $s$ and parameter $t \in [0,1]$,
   tangent and heading, curvature, Frenet frame, point projection.
5. **Solvers** — The composite objective function, Nelder–Mead simplex method
   (with pseudocode), CMA-ES (with pseudocode), incremental segment escalation,
   and Rust API examples.

## Building the PDF

### Option A: Local LaTeX (requires TeX Live / MiKTeX with `biber`)

```bash
make pdf
```

The compiled PDF is written to `tex/clothoid.pdf`.

### Option B: Docker (no local LaTeX installation required)

```bash
make docker
```

This builds the Docker image from `Dockerfile` (based on
`texlive/texlive:latest`) and compiles the document inside a container,
writing the PDF to `tex/clothoid.pdf` via a bind mount.

### Manual compilation

```bash
cd tex
pdflatex -interaction=nonstopmode clothoid.tex
biber clothoid
pdflatex -interaction=nonstopmode clothoid.tex
pdflatex -interaction=nonstopmode clothoid.tex
```

## Repository Structure

```
clothoid-latex/
├── Dockerfile          # Reproducible build environment (TeX Live)
├── Makefile            # Build targets: pdf, docker, clean, distclean
├── README.md
└── tex/
    ├── clothoid.tex         # Main LaTeX document
    ├── references.bib       # BibLaTeX bibliography
    └── chapters/
        ├── 01_introduction.tex
        ├── 02_mathematical_foundation.tex
        ├── 03_visualizations.tex
        ├── 04_path_traits.tex
        └── 05_solvers.tex
```

## Source

The implementation being documented lives at
<https://github.com/sunsided/clothoid-rs>.
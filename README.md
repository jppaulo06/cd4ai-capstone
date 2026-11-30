# CD4AI: A Pattern for Continuous Evaluation of AI-Enabled Systems

Undergraduate Computer Science capstone thesis (MAC0499) at the Institute of
Mathematics, Statistics, and Computer Science, University of São Paulo
(IME-USP).

- **Author:** João Paulo Iasco
- **Supervisor:** Dr. Renato Cordeiro Ferreira
- **Co-supervisor:** Prof. Dr. Alfredo Goldman vel Lejbman

## Read Online / Download

- **Thesis PDF (English, 53 pages):** [cd4ai-thesis.pdf](cd4ai-thesis.pdf)
- **Presentation Poster (Portuguese, A1 vertical):** [poster/cd4ai-poster-a1.pdf](poster/cd4ai-poster-a1.pdf)

## Overview

Applications built around language foundation models can change behavior
rapidly through edits to prompts, retrieved context, tools, and orchestration
without retraining. Because outputs are probabilistic and user inputs are
open-ended, pre-deployment tests cannot anticipate every failure mode, and
growing evaluation suites make it hard to distinguish new regressions from
already known limitations.

This thesis formulates and examines **CD4AI** (*Continuous Delivery for
Artificial Intelligence*), a continuous delivery pattern organized around a
three-stage feedback loop:

1. **Evaluation** in the delivery pipeline (executing retained cases,
   interpreting results against previous behavior, and applying a team-defined
   delivery policy).
2. **Monitoring** during use (recording interactions and selecting candidates
   for review).
3. **Curation** (reviewing selected problems and turning them into reusable
   evaluation cases).

To study how these responsibilities appear in practice, the thesis combines an
inspectable reference implementation extending the publicly available assistant
**Divination** with a documentation-based analysis of three external tools and
workflows: **DeepEval + Confident AI**, **Braintrust**, and
**MLflow + Databricks**.

## Repository Structure

```text
.
├── cd4ai-thesis.pdf      # Compiled thesis PDF (English)
├── main.tex              # Thesis entry point
├── metadata.tex          # Title, author, supervisors, license, and keywords
├── references.bib        # Bibliography (BibLaTeX / Biber)
├── frontmatter/          # English abstract
├── chapters/             # Chapters 1–9 (01-introduction.tex .. 09-conclusion.tex)
├── figures/              # TikZ vector diagrams and Divination review UI capture
├── poster/               # A1 vertical presentation poster (PT-BR) and PDF
├── template/             # IME-USP LaTeX template files, license, and provenance
├── Makefile              # Build targets for the thesis PDF and poster
├── LICENSE               # CC BY 4.0 license notice
└── .latexmkrc            # latexmk configuration (pdfLaTeX + Biber + build/)
```

## Building

Requires a TeX Live installation with `pdflatex`, `biber`, `latexmk`,
`libertinus`, `tikz`, and `tcolorbox`.

```sh
make          # build thesis PDF (build/main.pdf and cd4ai-thesis.pdf)
make poster   # build A1 vertical poster (poster/cd4ai-poster-a1.pdf)
make all      # build both thesis PDF and poster
make clean    # remove intermediate build files
```

## License

- **Thesis text, figures, and poster:** [CC BY 4.0](LICENSE).
- **LaTeX template (`template/`):** MIT License — see
  [template/LICENSE](template/LICENSE) and
  [template/PROVENANCE.md](template/PROVENANCE.md).

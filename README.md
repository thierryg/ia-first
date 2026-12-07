# Artificial Intelligence — a technical introduction

The LinuX Maine session on Artificial Intelligence (Le Mans, May 7, 2025),
**translated into US technical English**, reviewed, and **expanded**: a slide
deck written in Markdown, a script that builds it into a 16:9 PDF, and the
illustrations extracted from the original talk.

What was added to the original:

- a full **History of AI** section — a timeline with dates and technical facts,
  from the McCulloch–Pitts neuron (1943) to the agentic era (2025);
- every slide translated into US technical English;
- illustrations and diagrams throughout, including the technical-annex gallery
  of infographics on LLMs, prompting, RAG, AI agents, MCP and the ecosystem.

## Contents

| Path | What it is |
|---|---|
| `slides/ia-first-slides.md` | **Source** of the deck (pandoc Markdown) |
| `slides/ia-first-slides.pdf` | Built deck (16:9) |
| `slides/build-slides.sh` | Markdown → HTML → PDF build script (pandoc + Chrome or WeasyPrint) |
| `slides/theme.css` | Slide layout and styles |
| `slides/images/` | Illustrations (extracted from the original PDF; third-party infographics credited on each slide) |
| `slides/diagrams/*.dot` | Graphviz diagrams, rendered to SVG at build time |
| `fr/` | The original French deck, kept for reference |

## Outline

1. **A history of AI** — dates and technical facts
2. **Foundations and classic techniques** — neural networks, genetic algorithms, fuzzy logic, qubits, expert systems, LISP, Prolog
3. **Understanding AI today** — definitions, terminology, LLMs, use cases, challenges
4. **Demo by example** — ChatGPT
5. **Reflections**
6. **Local AI** — llama.cpp, Ollama, Open WebUI, vLLM, LocalAI, PrivateGPT, and hardware guidance
7–8. **Technical annexes** — LLM internals, prompting, RAG, AI agents, MCP, vector databases, tools, security, further reading

## Building the slides

Requirements: `pandoc` (≥ 2.9), `graphviz`, `fonts-dejavu`, and Google
Chrome/Chromium (or WeasyPrint).

```sh
sudo apt install pandoc graphviz fonts-dejavu chromium   # Debian/Ubuntu
make            # -> slides/ia-first-slides.pdf
```

`make` runs `slides/build-slides.sh`, which reports every slide whose content
does not fit the page. Slide syntax (`## Title {.dense}`, `::: columns`,
`::: tip`, …) is documented at the top of `slides/build-slides.sh`.

## Credits and license

- Original presentation © Thierry GAYET, **LinuX Maine** association
  (<https://linuxmaine.org/>).
- The **technical annexes** reproduce third-party infographics collected for the
  original talk; each keeps the author/brand credit visible on the image, and the
  rights remain with their respective authors. They are included for educational,
  non-commercial use. If you intend to publish or redistribute this deck, review
  those third-party images first.

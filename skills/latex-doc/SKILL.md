---
name: latex-doc
description: Use when the user wants a PDF document, essay, report or poster written in LaTeX.
---

# LaTeX document

Compiles with Tectonic. No manual BibTeX step is needed.

## Steps

1. Check for `tectonic`. If missing, tell the user to run `brew install tectonic` and stop.
2. In the project folder, if no `.tex` file exists:
   - Copy `template.tex` from this skill's folder into the project as `main.tex`.
   - Copy `refs.bib` from this skill's folder into the project.
3. Write the content in `main.tex`. Add entries to `refs.bib` for every source.
4. Compile: `tectonic main.tex` (BibTeX runs automatically).
5. If compilation fails, read the log, fix the cause, and compile again.
6. Open the result: `open main.pdf`.

## Citations

- Numbered in-text citations: `\citep{key}` renders as [1].
- Bibliography style is `apalike` (APA-style entries), listed in citation order by the numbering.
- Every `\citep` key must exist in `refs.bib`.

## Figures

- Use `\begin{figure}` with `\label{fig:x}`.
- Refer to it inline as `(Figure~\ref{fig:x})`.

## Notes

- Keep the preamble unchanged unless the user asks for a layout change.
- Files also compile on Overleaf.

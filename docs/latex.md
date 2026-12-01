# LaTeX

Documents are written in LaTeX and compiled with Tectonic. Citations are numbered in the text, with an APA-style bibliography.

## Install

```bash
brew install tectonic
```

`scripts/install.sh` does this if it is missing.

## Compile

From the project folder, where `main.tex` lives:

```bash
tectonic main.tex
open main.pdf
```

Tectonic downloads missing packages and runs BibTeX automatically. You do not run `bibtex` by hand.

## Citations

The template uses natbib with numbers and the `apalike` style:

```latex
\usepackage[numbers]{natbib}
\bibliographystyle{apalike}
```

In the text, `\citep{rawls1993}` renders as `[1]`. The bibliography lists entries in APA format.

Add entries to `refs.bib`:

```bibtex
@book{rawls1993,
  author    = {Rawls, John},
  title     = {Political Liberalism},
  year      = {1993},
  publisher = {Columbia University Press}
}
```

## Figures

Label each figure and refer to it in the text:

```latex
\begin{figure}[h]
  \centering
  \includegraphics[width=0.6\linewidth]{plot.pdf}
  \caption{Turnout by district.}
  \label{fig:turnout}
\end{figure}
```

In the text: `(Figure~\ref{fig:turnout})`.

## Overleaf

The files compile on Overleaf with pdfLaTeX as well. Upload the folder, or copy `main.tex` and `refs.bib`. Overleaf uses its own BibTeX run, so no change is needed.

## Template

`skills/latex-doc/template.tex` is an 11pt A4 article with 2.5 cm margins, `lmodern`, `microtype`, `graphicx` and `hyperref`.

`new-project.sh --latex` copies the template and `refs.bib` into the new project as `main.tex` and `refs.bib`.

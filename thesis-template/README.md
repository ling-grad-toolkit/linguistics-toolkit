# KSU Thesis Template (LaTeX) — Linguistics edition

A LaTeX version of King Saud University's official Master's / PhD thesis
template, for students who would rather write their thesis in LaTeX. It
reproduces the KSU formatting and pre-wires the linguistics tools from the
*LaTeX for Linguistics* guide (numbered examples, glosses, trees, IPA).

> **Optional.** Using LaTeX for your thesis is entirely your choice — the
> official Word template is always fine.

## What it matches

Taken from KSU's official Word template: **US Letter** paper; **1 in**
margins with a **1.5 in left** (binding) margin; **Times New Roman 12 pt**;
**double-spaced** body; **roman** front-matter / **arabic** body page
numbers (top-right); and a **bilingual (English + Arabic)** title page and
abstract.

## How to make a PDF

This template must be built with **XeLaTeX** (not the usual pdfLaTeX), or the
fonts and the Arabic will not come out right. How you do that depends on
where you write.

### Writing online (easiest for beginners)

On **Overleaf** (or a similar online editor): open **Menu** (top-left) and
set **Compiler = XeLaTeX**. That's it — Overleaf also builds the reference
list for you automatically, and every package below is already installed.

### Writing on your own computer

Build with **latexmk**, which runs every step (including the reference list)
in the right order for you. This template ships with a `.latexmkrc` file, so:

- In a terminal:  `latexmk main.tex`
- In an editor (e.g. **VS Code** with the *LaTeX Workshop* extension): set
  the build recipe to **latexmk (XeLaTeX)** so saving rebuilds correctly.

You need a TeX distribution installed — **full MacTeX / TeX Live** or
**MiKTeX**. (A minimal install like BasicTeX also works, but may fetch a
missing package the first time.)

> **If your reference list comes out empty,** the bibliography tool
> (**biber**) didn't run. Use `latexmk` (or set the compiler to XeLaTeX on
> Overleaf) and it will — running XeLaTeX once on its own is not enough.
>
> *For the curious, a full manual build is*
> `xelatex main → biber main → xelatex main → xelatex main`*. latexmk just
> does this for you so you never type it.*

## Fonts

- **Body text** defaults to **TeX Gyre Termes**. KSU asks for Times New Roman,
  but that is a Microsoft font: it comes with Windows and Mac, yet it can't be
  shared freely, so free online editors like Overleaf don't have it. TeX Gyre
  Termes is a free font built to look identical to Times New Roman in print, so
  the template looks right *and* works everywhere with nothing to install. Only
  if you work locally *and* want the literal MS font, switch to
  `\setmainfont{Times New Roman}` (don't use it if you share the project
  online).
- **Arabic** uses **Amiri** (already on Overleaf). If you build locally and
  the Arabic looks wrong or missing, install Amiri (free) — or change `Amiri`
  in `main.tex` to another Arabic font you have, such as **Scheherazade New**
  or **Noto Naskh Arabic**.

## Reference style

Ships with **`authoryear`**, which is built into LaTeX and compiles
everywhere with nothing extra to install. It closely follows the **Unified
Style Sheet for Linguistics** (all authors spelled out in the reference list;
"et al." used in the text only for three or more authors).

Want the *exact* Unified Style Sheet? It needs the free `biblatex-unified`
add-on:

- **Online (Overleaf):** nothing to install.
- **Your own computer:** install it once — in a terminal, run
  `tlmgr install biblatex-unified`.

Then change `style=authoryear` → `style=unified` on the biblatex line in
`main.tex` (the *References* section there walks you through it).

## What to edit

1. The `\newcommand{...}` block under **"EDIT YOUR DETAILS HERE"** in
   `main.tex` — your title (English + Arabic), name, ID, degree, department,
   supervisor, year.
2. The abstract pages (English and `الخلاصة`).
3. The chapters in the body, and your sources in `references.bib`.

> **Arabic looks "flipped" in your editor?** Some editors draw Arabic
> left-to-right on screen. That's only the display — the PDF comes out
> correct (right-to-left). Don't retype the letters backwards to "fix" it;
> that actually breaks the text.

> **Adding sources to `references.bib`:** write each author as `Last, First`
> and join several with ` and ` — e.g.
> `author = {Bickel, Balthasar and Comrie, Bernard and Haspelmath, Martin}`.
> Don't put braces around a person's name (`{{Comrie, Bernard}}`): that marks
> it as an organization and the name comes out wrong.

## Files

- `main.tex` — the thesis (edit this).
- `references.bib` — your bibliography (sample entries inside).
- `img/` — images, including the KSU logo for the title page.
- `.latexmkrc` — local build settings (XeLaTeX + biber); leave as is.
- `.gitignore` — keeps generated build files out of the folder.

## Honest notes

- Builds end to end with **latexmk (XeLaTeX)**: no errors, and the citations
  resolve into a formatted reference list.
- A couple of harmless `bidi … patching \f@nch@@hfbox failed` warnings may
  appear — that's just bidi RTL-patching `fancyhdr`; page numbers still print
  top-right. Ignore them.
- **Verify the unit names** (department/college) on the title page against the
  Deanship's official English wording, and delete the unused degree option in
  `\Degree`.
- Built from the KSU template as downloaded in **2026**. Official formatting
  rules change: **verify against the current Deanship of Graduate Studies
  requirements before you submit.**

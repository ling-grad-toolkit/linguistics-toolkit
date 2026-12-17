# Build settings for this KSU thesis template.
# Ensures `latexmk` uses XeLaTeX and runs Biber for the biblatex bibliography,
# so references load anywhere (VS Code, command line, any editor) without
# remembering the xelatex -> biber -> xelatex -> xelatex sequence.
$pdf_mode = 5;       # 5 = XeLaTeX
$bibtex_use = 2;     # run biber/bibtex as needed (and on .bib changes)
# latexmk auto-detects biblatex and calls biber; this makes it explicit.
$biber = 'biber %O %S';

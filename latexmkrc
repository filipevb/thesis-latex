# latexmk: pdflatex + biber, main document main.tex
$pdf_mode = 1;
$pdflatex = 'pdflatex -interaction=nonstopmode -file-line-error -synctex=1 %O %S';
$bibtex_use = 2;          # biber; latexmk -c also removes the .bbl
@default_files = ('main.tex');
$biber = 'sh scripts/biber.sh %O %S';   # works around a biber failure in TeX Live 2025 on macOS

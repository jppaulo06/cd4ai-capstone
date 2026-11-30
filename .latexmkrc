@default_files = ('main.tex');
$pdf_mode = 1;
$out_dir = 'build';
$sleep_time = 0.2;
$pdflatex = 'pdflatex -synctex=1 -file-line-error -interaction=nonstopmode -halt-on-error %O %S';
$bibtex_use = 2;

# Resolve IME-USP template files stored under template/.
ensure_path( 'TEXINPUTS', './template//' );

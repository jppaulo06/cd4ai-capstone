.PHONY: pdf clean

pdf: cd4ai-poster-a1.pdf

cd4ai-poster-a1.pdf: cd4ai-poster-a1.tex qr-repo.tex divination-review-crop.png
	pdflatex -interaction=nonstopmode -halt-on-error cd4ai-poster-a1.tex
	pdflatex -interaction=nonstopmode -halt-on-error cd4ai-poster-a1.tex

clean:
	rm -f cd4ai-poster-a1.aux cd4ai-poster-a1.log cd4ai-poster-a1.out

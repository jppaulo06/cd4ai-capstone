.PHONY: pdf poster all watch clean

pdf:
	latexmk
	cp build/main.pdf cd4ai-thesis.pdf

poster:
	$(MAKE) -C poster

all: pdf poster

watch:
	latexmk -pvc -view=none

clean:
	latexmk -c
	$(MAKE) -C poster clean

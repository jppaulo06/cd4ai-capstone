.PHONY: pdf poster all watch clean

pdf:
	latexmk

poster:
	$(MAKE) -C poster

all: pdf poster

watch:
	latexmk -pvc -view=none

clean:
	latexmk -c
	$(MAKE) -C poster clean

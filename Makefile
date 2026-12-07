# Build the slide deck.
SLIDES_MD  := slides/ia-first-slides.md
SLIDES_PDF := slides/ia-first-slides.pdf

.PHONY: all slides clean
all: slides
slides: $(SLIDES_PDF)
$(SLIDES_PDF): $(SLIDES_MD) slides/theme.css slides/build-slides.sh $(wildcard slides/diagrams/*.dot slides/images/*)
	slides/build-slides.sh $(SLIDES_MD) $@
clean:
	rm -rf slides/build

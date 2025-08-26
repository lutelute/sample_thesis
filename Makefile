# Makefile for LaTeX thesis compilation
# Usage: make, make clean, make cleanall

# Main target
MAIN = main
TEX_FILES = $(wildcard *.tex) $(wildcard chapters/*/*.tex)
BIB_FILES = $(wildcard *.bib) $(wildcard chapters/*/references/*.bib)

# Default target
all: $(MAIN).pdf

# PDF generation
$(MAIN).pdf: $(TEX_FILES) $(BIB_FILES)
	@echo "Compiling LaTeX document..."
	@export PATH="/usr/local/texlive/2025/bin/universal-darwin:/usr/local/texlive/2024/bin/universal-darwin:$$PATH"; \
	if command -v latexmk >/dev/null 2>&1; then \
		latexmk -pdf $(MAIN).tex; \
	else \
		platex $(MAIN).tex && \
		pbibtex $(MAIN) && \
		platex $(MAIN).tex && \
		platex $(MAIN).tex && \
		dvipdfmx $(MAIN).dvi; \
	fi

# Clean intermediate files
clean:
	@echo "Cleaning intermediate files..."
	@rm -f *.aux *.bbl *.blg *.dvi *.fdb_latexmk *.fls *.log *.synctex.gz *.toc *.lof *.lot
	@find chapters -name "*.aux" -delete 2>/dev/null || true

# Clean all generated files
cleanall: clean
	@echo "Cleaning all generated files..."
	@rm -f $(MAIN).pdf

# Force rebuild
rebuild: cleanall all

# Help
help:
	@echo "Available targets:"
	@echo "  all      - Compile the thesis (default)"
	@echo "  clean    - Remove intermediate files"
	@echo "  cleanall - Remove all generated files"
	@echo "  rebuild  - Clean and rebuild everything"
	@echo "  help     - Show this help message"

.PHONY: all clean cleanall rebuild help
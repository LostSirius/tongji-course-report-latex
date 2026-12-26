# Makefile for the Tongji Course Report Template

###################
# Configuration
###################

# Basename of thesis
THESIS = main

# Accept exactly one supported engine, including for the implicit default goal.
ENGINE ?= -xelatex
ifneq ($(strip $(ENGINE)),-xelatex)
    ifneq ($(strip $(ENGINE)),-lualatex)
        $(error Choose ENGINE=-xelatex or ENGINE=-lualatex)
    endif
endif

# LaTeXmk options
# Set EXTRA_LATEXMK_OPT=-shell-escape only when minted=true is required.
EXTRA_LATEXMK_OPT ?=
LATEXMK_OPT = \
    -quiet \
    -file-line-error \
    -halt-on-error \
    -interaction=nonstopmode \
    -synctex=1 \
    -recorder \
	-usepretex="\listfiles" \
    $(EXTRA_LATEXMK_OPT) \
    $(ENGINE)

# Preview continuous mode options
LATEXMK_OPT_PVC = $(LATEXMK_OPT) -pvc

###################
# OS Detection
###################

ifdef SystemRoot
    OPEN = start ""
else ifeq ($(shell uname),Darwin)
    OPEN = open
else
    OPEN = xdg-open
endif

###################
# Targets
###################

.PHONY: all pvc view wordcount clean cleanall help FORCE_MAKE

# Default target
all: $(THESIS).pdf

# Force remake
$(THESIS).pdf: $(THESIS).tex FORCE_MAKE
	@echo "Building $(THESIS).pdf with $(ENGINE)..."
	@latexmk $(LATEXMK_OPT) $<

# Preview continuous mode
pvc: $(THESIS).tex
	@echo "Starting preview continuous mode..."
	@latexmk $(LATEXMK_OPT_PVC) $(THESIS)

# View PDF
view: $(THESIS).pdf
	@echo "Opening $(THESIS).pdf..."
	$(OPEN) $<

# TeXcount's WORD field excludes section headings, captions and equations.
wordcount: $(THESIS).tex
	@texcount -inc -total -ch-only -template="{ERRORS?INCOMPLETE - check TeXcount messages|Chinese characters in text: {WORD}?ERRORS}\n" "$<"
	@texcount -inc -total -chinese -template="{ERRORS?INCOMPLETE - check TeXcount messages|Chinese characters + words in text: {WORD}?ERRORS}\n" "$<"

# Clean auxiliary files
clean:
	@echo "Cleaning auxiliary files..."
	@latexmk -c -bibtex -silent $(THESIS).tex
	@echo "Clean complete."

# Clean all generated files
cleanall:
	@echo "Cleaning all generated files..."
	@latexmk -C -bibtex -silent $(THESIS).tex
	@echo "Clean complete."

# Help target
help:
	@echo "Available targets:"
	@echo "  all       - Build PDF (default)"
	@echo "  pvc       - Preview continuously"
	@echo "  view      - Open PDF"
	@echo "  wordcount - Estimate Han characters and mixed text size"
	@echo "  clean     - Remove auxiliary files"
	@echo "  cleanall  - Remove all generated files"
	@echo "  help      - Show this help message"
	@echo ""
	@echo "Available engines (use ENGINE=<option>):"
	@echo "  -xelatex (default)"
	@echo "  -lualatex"
	@echo ""
	@echo "Example usage:"
	@echo "  make"
	@echo "  make ENGINE=-lualatex"
	@echo "  make pvc"

# Force remake
FORCE_MAKE:

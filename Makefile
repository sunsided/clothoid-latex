# Makefile for clothoid-latex
# Builds the PDF using either a local LaTeX installation or Docker.

DOCKER_IMAGE  := clothoid-latex
TEX_DIR       := tex
MAIN_TEX      := clothoid.tex
OUTPUT_PDF    := clothoid.pdf
DOCKER_FLAGS  := --rm -v "$(CURDIR)/$(TEX_DIR):/workspace"

.PHONY: all pdf docker clean distclean

# ── Default target ────────────────────────────────────────────────────────────
all: pdf

# ── Build PDF using local pdflatex + biber ────────────────────────────────────
pdf:
	@echo "==> Compiling $(MAIN_TEX) with pdflatex + biber …"
	cd $(TEX_DIR) && pdflatex -interaction=nonstopmode $(MAIN_TEX)
	cd $(TEX_DIR) && biber $(basename $(MAIN_TEX))
	cd $(TEX_DIR) && pdflatex -interaction=nonstopmode $(MAIN_TEX)
	cd $(TEX_DIR) && pdflatex -interaction=nonstopmode $(MAIN_TEX)
	@echo "==> Done: $(TEX_DIR)/$(OUTPUT_PDF)"

# ── Build PDF inside Docker (no local LaTeX needed) ──────────────────────────
docker-build:
	docker build -t $(DOCKER_IMAGE) .

docker: docker-build
	@echo "==> Building PDF inside Docker …"
	docker run $(DOCKER_FLAGS) $(DOCKER_IMAGE)
	@echo "==> Done: $(TEX_DIR)/$(OUTPUT_PDF)"

# ── Clean auxiliary files ─────────────────────────────────────────────────────
clean:
	cd $(TEX_DIR) && rm -f \
	    *.aux *.bbl *.bcf *.blg *.fdb_latexmk *.fls \
	    *.log *.out *.run.xml *.synctex.gz *.toc *.lof *.lot \
	    chapters/*.aux \
	    cornu.dat clothoid_arc.dat clothoid_a2.dat clothoid_path.dat

# ── Remove everything including the PDF ──────────────────────────────────────
distclean: clean
	cd $(TEX_DIR) && rm -f $(OUTPUT_PDF)

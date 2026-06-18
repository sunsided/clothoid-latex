FROM texlive/texlive:latest

# Ensure biber (BibLaTeX backend) is available
RUN which biber || (apt-get update && apt-get install -y biber)

WORKDIR /workspace

# Default: compile clothoid.tex
CMD ["bash", "-c", \
     "cd /workspace && \
      pdflatex -interaction=nonstopmode clothoid.tex && \
      biber clothoid && \
      pdflatex -interaction=nonstopmode clothoid.tex && \
      pdflatex -interaction=nonstopmode clothoid.tex && \
      echo 'Build complete: clothoid.pdf'"]

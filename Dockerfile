# syntax=docker/dockerfile:1
FROM debian:bookworm-slim

ARG TECTONIC_VERSION=0.15.0

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      ca-certificates \
      curl \
      fontconfig \
      libgraphite2-3 \
 && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL \
      "https://github.com/tectonic-typesetting/tectonic/releases/download/tectonic%40${TECTONIC_VERSION}/tectonic-${TECTONIC_VERSION}-x86_64-unknown-linux-gnu.tar.gz" \
    | tar -xz -C /usr/local/bin tectonic \
 && chmod +x /usr/local/bin/tectonic

# biber 2.17 standalone binary — compatible with the Tectonic bundle's
# biblatex (control file v3.8). Debian's apt biber 2.18 is too new.
RUN curl -fsSL -L \
      "https://sourceforge.net/projects/biblatex-biber/files/biblatex-biber/2.17/binaries/Linux/biber-linux_x86_64.tar.gz/download" \
    | tar -xz -C /usr/local/bin biber \
 && chmod +x /usr/local/bin/biber

WORKDIR /work

RUN tectonic --version && biber --version

# Tectonic 0.15.0's VFS cannot re-open the primary input after biber runs
# on a Docker-mounted volume. Work around by copying sources to a temp dir,
# compiling there, and copying the PDF back.
RUN cat > /usr/local/bin/build.sh << 'SCRIPT'
#!/usr/bin/env bash
set -euo pipefail

SRCDIR="/work"
TMPDIR="/tmp/build"
MAIN="clothoid"

rm -rf "$TMPDIR"
mkdir -p "$TMPDIR"
cp -r "$SRCDIR"/* "$TMPDIR"/

cd "$TMPDIR"

# Pass 1: produce .bcf for biber (TeX only, no auto-biber)
tectonic --keep-logs --pass tex "${MAIN}.tex"

# Run biber manually with the correct base name (biber looks for <name>.bcf)
biber "$MAIN"

# Pass 2+3: incorporate bibliography and finalise PDF
tectonic --keep-logs "${MAIN}.tex"
tectonic --keep-logs "${MAIN}.tex"

# Copy the PDF back to the mounted directory
cp "${MAIN}.pdf" "$SRCDIR"/

echo "Build complete: ${MAIN}.pdf"
SCRIPT
RUN chmod +x /usr/local/bin/build.sh

CMD ["build.sh"]

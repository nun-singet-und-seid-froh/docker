#!/bin/sh
set -euo pipefail

apt --no-install-recommends -qq -y install \
ca-certificates \
curl \
unzip

mkdir garamond; \
cd garamond; \
curl -LO https://github.com/georgd/EB-Garamond/releases/download/nightly/EBGaramond.zip; \
unzip EBGaramond.zip; \
mkdir -p $HOME/.fonts; \
cp *.otf $HOME/.fonts/; \
cd ..; \
rm -r garamond

apt -qq purge -y curl unzip ca-certificates && apt -qq autoremove -y --purge && apt -qq clean

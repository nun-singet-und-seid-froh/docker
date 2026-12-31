#!/bin/sh
set -euo pipefail

apt -qq update && \
DEBIAN_FRONTEND="noninteractive" apt --no-install-recommends -qq -y install \
zip \
poppler-utils \
make \
git \
git-lfs

# Bind-mounted edition checkouts are often owned by another user.
git config --system --add safe.directory '*'

apt -qq autoremove -y --purge && apt -qq clean && rm -rf /var/lib/apt/lists/*

#!/bin/bash
set -euo pipefail

apt --no-install-recommends -qq -y install lilypond
apt -qq autoremove -y --purge && apt -qq clean

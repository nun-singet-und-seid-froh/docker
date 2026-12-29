#!/bin/sh
set -euo pipefail

apt -qq update && \
apt -qq -y dist-upgrade

#!/bin/sh
# Extra packages for this world's hosts.
set -eu
apt-get install -y -qq --no-install-recommends nginx rsyslog >/dev/null
systemctl disable nginx >/dev/null 2>&1 || true

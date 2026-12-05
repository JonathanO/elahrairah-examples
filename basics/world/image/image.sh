#!/bin/sh
# Extra packages for this world's hosts.
set -eu
apt-get install -y -qq --no-install-recommends nginx rsyslog sshpass >/dev/null
systemctl disable nginx >/dev/null 2>&1 || true
# The Thistledown CA, Pat's, for https on our own sites. Every host trusts it; provision.sh leaves its key
# only on web1.
mkdir -p /etc/thistledown-ca
openssl req -x509 -newkey rsa:2048 -nodes -days 3650 -subj '/CN=Thistledown Seeds CA' \
  -keyout /etc/thistledown-ca/ca.key -out /etc/thistledown-ca/ca.crt 2>/dev/null
chmod 600 /etc/thistledown-ca/ca.key
cp /etc/thistledown-ca/ca.crt /usr/local/share/ca-certificates/thistledown-ca.crt
update-ca-certificates >/dev/null 2>&1
# Marketing's deploy key: provision.sh gives the client the key and web1 its public half.
mkdir -p /etc/thistledown-marketing
ssh-keygen -q -t ed25519 -N '' -C marketing@client -f /etc/thistledown-marketing/id_ed25519

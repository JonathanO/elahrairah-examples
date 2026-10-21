#!/bin/sh
# First boot of each host: $1 is its name.
set -eu
case $1 in
  web1)
    echo '<h1>It works</h1>' > /var/www/html/index.html
    echo '*.* @@logs:514' > /etc/rsyslog.d/50-forward.conf  # everything to the log box, over TCP
    systemctl enable nginx ;;
esac

#!/bin/sh
# First boot of each host: $1 is its name.
set -eu
# The company's public names, as public DNS gives them to everyone: the main site and the shop are on web1.
[ "$1" = web1 ] || echo "$(getent ahostsv4 web1 | awk 'NR==1 {print $1}') www.example shop.example" >> /etc/hosts
case $1 in
  web1)
    rm -f /var/www/html/*; cp /tmp/world/www/* /var/www/html/  # the main site (world/files/www)
    echo '*.* @@logs:514' > /etc/rsyslog.d/50-forward.conf  # everything to the log box, over TCP
    systemctl enable nginx ;;
esac

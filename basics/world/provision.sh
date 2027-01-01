#!/bin/sh
# First boot of each host: $1 is its name.
set -eu
# The company's public names, as public DNS gives them to everyone: the main site and the shop are on web1.
[ "$1" = web1 ] || echo "$(getent ahostsv4 web1 | awk 'NR==1 {print $1}') www.example shop.example" >> /etc/hosts
# Every host trusts the Thistledown CA (image/image.sh); only web1, where Pat issues certificates, keeps its key.
[ "$1" = web1 ] || rm -rf /etc/thistledown-ca
case $1 in
  web1)
    rm -f /var/www/html/*; cp /tmp/world/www/* /var/www/html/  # the main site (world/files/www)
    mkdir -p /var/www/shop-holding; cp /tmp/world/shop-holding/* /var/www/shop-holding/
    cat > /etc/nginx/sites-enabled/shop <<'CONF'
server {
    listen 80;
    server_name shop.example;
    root /var/www/shop-holding;
}
CONF
    # No logs kept here: the disk is tiny, and security want everything on the log box anyway.
    cat > /etc/rsyslog.conf <<'CONF'
# web1 keeps no logs of its own: everything goes to the log box, over TCP.
module(load="imuxsock")
$WorkDirectory /var/spool/rsyslog
*.* @@logs:514
CONF
    mkdir -p /etc/systemd/journald.conf.d
    printf '[Journal]\nStorage=none\nForwardToSyslog=yes\n' > /etc/systemd/journald.conf.d/no-local-logs.conf
    rm -rf /etc/rsyslog.d/* /var/log/journal /var/log/syslog* /var/log/auth.log* /var/log/cron.log* /var/log/user.log* /var/log/kern.log*
    install -m 755 /tmp/world/tidy /etc/cron.hourly/tidy  # Pat's tidy-up of /var/tmp
    # Marketing's account, from when their contractor built the shop: Pat gave it a password and sudo so
    # they could get on with it. Marketing themselves deploy from the client, with a key.
    useradd -m -s /bin/bash marketing && echo 'marketing:Seeds2024' | chpasswd
    echo 'marketing ALL=(ALL) NOPASSWD:ALL  # Pat: so the contractor can restart nginx' > /etc/sudoers.d/marketing
    install -d -m 700 -o marketing -g marketing /home/marketing/.ssh
    install -m 600 -o marketing -g marketing /etc/thistledown-marketing/id_ed25519.pub /home/marketing/.ssh/authorized_keys
    # https for the main site. Pat's first certificate, made by hand, good for a year and a bit...
    mkdir -p /etc/nginx/ssl && cd /etc/nginx/ssl
    echo 'subjectAltName = DNS:www.example' > /tmp/ext
    openssl req -new -newkey rsa:2048 -nodes -keyout www.example.key -subj /CN=www.example -out /tmp/csr 2>/dev/null
    openssl x509 -req -in /tmp/csr -CA /etc/thistledown-ca/ca.crt -CAkey /etc/thistledown-ca/ca.key -days 397 \
      -extfile /tmp/ext -out www.example.crt 2>/dev/null
    rm /tmp/csr /tmp/ext; cd /
    cat > /etc/nginx/sites-enabled/www-https <<'CONF'
server {
    listen 443 ssl;
    server_name www.example;
    root /var/www/html;
    ssl_certificate /etc/nginx/ssl/www.example.crt;
    ssl_certificate_key /etc/nginx/ssl/www.example.key;
}
CONF
    # ...and the daily renewal he set up later.
    install -m 755 /tmp/world/renew-cert /usr/local/sbin/renew-cert
    printf '[Unit]\nDescription=Renew the www.example certificate\n[Service]\nType=oneshot\nExecStart=/usr/local/sbin/renew-cert\n' \
      > /etc/systemd/system/renew-cert.service
    printf '[Unit]\nDescription=Renew the www.example certificate daily\n[Timer]\nOnCalendar=daily\nPersistent=true\n[Install]\nWantedBy=timers.target\n' \
      > /etc/systemd/system/renew-cert.timer
    systemctl daemon-reload
    /usr/local/sbin/renew-cert
    systemctl enable -q nginx renew-cert.timer ;;
  logs)
    # Alert rules the security people asked Efrafa for. One is useful; the other fires whenever anyone uses sudo on web1.
    printf 'name=web1 nginx failed\nmatch=Failed to start nginx\nhost=web1\ncount=1\nwindow=10m\n' > /etc/efrafa/alerts.d/nginx.rule
    printf 'name=privileged access on web1\nmatch=sudo COMMAND\nhost=web1\ncount=1\nwindow=1h\n' > /etc/efrafa/alerts.d/sudo.rule ;;
  outside)
    mkdir -p -m 700 /root/.ssh && ssh-keygen -q -t ed25519 -N '' -C root@vps-4471 -f /root/.ssh/id_ed25519 ;;
  client)
    useradd -m -s /bin/bash marketing
    install -d -m 700 -o marketing -g marketing /home/marketing/.ssh
    install -m 600 -o marketing -g marketing /etc/thistledown-marketing/id_ed25519 /home/marketing/.ssh/id_ed25519
    echo '*.* @@logs:514' > /etc/rsyslog.d/50-forward.conf  # everything to the log box too, keeping its own
    # Marketing's work on the new shop: the page, and photos of the seed packets taken in the autumn.
    mkdir -p /srv/marketing && cp -r /tmp/world/marketing/shop /srv/marketing/
    find /srv/marketing/shop/uploads -type f -exec touch -d '45 days ago' {} + ;;
esac
rm -rf /etc/thistledown-marketing

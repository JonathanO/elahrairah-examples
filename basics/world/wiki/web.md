# Web

**web1** runs nginx: the main site (<http://www.example/>, and <https://www.example/> with the padlock), plus one site per file in `/etc/nginx/sites-enabled/`. The shop, when it's live: <http://shop.example/>. Marketing are building it on the client, in `/srv/marketing/shop`.

From the bastion: `ssh web1`. You have sudo. Marketing have an account there too (`marketing`), for putting the shop live: they deploy from the client.

## Logs

web1 keeps no logs of its own (its disk is tiny): everything goes to **logs**, the log box. See [Logs](logs.md). nginx still writes its own, in `/var/log/nginx/`.

## Certificates

The padlock: our own certificate authority, the Thistledown CA, which every machine of ours trusts. Pat set it up. `renew-cert` on web1 gets a fresh certificate every day (`renew-cert.timer`) and reloads nginx; it says so in the logs.

## Housekeeping

Pat's tidy-up job (`/etc/cron.hourly/tidy`) clears anything a month old out of `/var/tmp`, which filled the disk in the spring.

## Power

**pdu1**, a Kehaar PDU. `telnet pdu1` (or `ssh kehaar@pdu1`, or <http://pdu1/>), login kehaar / kehaar. Outlet 1 is web1. [Manual](http://internet/vendor/pdu.md).

# Web

**web1** runs nginx: the main site (<http://www.example/>), plus one site per file in `/etc/nginx/sites-enabled/`. The shop, when it's live: <http://shop.example/>.

Every host sends its logs to **logs**, an Efrafa Labs Agentic Blockchain appliance (vendor managed, no shell access; [manual](http://internet/vendor/efrafa.md)).

From the bastion: `ssh web1`. You have sudo.

Power: **pdu1**, a Kehaar PDU. `telnet pdu1` (or `ssh kehaar@pdu1`, or <http://pdu1/>), login kehaar / kehaar. Outlet 1 is web1. [Manual](http://internet/vendor/pdu.md).

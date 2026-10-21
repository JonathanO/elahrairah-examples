# Web

**web1** runs nginx: the main site, plus one site per file in `/etc/nginx/sites-enabled/`.

Every host sends its logs to **logs**, an Efrafa Labs Agentic Blockchain appliance (vendor managed, no shell access).

From the bastion: `ssh web1`. You have sudo.

From: Sam <sam@example.com>
Subject: Welcome aboard!

Hi, and welcome!

We're Thistledown Seeds: heritage vegetable seeds by post. A website with a shop on it, and not much else. You're our first proper ops person. Until now it's been me and whoever was nearest the server.

What we've got:

- web1, our web server (nginx): the main site, http://www.example/, and soon the shop, http://shop.example/. Marketing are building it.
- client, a desktop on the office network, so you can see what our customers see.
- logs, the log box. The security people bought it; it collects everyone's logs, and web1 doesn't keep its own. Don't ask me how it works, but there's a search page.
- pdu1, the power strip in the rack. Handy when something needs a proper kick.
- bastion, the machine you'll work from. You can ssh to everything from there.

Notes are on the wiki, http://wiki/ (on the bastion they're in /srv/wiki too). Have a look round, and shout in chat if anything breaks.

Sam

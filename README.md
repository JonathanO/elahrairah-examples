# elahrairah-examples

Simple scenarios for [elahrairah](https://github.com/JonathanO/elahrairah), to learn the format from. Not the exciting war stories.

- `basics/`: a web server, a client, a bastion and a host standing for the internet, with components from [elahrairah-library](https://github.com/JonathanO/elahrairah-library): the Efrafa log box, a PDU, a cloud console and the wiki. `warren up basics standard` adds Kubernetes.
  - `web-down` (junior): the website is down after a config change. Shows every part of the format, including the optional `trigger` and `recovered`, and a known wrong fix in `solution/wrong/`.
  - `down-again` (junior): the website's gone again, and the host doesn't answer at all. Shows working through a library component, and a check that stops at its first failure when asked to (`WARREN_FAIL_FAST`).
  - `pictures-gone` (mid): the shop's pictures vanish. web1 keeps no logs of its own, so the log box (Efrafa Insight, its search page) is where the evidence is. Shows a check that brings time forward, and a constraint from the chat that the check enforces.
  - `not-secure` (mid): the website says it isn't secure. Shows a `break` standing in for time passing, and a check that brings the next scheduled event forward.
  - `intruder` (mid): adverts appear on the website, and come back when deleted. A security incident: the evidence is on the log box, and the check replays the attack from a new address, so cleaning up without closing the way in fails, and so does blocking an address. Shows a script shared between an incident's files (`lib.sh`).
  - `stock-down` (junior, standard tier): the warehouse's stock list, on the world's Kubernetes cluster, won't load. Shows `world/k8s/up.sh`, `kubectl` in scripts (`KUBECONFIG`), and wrong fixes the chat's constraints rule out.

Spoilers: everything in a scenario directory except `chat`. See `AGENTS.md`.

## Licence

MIT No Attribution (`LICENSE`): copy these into your own packs freely, no notice needed.

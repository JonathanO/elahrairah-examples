# elahrairah-examples

Simple scenarios for [elahrairah](../elahrairah), to learn the format from. Not the exciting war stories.

- `basics/`: a web server, a client and a bastion, with components from [elahrairah-library](../elahrairah-library): the Efrafa log box, a PDU, a cloud console and the wiki. `warren up basics standard` adds Kubernetes.
  - `web-down` (junior): the website is down after a config change. Shows every part of the format, including the optional `trigger` and `recovered`, and a known wrong fix in `solution/wrong/`.
  - `down-again` (junior): the website's gone again, and the host doesn't answer at all. Uses a library component (the PDU) to find and fix it, and a check that stops at its first failure when asked to (`WARREN_FAIL_FAST`).

Spoilers: everything in a scenario directory except `chat`. See `AGENTS.md`.

## Licence

MIT No Attribution (`LICENSE`): copy these into your own packs freely, no notice needed.

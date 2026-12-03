<p align="center">
  <img src="images/icon.png" width="110" alt="NOTORYX app icon">
</p>

# NOTORYX Core Ham releases

Downloads for **NOTORYX Core Ham**: off-grid LoRa mesh messaging for licensed US amateur radio operators (FCC Part 97). It's the ham edition of NOTORYX Core and installs as its own app (`com.bastionmesh.ham`), next to NOTORYX Core.

> [!WARNING]
> **Use only after a great deal of coordination.** This software and its firmware transmit automatically on shared amateur bands, and every repeater relays under its operator's licence. Before any radio goes on the air, coordinate with your frequency coordinator, the local band plan and every operator in your area. Read the [coordination guide](COORDINATION.md) first.

<p align="center">
  <img src="images/ham_setup_banner.png" width="210" alt="Home with the setup banner">
  <img src="images/ham_licensed_operator.png" width="210" alt="Licensed operator setup">
  <img src="images/ham_presets.png" width="210" alt="US 33 cm and 70 cm presets">
</p>

## Status

**Test builds only.** The newest (Android and Mac) is always at the top of **[the releases page](https://gitlab.com/notoryx1/notoryx-core-ham-releases/-/releases)**. The app and the NOTORYX Ham firmware pass automated tests and a mesh simulator, but haven't been tested on the air yet. Use them on a bench with dummy loads or minimum power, and read the warning in each release first.

The newest app build is **[0.1.0 test 26](https://gitlab.com/notoryx1/notoryx-core-ham-releases/-/releases/v0.1.0-test.26)**. It adds an optional "Share network stats" switch, off by default, which counts amateur frames only and never sends call signs or anything on the air. The newest firmware is **[firmware test 5](https://gitlab.com/notoryx1/notoryx-core-ham-releases/-/releases/v1.18.0-ham-test.5)**, with builds for 77 boards in all.

## What it does

- **Your call sign on every frame**, including frames a repeater relays. A radio stays silent until its name starts with a valid US call sign.
- **Plain text, as Part 97 requires.** Authentication is kept; nothing is encrypted. Everything you send is readable by anyone.
- **No SARNEG code words.** The other NOTORYX apps can send numbers as SARNEG code letters. §97.113(a)(4) forbids messages encoded to hide their meaning on amateur bands, so Core Ham leaves SARNEG out. [More about SARNEG](https://meshmayhem.org/notoryx/#sarneg).
- **33 cm and 70 cm only**, with US presets (906.875 MHz default).
- **Repeater logins without sending the password.**
- **Licensed operator setup** in the app: call sign, licence class and a coordination acknowledgment.
- Everything else from NOTORYX Core: check-ins, SOS, trip contacts, maps, path tools and field tools.
- **Recently added:**
  - The Fresnel zone on line of sight.
  - A compass that points to any node (**Point me to it**).
  - A photo or colour per node.
  - Your own background behind the glass cards.
  - Each nearby repeater listed once.
  - A live Traffic map that draws each packet's route as it's heard.
  - Stale-node marking and range rings on the map.

The ham firmware doesn't talk to ordinary MeshCore radios: every radio in your mesh, repeaters included, needs it.

## Supported radios

Heltec V4 · Heltec T114 · RAK WisBlock / WisMesh (RAK4631) · RAK WisMesh 1W Booster (RAK3401 + 13302) · Seeed Studio SenseCAP T1000-E · UnitEng Station G2 · UnitEng Station G3

**Compiled but never flashed:** 70 more boards in [firmware test 4](https://gitlab.com/notoryx1/notoryx-core-ham-releases/-/releases/v1.18.0-ham-test.4) and [firmware test 5](https://gitlab.com/notoryx1/notoryx-core-ham-releases/-/releases/v1.18.0-ham-test.5), from Heltec, LilyGO, Seeed, RAK, ThinkNode, ikoka and others. None has been run on its board, so they may not boot.

Companion builds can be flashed from the browser with the **[web flasher](https://www.meshmayhem.org/hamwebflasher/)**. There's also a [download page](https://www.meshmayhem.org/ham/).

<p align="center">
  <img src="images/nodes.png" width="210" alt="Nodes named with call signs">
  <img src="images/settings.png" width="210" alt="Settings with the Licensed operator card">
  <img src="images/node_compass.png" width="210" alt="Compass pointing to a node">
</p>

<p align="center">
  <img src="images/node_look.png" width="210" alt="Choosing a colour or photo for a node">
  <img src="images/background.png" width="210" alt="Background settings">
</p>

## Data files

This repository also hosts the live files the app checks for updates:

- `regional_presets.json`: coordinated radio settings by area (empty for now; ham-band entries only)
- `channel_directory.json`: the public channel directory
- `COORDINATION.md`: what to coordinate before transmitting

## Problems or ideas

Open an issue in this repository with your phone or Mac model, the app version, your radio model and its firmware version.

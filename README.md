<p align="center">
  <img src="images/banner.png" alt="NOTORYX Core Ham: engineered for independence">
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

**Test builds only.** The newest (Android and Mac) is always at the top of **[the releases page](../../releases)**. The app and the [NOTORYX Ham firmware](https://github.com/TheLogsAreScreaming/NOTORYX-Core-Ham-Firmware) pass automated tests and a mesh simulator, but haven't been tested on the air yet. Use them on a bench with dummy loads or minimum power, and read the warning in each release first.

The newest app build is **[0.1.0 test 33](../../releases/tag/v0.1.0-test.33)** (Android). Test 33 makes the download smaller, 157 MB instead of 220 MB, and changes nothing else. [Test 32](../../releases/tag/v0.1.0-test.32) puts direct chats and channels in one Chats tab, adds notification choices per channel, message bookmarks, signal stats, waypoint import from KML and GeoJSON files, a hint for lookalike contact names, more translations and more screen reader labels. It also fixes a bug that could lose saved contacts and messages, and path traces no longer send shorter tries without a tap. [Test 31](../../releases/tag/v0.1.0-test.31) keeps the radio connected when you press Back on Home, counts only complete map tiles as ready offline, colours each leg of a path trace by its signal, adds a manual path trace from typed repeater codes, a favourites only map filter, a map as a list for screen readers, an airtime estimate while writing, a routed or flood label on delivered direct messages, a clearer channel scope and tappable coordinates. Test 30 lets you tap a repeater code in a path trace to give it a name, shows the last repeater that answered when a trace stops, keeps chats open while the radio reconnects, keeps direct messages that arrive while contacts load, makes a failed backup restore put your settings back, and fixes several smaller problems. Tests 27 to 29 added Ham Shack (net control, forms, call sign lookup, POTA and SOTA, station ID, band plan, grids and APRS-IS), a read-only repeater password field and a fix for the EU duty cycle check. Tests 20 to 26 added favourite contacts, reactions on messages, Android Auto, a last-hop label, quick-settings tile (NOTORYX Core Ham), timeline view, support bundle with call-sign redaction, login doctor, contacts-full warning, repeater clock sync and reliable repeater commands, hop count emoji on !ping replies, reachability label, Who Relays Me screen, relay attribution badge, starred-contact delete protection, Share my contact QR for onboarding, hop marker clustering on the path trace map, an inline cancel button for messages stuck in retry state, and an opt-in Share network stats switch (off by default; while on, the app sends a count of what the radio heard over the internet for the live numbers on meshmayhem.org, never messages, names, call signs or locations, and nothing goes on the air for it). The BLACKOUT look (test 19) brought the new app icon and BLACKOUT as the default theme. None of these builds has been tried on the air yet. The newest Mac build is [test 28](../../releases/tag/v0.1.0-test.28). The newest firmware is [firmware test 5](../../releases/tag/v1.18.0-ham-test.5) (54 of 77 board targets compiled; two boards excluded due to build errors).

## What it does

- **Your call sign on every frame**, including frames a repeater relays. A radio stays silent until its name starts with a valid US call sign.
- **Plain text, as Part 97 requires.** Authentication is kept; nothing is encrypted. Everything you send is readable by anyone.
- **No SARNEG code words.** The other NOTORYX apps can send numbers as SARNEG code letters. §97.113(a)(4) forbids messages encoded to hide their meaning on amateur bands, so Core Ham leaves SARNEG out. [More about SARNEG](https://meshmayhem.org/notoryx/#sarneg).
- **33 cm and 70 cm only**, with US presets (906.875 MHz default).
- **Repeater logins without sending the password.**
- **Licensed operator setup** in the app: call sign, licence class and a coordination acknowledgment.
- Everything else from NOTORYX Core: check-ins, SOS, trip contacts, maps, path tools and field tools.
- **BLACKOUT look:** matte black, charcoal and steel, with colour kept only where it carries meaning (signal, warnings, SOS). Four more themes in Settings → Theme.
- **Recently added:**
  - The new BLACKOUT app icon and default theme.
  - The Fresnel zone on line of sight.
  - A compass that points to any node (**Point me to it**).
  - A photo or colour per node.
  - Your own background behind the glass cards.
  - Each nearby repeater listed once.
  - A live Traffic map that draws each packet's route as it's heard.
  - Stale-node marking and range rings on the map.
  - Favourite contacts.
  - Reactions on messages.
  - Reachability label: a quick-glance indicator of whether a node can be reached.
  - **Who Relays Me** screen: which repeaters are carrying your traffic.
  - Relay attribution badge on received messages.
  - Starred-contact delete protection.
  - **Share my contact QR** to onboard another operator.
  - Hop count emoji on !ping replies (🎯 for direct, 1–9 as keycap digits, 🔟 for ten, 🦘 for eleven or more).
  - Clustered hop markers on the path trace map.
  - Inline cancel button on messages stuck in retry state.

The ham firmware doesn't talk to ordinary MeshCore radios: every radio in your mesh, repeaters included, needs it.

## Supported radios

Heltec V4 · Heltec T114 · RAK WisBlock / WisMesh (RAK4631) · RAK WisMesh 1W Booster (RAK3401 + 13302) · Seeed Studio SenseCAP T1000-E · UnitEng Station G2 · UnitEng Station G3

**Compiled but never flashed** ([firmware test 5](../../releases/tag/v1.18.0-ham-test.5)): Heltec V3 · Heltec Wireless Stick Lite V3 · Seeed SenseCAP Solar Node · Seeed Wio Tracker L1 · Seeed Xiao nRF52 kit · Seeed Xiao S3 · LilyGO T-Beam (SX1262 or SX1276) · LilyGO T-Beam S3 · nRF52 Pro Micro DIY · LilyGO T-Echo · LilyGO T-LoRa V2.1-1.6 · LilyGO T3-S3 (SX1262 or SX1276) · LilyGO T-Deck · RAK WisMesh Tag. None has been run on its board, so they may not boot.

Companion builds can be flashed from the browser with the **[web flasher](https://www.meshmayhem.org/hamwebflasher/)**. There's also a [download page](https://www.meshmayhem.org/ham/).

<p align="center">
  <img src="images/home.png" width="210" alt="Home: radio readings, Check in and Hold for SOS">
  <img src="images/chats.png" width="210" alt="Chats: channels and direct messages">
  <img src="images/nodes.png" width="210" alt="Nodes named with call signs">
</p>

<p align="center">
  <img src="images/traffic_map.png" width="210" alt="Map with the live Traffic view">
  <img src="images/settings.png" width="210" alt="Settings with the Licensed operator card">
  <img src="images/themes.png" width="210" alt="Theme picker with BLACKOUT selected">
</p>

<p align="center">
  <img src="images/node_compass.png" width="210" alt="Compass pointing to a node">
  <img src="images/node_look.png" width="210" alt="Choosing a colour or photo for a node">
  <img src="images/background.png" width="210" alt="Background settings">
</p>

Screenshots use made-up demo stations, not real call signs.

## Data files

This repository also hosts the live files the app checks for updates:

- `regional_presets.json`: coordinated radio settings by area (empty for now; ham-band entries only)
- `channel_directory.json`: the public channel directory
- `COORDINATION.md`: what to coordinate before transmitting

Firmware source: [NOTORYX-Core-Ham-Firmware](https://github.com/TheLogsAreScreaming/NOTORYX-Core-Ham-Firmware).

## Problems or ideas

Open an issue in this repository with your phone or Mac model, the app version, your radio model and its firmware version.

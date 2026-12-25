<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/junkerderprovinz/jdownloader/main/.github/assets/jdownloader-banner-dark.png?v=002ab1920564">
    <img src="https://raw.githubusercontent.com/junkerderprovinz/jdownloader/main/.github/assets/jdownloader-banner.png?v=00a01f533953" alt="JDownloader 2 for Unraid" width="100%">
  </picture>
</p>

<p align="center">
  <a href="https://github.com/junkerderprovinz/jdownloader/actions/workflows/build.yml"><img src="https://img.shields.io/github/actions/workflow/status/junkerderprovinz/jdownloader/build.yml?branch=main&label=Build&style=for-the-badge&logo=githubactions&logoColor=white" alt="Build" height="36"></a>&nbsp;
  <a href="https://github.com/junkerderprovinz/jdownloader/actions/workflows/lint.yml"><img src="https://img.shields.io/github/actions/workflow/status/junkerderprovinz/jdownloader/lint.yml?branch=main&label=Lint&style=for-the-badge&logo=githubactions&logoColor=white" alt="Lint" height="36"></a>&nbsp;
  <a href="https://hub.docker.com/r/junkerderprovinz/jdownloader"><img src="https://img.shields.io/docker/pulls/junkerderprovinz/jdownloader?style=for-the-badge&logo=docker&logoColor=white&label=Pulls&color=1d99f3" alt="Docker Pulls" height="36"></a>&nbsp;
  <a href="https://github.com/junkerderprovinz/jdownloader/pkgs/container/jdownloader"><img src="https://img.shields.io/badge/Arch-amd64%20%7C%20arm64-success?style=for-the-badge&logo=linux&logoColor=white" alt="Arch" height="36"></a>&nbsp;
  <a href="https://github.com/selkies-project/selkies"><img src="https://img.shields.io/badge/Web-Selkies-3daee9?style=for-the-badge&logo=kde&logoColor=white" alt="Selkies" height="36"></a>&nbsp;
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-AGPL--3.0-blue?style=for-the-badge&logo=gnu&logoColor=white" alt="License: AGPL-3.0" height="36"></a>
</p>

<br>

<p align="center">
A modern, plug-and-play Docker image for <b>JDownloader 2</b> on Unraid with a
<b>dark and ad-free UI</b> out of the box: <b>JD&nbsp;Highlighter</b>, a borderless IBM&nbsp;Carbon&nbsp;<code>#161616</code>
theme with one accent colour you pick yourself, across the <i>entire</i> interface (download list,
link grabber <b>and</b> settings, not just the menu bar), in a maximised kiosk window. A light
version and the plain Carbon looks are a pick in JDownloader's settings. JDownloader's built-in advertisements are
switched off, so the download graph keeps its full height. Full GUI in your browser via Selkies,
zero first-run setup.
</p>

<br>

<p><a id="table-of-contents" href="#table-of-contents"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/table-of-contents-dark.svg"><img src=".github/assets/sections/table-of-contents.svg" alt="Table of Contents" width="100%"></picture></a></p>

1. [Download](#1-download)
2. [Support](#2-support)
3. [What it looks like](#3-what-it-looks-like)
4. [What it does](#4-what-it-does)
5. [How it compares](#5-how-it-compares)
6. [Getting started](#6-getting-started)
7. [How AI is used here](#7-how-ai-is-used-here)

<br>

<p><a id="1-download" href="#1-download"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/1-download-dark.svg"><img src=".github/assets/sections/1-download.svg" alt="1. Download" width="100%"></picture></a></p>

<!-- download-buttons: written by scripts/gen_download_buttons.py -->
<p align="center">
  <picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/group-server-dark.svg"><img src=".github/assets/sections/group-server.svg" alt="Server" width="100%"></picture>
</p>
<p align="center">
  <a href="https://ca.unraid.net/apps/jdownloader-18m0vwh17mexzh"><img src="https://raw.githubusercontent.com/junkerderprovinz/jdownloader/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(-23.082,-20.153,888.064,285.606))" alt="Install from Unraid&#x27;s Community Applications" width="168.773" height="54.278"></a>
  <a href="https://mos-official.net/apps.html?search=JDownloader"><img src="https://raw.githubusercontent.com/junkerderprovinz/jdownloader/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(890.918,-20.153,888.064,285.606))" alt="Install from the MOS Hub" width="168.773" height="54.278"></a>
  <a href="https://github.com/junkerderprovinz/zimaos-apps#install"><img src="https://raw.githubusercontent.com/junkerderprovinz/jdownloader/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(1804.918,-20.153,888.064,285.606))" alt="Install from the ZimaOS and CasaOS store" width="168.773" height="54.278"></a>
  <a href="https://github.com/junkerderprovinz/umbrel-apps#install"><img src="https://raw.githubusercontent.com/junkerderprovinz/jdownloader/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(2718.918,-20.153,888.064,285.606))" alt="Install from the umbrelOS community app store" width="168.773" height="54.278"></a>
  <br>
  <a href="https://github.com/junkerderprovinz/truenas-apps#jdownloader"><img src="https://raw.githubusercontent.com/junkerderprovinz/jdownloader/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(3632.918,-20.153,888.064,285.606))" alt="Install on TrueNAS with a ready-made YAML file" width="168.773" height="54.278"></a>
  <a href="#proxmox-ve"><img src="https://raw.githubusercontent.com/junkerderprovinz/jdownloader/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(4546.918,-20.153,888.064,285.606))" alt="Run it on Proxmox VE" width="168.773" height="54.278"></a>
  <a href="#synology"><img src="https://raw.githubusercontent.com/junkerderprovinz/jdownloader/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(5460.918,-20.153,888.064,285.606))" alt="Run it on a Synology NAS" width="168.773" height="54.278"></a>
  <a href="#qnap"><img src="https://raw.githubusercontent.com/junkerderprovinz/jdownloader/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(6374.918,-20.153,888.064,285.606))" alt="Run it on a QNAP NAS" width="168.773" height="54.278"></a>
  <br>
  <a href="#ugreen"><img src="https://raw.githubusercontent.com/junkerderprovinz/jdownloader/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(7288.918,-20.153,888.064,285.606))" alt="Run it on a UGREEN NAS" width="168.773" height="54.278"></a>
  <a href="https://raw.githubusercontent.com/junkerderprovinz/jdownloader/main/compose.yaml"><img src="https://raw.githubusercontent.com/junkerderprovinz/jdownloader/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(8202.918,-20.153,888.064,285.606))" alt="Download the docker-compose file" width="168.773" height="54.278"></a>
  <a href="https://github.com/junkerderprovinz/jdownloader/releases/latest"><img src="https://raw.githubusercontent.com/junkerderprovinz/jdownloader/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(9116.918,-20.153,888.064,285.606))" alt="Download the source archive" width="168.773" height="54.278"></a>
</p>
<!-- /download-buttons -->

<br>

<p align="center">
  <a href="https://github.com/junkerderprovinz/knightloader"><img src=".github/assets/knightloader-ad.png" alt="KnightLoader downloads everything and looks good doing it: hosters, debrid, torrents, Usenet and videos, and it takes over your JDownloader accounts, rules and download list. Why don't you try?" width="100%"></a>
</p>

<br>

<p><a id="2-support" href="#2-support"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/2-support-dark.svg"><img src=".github/assets/sections/2-support.svg" alt="2. Support" width="100%"></picture></a></p>

<p align="center">
A one-knight job: I build it, keep it running, work through the issues and add what people ask for, until nothing is missing. It is free, with no accounts, no telemetry, no ads and no paid tier. No asterisk anywhere. Nothing readable ever leaves your own walls. Forged on evenings and weekends, with heart and stubbornness.
</p>

<p align="center">
If it has earned a place on your server or computer, toss a coin to your knight: it helps cover the costs and keeps the project alive. It also makes this knight's heart beat a little faster. Three ways below, whichever suits you.
</p>

<!-- give-buttons: written by scripts/gen_download_buttons.py -->
<p align="center">
  <a href="https://buymeacoffee.com/junkerderprovinz"><img src="https://raw.githubusercontent.com/junkerderprovinz/jdownloader/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(10030.918,-20.153,888.064,285.606))" alt="Buy me a coffee" width="168.773" height="54.278"></a>
  <a href="https://www.paypal.com/donate/?hosted_button_id=76FVV52TKXTUS"><img src="https://raw.githubusercontent.com/junkerderprovinz/jdownloader/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(10944.918,-20.153,888.064,285.606))" alt="PayPal" width="168.773" height="54.278"></a>
  <a href="https://junkerderprovinz.github.io/junkerderprovinz/"><img src="https://raw.githubusercontent.com/junkerderprovinz/jdownloader/main/.github/assets/download-buttons/buttons.svg?v=82f17b61f294#svgView(viewBox(11858.918,-20.153,888.064,285.606))" alt="Donate with crypto" width="168.773" height="54.278"></a>
</p>
<!-- /give-buttons -->

<br>

<p><a id="3-what-it-looks-like" href="#3-what-it-looks-like"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/3-what-it-looks-like-dark.svg"><img src=".github/assets/sections/3-what-it-looks-like.svg" alt="3. What it looks like" width="100%"></picture></a></p>

The downloads in these pictures are Blender's open movies and two Linux images, loaded in a test container.

<p align="center"><picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/junkerderprovinz/jdownloader/main/.github/assets/screenshots/jdownloader-downloads.png"><img src="https://raw.githubusercontent.com/junkerderprovinz/jdownloader/main/.github/assets/screenshots/jdownloader-downloads-light.png" alt="JDownloader in dark mode with five packages of Blender films and Linux images, five downloads running and yellow progress bars" width="100%"></picture></p>

### Downloads, minus the ads

This is the full JDownloader 2 desktop app, right in your browser. The ads are switched off, so the list and the speed graph have the room to themselves.

<br>

<p align="center"><picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/junkerderprovinz/jdownloader/main/.github/assets/screenshots/jdownloader-linkgrabber.png"><img src="https://raw.githubusercontent.com/junkerderprovinz/jdownloader/main/.github/assets/screenshots/jdownloader-linkgrabber-light.png" alt="The LinkGrabber with fourteen checked links in five packages, and filters for file types and hosters on the right" width="100%"></picture></p>

### Paste the links, it sorts them

The LinkGrabber checks every link and puts them into packages before anything loads. You decide what goes into the download list.

<br>

<p align="center"><picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/junkerderprovinz/jdownloader/main/.github/assets/screenshots/jdownloader-settings.png"><img src="https://raw.githubusercontent.com/junkerderprovinz/jdownloader/main/.github/assets/screenshots/jdownloader-settings-light.png" alt="The General settings of JDownloader in dark mode with the download folder and the limits for simultaneous downloads" width="100%"></picture></p>

### Dark down to the settings

The dark look and your accent colour reach every settings page too.

<br>

<p align="center"><picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/junkerderprovinz/jdownloader/main/.github/assets/screenshots/jdownloader-light.png"><img src="https://raw.githubusercontent.com/junkerderprovinz/jdownloader/main/.github/assets/screenshots/jdownloader-light-light.png" alt="The User Interface settings in the light look with the Appearance menu open, listing JD Highlighter and JD Plain in dark and light" width="100%"></picture></p>

### Also in light

Pick JD Highlighter Light under Settings, User Interface. The plain looks are in the same menu.

<br>

<p><a id="4-what-it-does" href="#4-what-it-does"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/4-what-it-does-dark.svg"><img src=".github/assets/sections/4-what-it-does.svg" alt="4. What it does" width="100%"></picture></a></p>

- **Selkies instead of noVNC.** A hybrid VNC and H.264 stream for a smooth desktop at 60 fps, a real clipboard in both directions, and file upload and download from the browser.
- **Dark everywhere, in your colour.** [JD Highlighter](https://github.com/junkerderprovinz/jd-highlighter) covers the download list, the LinkGrabber and the settings with IBM Carbon `#161616`, rounded cards and clean line icons, not only the menu bar. Under Settings › User Interface you pick the accent colour and the look: JD Highlighter Dark or Light, or the plain Carbon looks JD Plain Dark and Light. The Account bar switch there brings back the account icons in the status bar. The pick survives image updates, and `JD_THEME=JDDEFAULT` still brings back JDownloader's classic look.
- **No ads.** The premium banner, the nag columns and the deal popups are switched off, so the speed graph keeps its full height.
- **Nothing to set up.** JDownloader installs itself on the first start and updates itself as usual, with Java 21 for the full Swing GUI.
- **Your settings survive updates.** Links, accounts and session state live in `/config`, and the image runs on amd64 and arm64.

<br>

<p><a id="5-how-it-compares" href="#5-how-it-compares"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/5-how-it-compares-dark.svg"><img src=".github/assets/sections/5-how-it-compares.svg" alt="5. How it compares" width="100%"></picture></a></p>

<!-- comparison-table: written by .github/assets/gen-comparison-table.mjs -->
<p><picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/junkerderprovinz/jdownloader/main/.github/assets/comparison/comparison-dark.svg"><img src="https://raw.githubusercontent.com/junkerderprovinz/jdownloader/main/.github/assets/comparison/comparison.svg" alt="This JDownloader image next to the jlesage and jaymoulin images: hardware-accelerated rendering, browser clipboard, upload, a fully dark UI, no ads and multi-arch." width="100%"></picture></p>



<details>
<summary>The table as text</summary>

| | **This image** | jlesage | jaymoulin |
|---|:---:|:---:|:---:|
| Web stack | **Selkies** | noVNC | n/a (headless) |
| HW-accelerated rendering | ✅ | ❌ | ❌ |
| Browser clipboard | ✅ | ⚠️ Syncs only in Chromium over HTTPS, otherwise a side panel box. | ❌ |
| File upload via WebUI | ✅ | ❌ | ❌ |
| Full dark UI (content too) | ✅ | ❌ | ❌ |
| Ad-free by default | ✅ | ❌ | ❌ |
| Auto-install on first start | ✅ | ✅ | ✅ |
| Multi-arch | ✅ amd64 + arm64 | ✅ | ✅ |
| Base | LinuxServer/Selkies | jlesage/Alpine | Alpine |

✅ yes · ⚠️ partly · ❌ no · ❓ undocumented.

</details>
<!-- /comparison-table -->

<br>

<p><a id="6-getting-started" href="#6-getting-started"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/6-getting-started-dark.svg"><img src=".github/assets/sections/6-getting-started.svg" alt="6. Getting started" width="100%"></picture></a></p>

On Unraid, install JDownloader from [Community Applications](https://ca.unraid.net/apps/jdownloader-18m0vwh17mexzh). The defaults work as they are: `/config` goes to `/mnt/user/appdata/jdownloader` and downloads to `/mnt/user/downloads`. Set a WebUI password if the server can be reached from outside your network.

> [!IMPORTANT]
> On the first start, and after every image update, JDownloader installs or updates itself and the WebUI stays black for a few minutes. Wait for `JDOWNLOADER IS READY` in the container log before you open it, and do not restart the container in the meantime.

Then open `https://<server-ip>:3001/` and accept the self-signed certificate once. The Selkies client needs HTTPS for its video decoder and for the clipboard. Port `3000` is plain HTTP and only works behind a reverse proxy that handles TLS.

Without Unraid:

```bash
docker run -d --name jdownloader --shm-size=1gb \
  -p 3001:3001 \
  -e PUID=99 -e PGID=100 \
  -v /path/to/appdata/jdownloader:/config \
  -v /path/to/downloads:/downloads \
  junkerderprovinz/jdownloader:latest
```

`--shm-size=1gb` keeps Selkies rendering smooth; the Unraid template sets it for you. The interface starts in English, and JDownloader's own settings switch the language.

### Other Docker hosts

[compose.yaml](compose.yaml) runs JDownloader on any Linux server with Docker. Put it in a folder of its own, point the folders under `volumes` at your files and start it with `docker compose up -d`. The folders are created next to the file.

- **Synology:** see [Synology](#synology) below.
- **QNAP:** see [QNAP](#qnap) below.
- **UGREEN:** see [UGREEN](#ugreen) below.
- **Proxmox:** see [Proxmox VE](#proxmox-ve) below.
- **MOS:** install JDownloader from the [MOS Hub](https://mos-official.net/apps.html?search=JDownloader).
- **ZimaOS and CasaOS:** add the [community store](https://github.com/junkerderprovinz/zimaos-apps#install) and install JDownloader from it.
- **umbrelOS:** add the [community app store](https://github.com/junkerderprovinz/umbrel-apps#install) and install JDownloader from it.

### Proxmox VE

JDownloader runs on Proxmox VE 9.2 from its image, tested there. Proxmox 9.1 and newer turn the container image into a container of its own. Without the Docker layer, JDownloader needs less memory and disk, and Proxmox backs it up together with its container. Its data stays in folders under `/srv/jdownloader` on the host. Proxmox still calls this a technology preview.

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/junkerderprovinz/proxmox-apps/main/image.sh) install jdownloader
```

To update, run the same line with `update` in place of `install`. It replaces the container and keeps the folders and the address.

Docker works just as well, nothing is wrong with it. Create a container with Docker using the Community Scripts and start the compose file in it, as under [Other Docker hosts](#other-docker-hosts):

```bash
bash -c "$(curl -fsSL https://raw.githubusercontent.com/community-scripts/ProxmoxVE/main/ct/docker.sh)"
```

For a virtual machine instead, take `vm/docker-vm.sh` from the same place.

### Synology

In Container Manager (DSM 7.2 or newer), open **Project** and click **Create**. Pick a folder for JDownloader and upload [compose.yaml](compose.yaml). Container Manager does not create missing folders, so create the ones the file names under `volumes` in File Station first.

### QNAP

In Container Station, open **Applications** and click **Create**. Paste [compose.yaml](compose.yaml) and point the folders under `volumes` at a share, for example `/share/Container/jdownloader`.

### UGREEN

In the Docker app of UGOS Pro, open **Project** and click **Create**. Pick a folder for JDownloader and paste [compose.yaml](compose.yaml).

On its first start the container takes over the folders under `volumes`. Set `PUID` and `PGID` to your own user's IDs so the files stay yours and you can still open them over the network. `id` over SSH shows them, and the first user on a Synology is usually 1026 in group 100.

<sub>The Synology logo is a trademark of Synology Inc. and the QNAP logo a trademark of QNAP Systems, Inc., both registered in Taiwan and other regions.</sub>

<br>

<p><a id="7-how-ai-is-used-here" href="#7-how-ai-is-used-here"><picture><source media="(prefers-color-scheme: dark)" srcset=".github/assets/sections/7-how-ai-is-used-here-dark.svg"><img src=".github/assets/sections/7-how-ai-is-used-here.svg" alt="7. How AI is used here" width="100%"></picture></a></p>

One knight builds this, and AI is one of the tools I work with, the same way I work with an editor or a compiler. It helps me write code and documentation and it checks my work, and that saves me a good many evenings. It does not make the decisions, though. I read and understand everything before it ships, and if something here breaks, that is on me and not on the tool.

You do not have to take my word for it. The code is open and every release note is written by hand. The issue tracker shows how problems actually get handled, including the ones I got wrong the first time. If you find something that is not right, open an issue and I will look at it.

<br>

Questions, bugs, ideas or feature requests? Please [open a GitHub issue](https://github.com/junkerderprovinz/jdownloader/issues).

<br>

<sub>The packaging in this repository is AGPL-3.0. JDownloader 2 keeps its own <a href="https://jdownloader.org/license">licence</a>, and the bundled icon set is JDownloader's Icons8 icons under <a href="https://icons8.com/license">CC BY-ND 3.0</a>; see <a href="LICENSE">LICENSE</a>.</sub>

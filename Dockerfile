# syntax=docker/dockerfile:1.29@sha256:572cebbc2b15e6f84c077742952674889cb63cd5e9b80abdffcbe587b6f19183
#
# JDownloader 2 for Unraid on the LinuxServer Selkies base image.
# https://github.com/junkerderprovinz/jdownloader
# AGPL-3.0-only for this wrapper; JDownloader 2 has its own licence.

# The Selkies base breaks compatibility between flavors, so the flavor is pinned.
# ubunturesolute is Ubuntu 26.04 with Selkies 2.0.
# renovate: datasource=docker depName=ghcr.io/linuxserver/baseimage-selkies
ARG BASE_TAG=ubunturesolute@sha256:d4ae325a438128738bfb058ef4f8e9b08ff11233e450944c40c6de23d317b7c7

# The agent clicks through the first-run and update installer dialogs, which JD
# forces whenever the GUI is visible (UpdateController) and no config can suppress.
# It also enforces the dark chrome and guards two AppWork/jsyntaxpane NPEs that fire
# under FlatLaf and break the Event Scripter editor; those bytecode guards need ASM,
# shaded into the agent jar.
FROM eclipse-temurin:25.0.5.1_2-jdk@sha256:eb239215d8ac266fa3bee3a79b24274dcfb53ce7e762d24d2147685435b1aaec AS agent-builder
WORKDIR /build
# ASM (BSD-3-Clause) is pinned and checked against its SHA-256, so a swapped
# artifact fails the build.
ADD https://repo1.maven.org/maven2/org/ow2/asm/asm/9.7.1/asm-9.7.1.jar /build/asm.jar
COPY agent/ /build/
# JD runs on the Java 21 runtime, so --release 21 keeps a newer build JDK from
# producing class files that runtime refuses (UnsupportedClassVersionError). ASM is
# unpacked into the jar so the -javaagent is self-contained; JD loads its own ASM
# through a separate launcher loader, so the two do not collide.
RUN set -eux; \
    echo "8cadd43ac5eb6d09de05faecca38b917a040bb9139c7edeb4cc81c740b713281  /build/asm.jar" > asm.jar.sha256; \
    sha256sum -c asm.jar.sha256; \
    mkdir -p out; \
    find src -name '*.java' > sources.txt; \
    javac --release 21 -cp asm.jar -d out @sources.txt; \
    jar xf asm.jar org/objectweb/asm; \
    jar cfm jd-dialog-agent.jar manifest.mf -C out . org

FROM ghcr.io/linuxserver/baseimage-selkies:${BASE_TAG}

LABEL maintainer="junkerderprovinz"
LABEL org.opencontainers.image.title="jdownloader"
LABEL org.opencontainers.image.description="JDownloader 2 für Unraid: schlanke, moderne Dark-Mode-GUI (komplettes monochromes Carbon #161616, nicht nur die Menüleiste) auf Selkies, Multi-Language"
LABEL org.opencontainers.image.source="https://github.com/junkerderprovinz/jdownloader"
LABEL org.opencontainers.image.licenses="AGPL-3.0-only"
LABEL org.opencontainers.image.vendor="junkerderprovinz"
LABEL homepage.group="Downloads" \
      homepage.name="JDownloader" \
      homepage.icon="https://raw.githubusercontent.com/junkerderprovinz/unraid-apps/main/jdownloader/icon.png" \
      homepage.description="Download manager on a web desktop" \
      glance.name="JDownloader" \
      glance.icon="https://raw.githubusercontent.com/junkerderprovinz/unraid-apps/main/jdownloader/icon.png" \
      glance.description="Download manager on a web desktop"

# TITLE feeds the PWA manifest and SELKIES_UI_TITLE the tab and sidebar title
# of the Selkies client; this base needs both.
#
# Selkies turns basic auth on by default and will not start without a password,
# so SELKIES_ENABLE_BASIC_AUTH=false keeps a container without one free of a
# login. Selkies listens on localhost only, so a real CUSTOM_USER/PASSWORD is
# enforced by nginx, the one reachable entry point.
#
# Unlike the sibling Selkies images, RESTART_APP stays unset: autostart
# supervises JD itself, with a fast-exit counter, a capped backoff and a pause
# while JD relaunches for an update, so the base watchdog would race it for the
# same process. PIXELFLUX_WAYLAND stays unset because JD's window and agent
# handling is built on X11.
ENV TITLE="JDownloader 2" \
    SELKIES_UI_TITLE="JDownloader 2" \
    SELKIES_ENABLE_BASIC_AUTH="false"

# Swing takes its scale once, when the JVM starts, and cannot follow the DPI
# Selkies hands each browser, so a HiDPI browser streaming in physical pixels
# would show JD at half size. Streaming every browser at its CSS size keeps JD
# the same size on any display. HiDPI can still be switched on per browser in
# the Selkies sidebar; the DPI stays at 96 because JD would not follow a higher
# one.
ENV SELKIES_USE_CSS_SCALING="true" \
    SELKIES_SCALING_DPI="96"

# The upgrade takes the fixes Ubuntu and Docker have published since
# LinuxServer built the base. Its edits to package config files such as
# sudoers are kept, and xvfb is held because the base replaces its Xvfb with
# a patched build that an upgraded package would overwrite.
RUN set -eux; \
    apt-get update; \
    apt-mark hold xvfb; \
    DEBIAN_FRONTEND=noninteractive apt-get upgrade -y \
        -o Dpkg::Options::=--force-confdef -o Dpkg::Options::=--force-confold; \
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        # A full JRE, since the JD GUI needs AWT and Swing
        openjdk-21-jre \
        wget ca-certificates \
        # JD needs ffmpeg and ffprobe to mux DASH streams (YouTube serves video and
        # audio separately). On Linux JD fetches no ffmpeg build of its own, so
        # without a system binary the streams stay apart and JD opens its "FFmpeg
        # missing" dialog. 10-jdownloader-setup writes the path into FFmpegSetup.
        ffmpeg \
        # Java renders text through fontconfig
        fontconfig \
        fonts-noto fonts-noto-color-emoji \
        fonts-dejavu fonts-dejavu-core fonts-dejavu-extra \
        fonts-liberation fonts-liberation2 \
        fonts-hack \
        locales coreutils \
        # openbox-xdg-autostart needs PyXDG
        python3-xdg \
        # Rounds the dialog window corners for jd-highlighter. The xrender backend
        # works on the GPU-less Xvfb display, and /defaults/picom.conf turns off
        # everything that would compete with the Selkies encoder.
        picom; \
    # Build the font cache so Java finds the fonts on the first start
    fc-cache -f -v >/dev/null 2>&1 || true; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*


# Firefox for JD's captcha flow, off by default. Nothing launches it and it is not
# JD's URL handler unless JD_ENABLE_BROWSER=true, in which case 10-jdownloader-setup
# wires it up at runtime (mimeapps default, XDG_CURRENT_DESKTOP, BROWSER). With it
# on, JD's "solve in browser" flow for reCAPTCHA, hCaptcha and Turnstile opens on
# the Selkies desktop and is solved from the container's IP, the same IP the
# download uses, since the tokens are bound to it. JD's built-in JAC still solves
# classic image captchas, so most users never need this.
#
# The packages come from Mozilla's own apt repo (amd64 and arm64), because Ubuntu's
# "firefox" package is a Snap stub and Snaps do not run inside containers.
RUN set -eux; \
    install -d -m 0755 /etc/apt/keyrings; \
    wget -qO /etc/apt/keyrings/packages.mozilla.org.asc \
        https://packages.mozilla.org/apt/repo-signing-key.gpg; \
    echo "deb [signed-by=/etc/apt/keyrings/packages.mozilla.org.asc] https://packages.mozilla.org/apt mozilla main" \
        > /etc/apt/sources.list.d/mozilla.list; \
    printf 'Package: *\nPin: origin packages.mozilla.org\nPin-Priority: 1000\n' \
        > /etc/apt/preferences.d/mozilla; \
    apt-get update; \
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        firefox \
        xdg-utils; \
    # JD opens links through xdg-open, gio and this .desktop Exec. ff-launch moves
    # Firefox's stdio off JD's ProcessBuilder pipe, so Firefox is not killed by
    # SIGPIPE when JD reaps xdg-open. DBusActivatable=false makes gio honour Exec
    # instead of activating Firefox over D-Bus and bypassing the wrapper.
    sed -i -E 's#^Exec=(/usr/lib/firefox/)?firefox#Exec=/usr/local/bin/ff-launch#' \
        /usr/share/applications/firefox.desktop; \
    if grep -q '^DBusActivatable' /usr/share/applications/firefox.desktop; then \
        sed -i 's/^DBusActivatable=.*/DBusActivatable=false/' /usr/share/applications/firefox.desktop; \
    else \
        echo 'DBusActivatable=false' >> /usr/share/applications/firefox.desktop; \
    fi; \
    # Without systemd, dbus-daemon cannot exec these services and logs "Activated
    # service '...' failed: Permission denied" on every link click.
    for svc in login1 timedate1 hostname1 locale1 network1 systemd1; do \
        rm -f "/usr/share/dbus-1/system-services/org.freedesktop.${svc}.service"; \
    done; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

# Keeps an enabled Firefox from starting crash-reporter background tasks on the
# GPU-less Xvfb display.
ENV MOZ_CRASHREPORTER_DISABLE=1


# The base serves the web client without a cache header, so browsers keep the
# page for days and show a black "connecting" screen while the container is
# stopped. no-cache makes every load ask the container first.
RUN set -eux; \
    conf=/defaults/default.conf; \
    grep -q 'location SUBFOLDER {' "$conf"; \
    sed -i 's|^\( *\)location SUBFOLDER {|&\n\1  add_header Cache-Control "no-cache" always;|' "$conf"

COPY rootfs/ /

# rootfs/ adds svc-xorg/dependencies.d/init-dpi so our oneshot settles the DPI
# before Xvfb starts. If a base update renamed that service, the COPY above
# would create svc-xorg as a directory with a dependency and no `type` file.
# s6-rc-compile would then abort in stage 2 and every container would exit at
# boot while the build stays green, so the failure would only show up in users'
# logs. Checking for the base's own `type` file makes it a build error instead.
RUN set -eux; \
    t=/etc/s6-overlay/s6-rc.d/svc-xorg/type; \
    [ -f "$t" ] || { echo "ERROR: $t missing: the selkies base renamed or dropped svc-xorg; re-point rootfs/etc/s6-overlay/s6-rc.d/svc-xorg/dependencies.d/init-dpi at the new service"; exit 1; }; \
    echo "jdownloader: dpi oneshot ordered before svc-xorg"

# The banner's source is .github/assets/banner-raw.txt. tr strips the Windows CRs
# and is byte-safe for the block characters.
COPY .github/assets/banner-raw.txt /usr/local/share/banner-raw.txt
RUN tr -d '\r' < /usr/local/share/banner-raw.txt > /usr/local/share/banner.txt

# Keeps our banner (print-banner.sh) the only branding in the init log. The
# linuxserver.io logo comes from init-adduser's `branding` file, which is emptied,
# and the "To support LSIO projects visit / donate" lines are echoed by
# init-adduser/run, which loses those two lines. The GID/UID block stays because it
# confirms the applied PUID/PGID; its echo stays valid because the donate lines sit
# between the opening `echo '` and the closing quote.
RUN set -eux; \
    : > /etc/s6-overlay/s6-rc.d/init-adduser/branding 2>/dev/null || true; \
    run=/etc/s6-overlay/s6-rc.d/init-adduser/run; \
    if [ -f "$run" ]; then \
        sed -i -e '/To support LSIO projects visit:/d' -e '\#linuxserver\.io/donate#d' "$run"; \
    fi

# The JD Highlighter themes render over the Plain control defaults in place, so the
# theme script needs the shipped files to bring Plain Dark and Plain Light back.
RUN mkdir -p /opt/JDownloader/flatlaf-defaults/plain && \
    cp /opt/JDownloader/flatlaf-defaults/FlatDarkLaf.properties \
       /opt/JDownloader/flatlaf-defaults/FlatLightLaf.properties \
       /opt/JDownloader/flatlaf-defaults/plain/

# autostart loads the agent through JAVA_TOOL_OPTIONS.
COPY --from=agent-builder /build/jd-dialog-agent.jar /opt/JDownloader/jd-dialog-agent.jar

RUN chmod +x \
    /usr/local/bin/ff-launch \
    /etc/s6-overlay/s6-rc.d/init-dpi/run \
    /usr/local/bin/jdownloader-language.sh \
    /usr/local/bin/jdownloader-theme.sh \
    /usr/local/bin/jdownloader-downloaddir.sh \
    /usr/local/bin/disable-tray.py \
    /usr/local/bin/jdownloader-noads.py \
    /usr/local/bin/kill-tray-extension.py \
    /usr/local/bin/print-banner.sh \
    /etc/cont-init.d/10-jdownloader-setup \
    /etc/s6-overlay/s6-rc.d/init-jdownloader/run \
    /etc/s6-overlay/s6-rc.d/svc-de/finish \
    /defaults/autostart \
    /defaults/startwm.sh

# init-nginx copies /usr/share/selkies/www/icon.png to favicon.ico and icon.png in
# the served web root on every start and builds the PWA manifest around ${TITLE},
# so replacing that one PNG brands the whole web UI. The check fails the build if
# the base moves the file, so CI and the weekly rebuild catch it.
COPY .github/assets/icon.png /usr/local/share/jdownloader-icon.png
RUN set -eux; \
    dst=/usr/share/selkies/www/icon.png; \
    [ -f "$dst" ] || { echo "ERROR: $dst missing: the selkies base layout changed, update the branding override"; exit 1; }; \
    cp /usr/local/share/jdownloader-icon.png "$dst"; \
    echo "jdownloader: branded selkies icon at $dst"

# JD writes its settings only in its JVM shutdown hook, which needs longer than
# s6's default grace time of 3 s; cut short, it loses settings such as hidden
# columns. svc-de's finish script sends SIGTERM to the JVM and waits for it.
ENV S6_KILL_GRACETIME=30000 \
    S6_SERVICES_GRACETIME=30000

# Defaults the Unraid template can override:
# JD_LANG       UI language as an ISO code (de, en, fr, ...)
# JD_THEME      jd-highlighter-dark (also Dark), jd-highlighter-light, plain-dark
#               (Carbon #161616), Light or JDDEFAULT: the look a container starts with.
#               A look and an accent picked in JD's settings win over it.
# JD_SELFUPDATE false turns off JD's self-update checks. The same channel delivers
#               the hoster plugins, which go stale within weeks.
# JD_INST_DIR   install path, only worth changing for debugging
# JD_UI_SCALE   optional Swing scale such as 1.5 or 2, empty for 1x. The GUI renders
#               larger at full pixel density, so text stays sharp where browser
#               zoom would blur it by scaling up the Selkies H.264 stream.
ENV JD_LANG=en \
    JD_THEME=jd-highlighter-dark \
    JD_SELFUPDATE=true \
    JD_INST_DIR=/config/JDownloader \
    JD_UI_SCALE= \
    LANG=en_US.UTF-8 \
    LANGUAGE=en_US:en \
    LC_ALL=en_US.UTF-8

# CI passes the commit so users can check what their image was built from with
# `docker exec jdownloader cat /etc/jdownloader-build`. This is the last layer
# because BUILD_SHA changes on every commit and would bust the cache of every
# layer after it.
ARG BUILD_SHA=dev
ARG BUILD_DATE=unknown
RUN echo "sha=${BUILD_SHA}"   >  /etc/jdownloader-build && \
    echo "date=${BUILD_DATE}" >> /etc/jdownloader-build

# The base image exposes 3000 (HTTP) and 3001 (HTTPS).

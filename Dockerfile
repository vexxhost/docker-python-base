# SPDX-FileCopyrightText: © 2025 VEXXHOST, Inc.
# SPDX-License-Identifier: GPL-3.0-or-later

ARG FROM

FROM ${FROM}
ENV PATH=/var/lib/openstack/bin:$PATH

# Bullseye public LTS ended on 2026-08-31. Keep its final security packages
# available without changing the Python runtime used by this stable branch.
RUN <<'EOF' sh -eux
. /etc/os-release
if [ "$ID" = debian ] && [ "${VERSION_CODENAME:-}" = bullseye ]; then
    grep -qx 'deb http://deb.debian.org/debian-security bullseye-security main' /etc/apt/sources.list
    sed -i \
        's|^deb http://deb.debian.org/debian-security bullseye-security main$|deb [check-valid-until=no] http://snapshot.debian.org/archive/debian-security/20260901T000000Z/ bullseye-security main|' \
        /etc/apt/sources.list
fi
EOF
RUN --mount=type=bind,source=bindep.txt,target=/bindep.txt \
    --mount=type=bind,from=ghcr.io/vexxhost/build-utils:latest@sha256:269ad7ec5a1d8417be1f6602bea255c8a6eaacd14db9344aed2f9ec6fa88abb0,source=/bin,target=/build \
    /build/install-bindep-packages
COPY --from=ghcr.io/vexxhost/uwsgi-shutdown-manager:v0.2.0@sha256:9c22b66119a5e3f14321feb872350ac8dedc3afa6e9f07a9f36479271e56a4ef /uwsgi-shutdown-manager /usr/local/bin/uwsgi-shutdown-manager

# SPDX-FileCopyrightText: © 2025 VEXXHOST, Inc.
# SPDX-License-Identifier: GPL-3.0-or-later

ARG FROM

FROM ${FROM}
ENV PATH=/var/lib/openstack/bin:$PATH
RUN --mount=type=bind,source=bindep.txt,target=/bindep.txt \
    --mount=type=bind,from=ghcr.io/vexxhost/build-utils:latest@sha256:269ad7ec5a1d8417be1f6602bea255c8a6eaacd14db9344aed2f9ec6fa88abb0,source=/bin,target=/build \
    /build/install-bindep-packages
COPY --from=ghcr.io/vexxhost/uwsgi-manager:v0.3.0@sha256:ff32d23323ca499f2b4d8e6ec4b2c4aaae8d2bddc2410d92408e846ef3537d37 /uwsgi-manager /usr/local/bin/uwsgi-manager
RUN ln -s uwsgi-manager /usr/local/bin/uwsgi-shutdown-manager

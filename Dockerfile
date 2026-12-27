# SPDX-FileCopyrightText: © 2025 VEXXHOST, Inc.
# SPDX-License-Identifier: GPL-3.0-or-later

ARG FROM

FROM ${FROM}
ENV PATH=/var/lib/openstack/bin:$PATH
RUN --mount=type=bind,source=bindep.txt,target=/bindep.txt \
    --mount=type=bind,from=ghcr.io/vexxhost/build-utils:latest@sha256:269ad7ec5a1d8417be1f6602bea255c8a6eaacd14db9344aed2f9ec6fa88abb0,source=/bin,target=/build \
    /build/install-bindep-packages
COPY --from=ghcr.io/vexxhost/uwsgi-shutdown-manager:v0.1.0@sha256:62879f57979d4d270fae5a9f1b78672af9b9a68536e6472baf672180c7f6e4da /uwsgi-shutdown-manager /usr/local/bin/uwsgi-shutdown-manager

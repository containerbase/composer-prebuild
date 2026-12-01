FROM ghcr.io/containerbase/base:15.1.1@sha256:ed7ec130559e108238a0e2bee40cc96c214f3f7638b8960aa531e1445f20a745

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh

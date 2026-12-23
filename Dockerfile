FROM ghcr.io/containerbase/base:15.1.55@sha256:97aa37484736279fc22eb1593f61598214c73cb82a70a388956de2e2db8e3a2e

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.1

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh

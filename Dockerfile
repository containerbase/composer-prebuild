FROM ghcr.io/containerbase/base:15.1.37@sha256:0ca21fc5c5134ad3293cdcf41cd89839014ffcb296ec0a6f082959efb044b6ee

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh

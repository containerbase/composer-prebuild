FROM ghcr.io/containerbase/base:15.1.35@sha256:56e48136c038400ce35835f337761ff5887f6930703aa8a01d8f5fae8fd7616d

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.0

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh

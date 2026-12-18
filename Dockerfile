FROM ghcr.io/containerbase/base:15.1.44@sha256:dd2029367f337e86e4adda25750d36fc0c91ffb439f2eb2afd10ceabc2df2838

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.1

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh

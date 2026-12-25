FROM ghcr.io/containerbase/base:15.1.59@sha256:14d551fc9db6f1a8b44686aec2174901390a9518583f9d6ad4976b5992678331

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.1

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh

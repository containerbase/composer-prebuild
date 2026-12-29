FROM ghcr.io/containerbase/base:15.1.68@sha256:97ad84bd5b8e19a030cefee90a79a1631031fd2d99a9d1799009034b388aaaef

# required to test composer
# renovate: datasource=github-releases packageName=containerbase/php-prebuild
RUN install-tool php 8.6.1

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=composer

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh

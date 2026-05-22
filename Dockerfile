# syntax=docker/dockerfile:1
#
# Development-oriented Dockerfile for Rolebook.
# This image is what `docker compose up` builds. It mounts the source
# tree at runtime so that local edits live-reload.
#
# For a production release image, switch to a multi-stage build that
# runs `mix release` and emits a slim runtime image. Out of scope for
# the base commit.

ARG ELIXIR_VERSION=1.18.3
ARG OTP_VERSION=27.3
ARG DEBIAN_VERSION=bookworm-20250630-slim

FROM hexpm/elixir:${ELIXIR_VERSION}-erlang-${OTP_VERSION}-debian-${DEBIAN_VERSION}

ENV LANG=C.UTF-8 \
    MIX_ENV=dev \
    PHX_BIND_ALL=true \
    PORT=4000

RUN apt-get update -y \
    && apt-get install -y --no-install-recommends \
        build-essential \
        ca-certificates \
        curl \
        git \
        inotify-tools \
        libstdc++6 \
        locales \
        openssl \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN mix local.hex --force && mix local.rebar --force

COPY mix.exs mix.lock* ./
COPY config ./config

RUN mix deps.get

COPY . .

EXPOSE 4000

CMD ["mix", "phx.server"]

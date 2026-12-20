#!/bin/sh
# shellcheck shell=dash

set -eu

init_database() {
  # `navidrome plugin` subcommands open SQLite directly without running
  # schema migrations (`db.Init`), so on a fresh /data directory or after
  # an upgrade with pending migrations they fail against the old schema.
  # `artwork status` calls `db.Init` safely before CLI subcommands run.
  navidrome --nobanner artwork status
}

fetch_plugin() {
  local name="$1"
  local repo="$2"
  local version="$3"
  local checksum="$4"

  local target="/data/plugins/${name}.ndp"
  local tmp="${target}.tmp.ndp"
  local url="https://github.com/${repo}/releases/download/${version}/${name}.ndp"

  if [ -f "$target" ] && echo "${checksum}  ${target}" | sha256sum -c -s; then
    return 0
  fi

  wget -qO "$tmp" "$url"
  echo "${checksum}  ${tmp}" | sha256sum -c -s
  navidrome --nobanner plugin validate "$tmp"
  mv "$tmp" "$target"
}

configure_plugin() {
  local name="$1"
  shift

  navidrome --nobanner plugin edit "$name" "$@" --config-file -
  navidrome --nobanner plugin enable "$name"
}

configure_plugins() {
  mkdir -p /data/plugins
  trap 'rm -f /data/plugins/*.tmp.ndp' EXIT

  fetch_plugin apple-music navidrome/apple-music-plugin "$PLUGINS_APPLE_MUSIC_VERSION" "$PLUGINS_APPLE_MUSIC_SHA256"

  fetch_plugin audiomuseai NeptuneHub/AudioMuse-AI-NV-plugin "$PLUGINS_AUDIOMUSEAI_VERSION" "$PLUGINS_AUDIOMUSEAI_SHA256"

  fetch_plugin oidc-login navidrome/oidc-plugin "$PLUGINS_OIDC_LOGIN_VERSION" "$PLUGINS_OIDC_LOGIN_SHA256"

  navidrome --nobanner plugin rescan

  configure_plugin apple-music <<EOF
{
  "enable_album_images": false
}
EOF

  configure_plugin audiomuseai <<EOF
{
  "apiToken": "$AUDIOMUSE_API_TOKEN",
  "apiUrl": "$AUDIOMUSE_API_URL",
  "instantMixSource": "dclap"
}
EOF

  configure_plugin oidc-login --all-users --create-users --link-by-username <<EOF
{
  "idps": [
    {
      "id": "authelia",
      "label": "Sign in with Authelia",
      "issuer": "https://accounts.guedescloud.com.br",
      "clientId": "navidrome",
      "clientSecret": "$OIDC_CLIENT_SECRET"
    }
  ]
}
EOF
}

init_database
configure_plugins

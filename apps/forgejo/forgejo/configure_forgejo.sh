#!/usr/bin/env bash

set -euo pipefail

echo '==== BEGIN FORGEJO CONFIGURATION ===='

/usr/local/bin/docker-setup.sh

{ # try
  forgejo -c "${GITEA_APP_INI}" migrate
} || { # catch
  echo "Forgejo migrate might fail due to database connection... This init-container will try again in a few seconds"
  exit 1
}

function configure_oauth() {
  local OAUTH_NAME='oidc'
  local full_auth_list
  full_auth_list=$(forgejo -c "${GITEA_APP_INI}" admin auth list --vertical-bars)
  local actual_auth_table=''

  # Strip any log output emitted above the auth table header.
  local regex="(.*)(ID\s+\|Name\s+\|Type\s+\|Enabled.*)"
  if [[ "${full_auth_list}" =~ $regex ]]; then
    actual_auth_table=$(echo "${BASH_REMATCH[2]}" | tail -n+2)
  else
    echo "ERROR: 'configure_oauth' was not able to determine the current list of authentication sources."
    echo "DEBUG: Output of 'forgejo admin auth list --vertical-bars'"
    echo "--"
    echo "${full_auth_list}"
    echo "--"
    exit 1
  fi

  local AUTH_ID
  AUTH_ID=$(echo "${actual_auth_table}" | grep -E "\|${OAUTH_NAME}\s+\|" | grep -iE '\|OAuth2\s+\|' | awk '{print $1}' || true)

  local -a oauth_args=(
    --name "${OAUTH_NAME}"
    --provider openidConnect
    --key forgejo
    --secret "${FORGEJO_OIDC_CLIENT_SECRET}"
    --auto-discover-url https://accounts.guedescloud.com.br/.well-known/openid-configuration
    --scopes openid
    --scopes profile
    --scopes email
    --scopes groups
    --group-claim-name groups
    --admin-group admin
    --skip-local-2fa
  )

  if [[ -z "${AUTH_ID}" ]]; then
    echo "No oauth configuration found with name '${OAUTH_NAME}'. Installing it now..."
    forgejo -c "${GITEA_APP_INI}" admin auth add-oauth "${oauth_args[@]}"
    echo '...installed.'
  else
    echo "Existing oauth configuration with name '${OAUTH_NAME}': '${AUTH_ID}'. Running update to sync settings..."
    forgejo -c "${GITEA_APP_INI}" admin auth update-oauth --id "${AUTH_ID}" "${oauth_args[@]}"
    echo '...sync settings done.'
  fi
}

configure_oauth

function configure_runner() {
  forgejo -c "${GITEA_APP_INI}" forgejo-cli actions register --keep-labels --secret "${SHARED_SECRET}"
}

configure_runner

echo '==== END FORGEJO CONFIGURATION ===='

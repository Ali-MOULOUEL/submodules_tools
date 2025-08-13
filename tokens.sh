#!/usr/bin/env bash

die() { echo "$*" >&2; exit 2; }
needs_arg() { if [ -z "$OPTARG" ]; then die "No arg for --$OPT option"; fi; }

userProtected="$USER"
userUnProtected="$USER"

while getopts p:u:-: OPT; do
  # Support long options: https://stackoverflow.com/a/28466267/519360
  if [ "$OPT" = "-" ]; then
    OPT="${OPTARG%%=*}"
    OPTARG="${OPTARG#"$OPT"}"
    OPTARG="${OPTARG#=}"
  fi
  case "$OPT" in
    p | userProtected )     needs_arg; userProtected="$OPTARG" ;;
    u | userUnProtected )   needs_arg; userUnProtected="$OPTARG" ;;
    \? ) exit 2 ;;
    * )  die "Illegal option --$OPT" ;;
  esac
done
shift $((OPTIND-1))

artifactory_dt_url=artifactory.dt.renault.com
artifactory_sop_url=artifactory.sop.renault.fr
artifactory_tls_url=artifactory.tls.renault.fr

access_docker_token() {
    url=$1
    user=$2

    if ! pass show "docker-credential-helpers/$(echo -n "$url" | base64)/$user" 2> /dev/null
    then
        echo "No GPG entry found." >&2
        echo "Run \"docker login https://$url --username $user\" and enter your token." >&2
    fi
}

echo "$* (with tokens access)"

# shellcheck disable=SC2068
GITLAB_API_TOKEN="$(pass show "git/https/gitlabee.dt.renault.com/$USER" | head -n1)" \
ARTIFACTORY_DT_TOKEN="$(access_docker_token "$artifactory_dt_url" "$USER")" \
ARTIFACTORY_SOP_TOKEN="$(access_docker_token "$artifactory_sop_url" "$USER")" \
ARTIFACTORY_TLS_TOKEN="$(access_docker_token "$artifactory_tls_url" "$USER")" \
ARTIFACTORY_DT_UNPROTECTED_TOKEN="$(access_docker_token "$artifactory_dt_url" "$userUnProtected")" \
ARTIFACTORY_SOP_UNPROTECTED_TOKEN="$(access_docker_token "$artifactory_sop_url" "$userUnProtected")" \
ARTIFACTORY_TLS_UNPROTECTED_TOKEN="$(access_docker_token "$artifactory_tls_url" "$userUnProtected")" \
ARTIFACTORY_DT_PROTECTED_TOKEN="$(access_docker_token "$artifactory_dt_url" "$userProtected")" \
ARTIFACTORY_SOP_PROTECTED_TOKEN="$(access_docker_token "$artifactory_sop_url" "$userProtected")" \
ARTIFACTORY_TLS_PROTECTED_TOKEN="$(access_docker_token "$artifactory_tls_url" "$userProtected")" \
"$@"

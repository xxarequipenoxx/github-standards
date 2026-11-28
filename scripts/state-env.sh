#!/usr/bin/env bash
# Prepares the shell for `tofu init`, `plan` and `apply` in terraform/ (README, section 2).
# Source it, never run it: the exports must reach the calling shell.
#
#   source scripts/state-env.sh          # then: cd terraform && tofu init ... (README)
#   source scripts/state-env.sh --clear  # unsets everything it set
#
# What it sets, values never printed:
# - TFSTATE_BUCKET, TFSTATE_S3_REGION, TFSTATE_S3_ENDPOINT: the platform's Hetzner state bucket,
#   read from the repository variables of platform-infra (they are not secrets);
# - AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY: the bucket's S3 keys, typed at the prompt;
# - TF_ENCRYPTION: client-side state and plan encryption, from platform-infra's
#   scripts/tofu-encryption.sh and the owner's passphrase file (same as every platform state);
# - GITHUB_TOKEN: the fine-grained token of this configuration (README, section 3), last, so
#   the gh calls above still use the GitHub CLI login.

_gse_names=(TFSTATE_BUCKET TFSTATE_S3_REGION TFSTATE_S3_ENDPOINT AWS_ACCESS_KEY_ID
  AWS_SECRET_ACCESS_KEY TF_ENCRYPTION GITHUB_TOKEN)
_gse_platform="${PLATFORM_INFRA_DIR:-${HOME}/projects/platform-infra}"
_gse_token_file="${HOME}/.config/github-standards/token"

_gse_secret() { # prompt without echo; zsh and bash spell read differently
  local value
  if [[ -n "${ZSH_VERSION:-}" ]]; then
    read -rs "value?$2: "
  else
    read -rsp "$2: " value
  fi
  echo >&2
  [[ -n "${value}" ]] || { echo "error: $1 is empty" >&2; return 1; }
  export "$1=${value}"
}

_gse_main() {
  local name value
  if [[ "${1:-}" == "--clear" ]]; then
    unset "${_gse_names[@]}"
    echo "state environment cleared" >&2
    return 0
  fi
  for name in TFSTATE_BUCKET TFSTATE_S3_REGION TFSTATE_S3_ENDPOINT; do
    # gh api, not `gh variable get` (absent from older gh releases); the CLI login, not GITHUB_TOKEN.
    value="$(GITHUB_TOKEN='' gh api "repos/xxarequipenoxx/platform-infra/actions/variables/${name}" --jq .value 2>/dev/null)" ||
      { echo "error: cannot read ${name} from platform-infra (gh auth status)" >&2; return 1; }
    export "${name}=${value}"
  done
  if [[ -z "${AWS_ACCESS_KEY_ID:-}" || -z "${AWS_SECRET_ACCESS_KEY:-}" ]]; then
    _gse_secret AWS_ACCESS_KEY_ID "State bucket S3 access key" || return 1
    _gse_secret AWS_SECRET_ACCESS_KEY "State bucket S3 secret key" || return 1
  fi
  [[ -x "${_gse_platform}/scripts/tofu-encryption.sh" ]] ||
    { echo "error: ${_gse_platform}/scripts/tofu-encryption.sh not found (set PLATFORM_INFRA_DIR)" >&2; return 1; }
  eval "$("${_gse_platform}/scripts/tofu-encryption.sh" --export)" || return 1
  [[ -r "${_gse_token_file}" ]] || { echo "error: ${_gse_token_file} is missing (README, section 3)" >&2; return 1; }
  GITHUB_TOKEN="$(<"${_gse_token_file}")"
  export GITHUB_TOKEN
  for name in "${_gse_names[@]}"; do
    [[ -n "$(printenv "${name}")" ]] && echo "set     ${name}" >&2
  done
  echo "ready (state ${TFSTATE_BUCKET}, ${TFSTATE_S3_REGION}); clear with: source scripts/state-env.sh --clear" >&2
}

_gse_main "$@"

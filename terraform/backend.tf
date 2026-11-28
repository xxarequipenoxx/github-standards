# State in the platform's Hetzner Object Storage state bucket (platform-infra ADR 0015 and
# docs/runbooks/state-backend.md), under its own key. The bucket, its location and endpoint are
# the TFSTATE_* variables of platform-infra and stay out of Git: scripts/state-env.sh exports
# them with the bucket's S3 keys and the client-side encryption, then `tofu init` passes them
# with -backend-config (README, section 2).
#
# No use_lockfile: it needs conditional writes, which Hetzner does not support on a versioned
# bucket. Plans and applies run by hand, one at a time (README, section 2).
#
# The skip_* flags are what an S3-compatible endpoint without IAM, STS and the AWS checksum
# extensions needs; they change nothing about the state itself.

terraform {
  backend "s3" {
    key                         = "github-standards/repositories.tfstate"
    skip_credentials_validation = true
    skip_region_validation      = true
    skip_requesting_account_id  = true
    skip_metadata_api_check     = true
    skip_s3_checksum            = true
  }
}

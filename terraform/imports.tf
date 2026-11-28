# Everything the six repositories of repositories.tf already have on GitHub, imported instead
# of created: the first state of this configuration was lost when the state moved from OVH to
# Hetzner (2026-11-28), and a create of an existing repository or ruleset fails or duplicates
# it. An import of a resource already in state is a no-op, so these blocks stay harmless after
# the first apply. Ruleset ids listed on 2026-11-28 with
# `gh api repos/xxarequipenoxx/<repository>/rulesets`. tofu test cannot import through a mocked
# provider, so the root test sets import_projects = false.

locals {
  managed_repositories = {
    github_standards = { name = "github-standards", private = false, main = 24851485, tags = 24851487 }
    repo_template    = { name = "repo-template", private = true, main = 24851786, tags = 24851787 }
    web_kit          = { name = "web-kit", private = true, main = 25435345, tags = 25435347 }
    kubernetes_infra = { name = "platform-infra", private = true, main = 25435339, tags = 25435341 }
    onibat           = { name = "Onibat", private = true, main = 25435336, tags = 25435337 }
    ai_agentic_setup = { name = "ai-agentic-setup", private = true, main = 25435331, tags = 25435334 }
  }
  managed_imports = var.import_projects ? local.managed_repositories : {}
}

# Module addresses are static in import blocks, so one block per module and resource kind.
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "github_standards" }
  to       = module.github_standards.github_repository.this
  id       = each.value.name
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "github_standards" }
  to       = module.github_standards.github_repository_ruleset.main
  id       = "${each.value.name}:${each.value.main}"
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "github_standards" }
  to       = module.github_standards.github_repository_ruleset.release_tags
  id       = "${each.value.name}:${each.value.tags}"
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "github_standards" }
  to       = module.github_standards.github_repository_vulnerability_alerts.this
  id       = each.value.name
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "github_standards" }
  to       = module.github_standards.github_repository_dependabot_security_updates.this
  id       = each.value.name
}

import {
  for_each = { for k, r in local.managed_imports : k => r if k == "repo_template" }
  to       = module.repo_template.github_repository.this
  id       = each.value.name
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "repo_template" }
  to       = module.repo_template.github_repository_ruleset.main
  id       = "${each.value.name}:${each.value.main}"
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "repo_template" }
  to       = module.repo_template.github_repository_ruleset.release_tags
  id       = "${each.value.name}:${each.value.tags}"
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "repo_template" }
  to       = module.repo_template.github_repository_vulnerability_alerts.this
  id       = each.value.name
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "repo_template" }
  to       = module.repo_template.github_repository_dependabot_security_updates.this
  id       = each.value.name
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "repo_template" }
  to       = module.repo_template.github_actions_repository_access_level.this[0]
  id       = each.value.name
}

import {
  for_each = { for k, r in local.managed_imports : k => r if k == "web_kit" }
  to       = module.web_kit.github_repository.this
  id       = each.value.name
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "web_kit" }
  to       = module.web_kit.github_repository_ruleset.main
  id       = "${each.value.name}:${each.value.main}"
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "web_kit" }
  to       = module.web_kit.github_repository_ruleset.release_tags
  id       = "${each.value.name}:${each.value.tags}"
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "web_kit" }
  to       = module.web_kit.github_repository_vulnerability_alerts.this
  id       = each.value.name
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "web_kit" }
  to       = module.web_kit.github_repository_dependabot_security_updates.this
  id       = each.value.name
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "web_kit" }
  to       = module.web_kit.github_actions_repository_access_level.this[0]
  id       = each.value.name
}

import {
  for_each = { for k, r in local.managed_imports : k => r if k == "kubernetes_infra" }
  to       = module.kubernetes_infra.github_repository.this
  id       = each.value.name
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "kubernetes_infra" }
  to       = module.kubernetes_infra.github_repository_ruleset.main
  id       = "${each.value.name}:${each.value.main}"
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "kubernetes_infra" }
  to       = module.kubernetes_infra.github_repository_ruleset.release_tags
  id       = "${each.value.name}:${each.value.tags}"
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "kubernetes_infra" }
  to       = module.kubernetes_infra.github_repository_vulnerability_alerts.this
  id       = each.value.name
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "kubernetes_infra" }
  to       = module.kubernetes_infra.github_repository_dependabot_security_updates.this
  id       = each.value.name
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "kubernetes_infra" }
  to       = module.kubernetes_infra.github_actions_repository_access_level.this[0]
  id       = each.value.name
}

import {
  for_each = { for k, r in local.managed_imports : k => r if k == "onibat" }
  to       = module.onibat.github_repository.this
  id       = each.value.name
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "onibat" }
  to       = module.onibat.github_repository_ruleset.main
  id       = "${each.value.name}:${each.value.main}"
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "onibat" }
  to       = module.onibat.github_repository_ruleset.release_tags
  id       = "${each.value.name}:${each.value.tags}"
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "onibat" }
  to       = module.onibat.github_repository_vulnerability_alerts.this
  id       = each.value.name
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "onibat" }
  to       = module.onibat.github_repository_dependabot_security_updates.this
  id       = each.value.name
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "onibat" }
  to       = module.onibat.github_actions_repository_access_level.this[0]
  id       = each.value.name
}

import {
  for_each = { for k, r in local.managed_imports : k => r if k == "ai_agentic_setup" }
  to       = module.ai_agentic_setup.github_repository.this
  id       = each.value.name
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "ai_agentic_setup" }
  to       = module.ai_agentic_setup.github_repository_ruleset.main
  id       = "${each.value.name}:${each.value.main}"
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "ai_agentic_setup" }
  to       = module.ai_agentic_setup.github_repository_ruleset.release_tags
  id       = "${each.value.name}:${each.value.tags}"
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "ai_agentic_setup" }
  to       = module.ai_agentic_setup.github_repository_vulnerability_alerts.this
  id       = each.value.name
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "ai_agentic_setup" }
  to       = module.ai_agentic_setup.github_repository_dependabot_security_updates.this
  id       = each.value.name
}
import {
  for_each = { for k, r in local.managed_imports : k => r if k == "ai_agentic_setup" }
  to       = module.ai_agentic_setup.github_actions_repository_access_level.this[0]
  id       = each.value.name
}

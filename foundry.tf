module "foundry" {
  source = "git::https://github.com/tech4life-labs/azure-terraform-foundry-agent-service.git?ref=ed4e29d68df807faaa369930714799f8a889a047" # v1.0.0

  name           = "chatapp"
  name_suffix    = var.name_suffix
  resource_group = data.azurerm_resource_group.chatapp_infra
  location       = data.azurerm_resource_group.chatapp_infra.location

  project_access = {
    developers = {
      principal_id   = data.azurerm_resource_group.chatapp_infra.tags["group_developers"]
      principal_type = "Group"
      role           = "Foundry User"
    }
  }

  deployments = {
    "gpt-6-luna" = {
      model = {
        name    = "gpt-6-luna"
        format  = "OpenAI"
        version = "2026-09-22"
      }
      sku = {
        name     = "GlobalStandard"
        capacity = 50
      }
    }
  }

  tags = module.metadata.tags
}

[![Deploy](https://github.com/tech4life-labs/chatapp-infrastructure/actions/workflows/deploy.yml/badge.svg)](https://github.com/tech4life-labs/chatapp-infrastructure/actions/workflows/deploy.yml)

# chatapp-infrastructure

Azure resources for the chat app. Currently a Microsoft Foundry account and project with one model.

The resource group, state container and CI identities come from the `azure-terraform-bootstrap` repository, where the
project is called `chatapp-infra`. Foundry comes from the `azure-terraform-foundry-agent-service` module.

## Workflows

| File         | Trigger                | Does                               |
|--------------|------------------------|------------------------------------|
| `pr.yml`     | Pull request to `main` | Checks the code and shows the plan |
| `deploy.yml` | Push to `main`         | Plans and applies                  |

To look at a plan locally:

```sh
export ARM_SUBSCRIPTION_ID=$(az account show --query id -o tsv)
terraform init
terraform plan
```

## Destroying

```sh
terraform destroy
```

Azure keeps a deleted Foundry account for 48 hours, and its name stays taken. To create it again sooner, delete it for
good first. **This can't be undone:**

```sh
az cognitiveservices account purge --name aif-acc-chatapp-prd1 --resource-group rg-chatapp-infra-prd1 --location eastus2
```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.17.3 |
| <a name="requirement_azapi"></a> [azapi](#requirement\_azapi) | ~> 2.14.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | ~> 5.16.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | 5.16.0 |

## Modules

| Name | Source | Version |
| ---- | ------ | ------- |
| <a name="module_foundry"></a> [foundry](#module\_foundry) | git::https://github.com/tech4life-labs/azure-terraform-foundry-agent-service.git | ed4e29d68df807faaa369930714799f8a889a047 |
| <a name="module_metadata"></a> [metadata](#module\_metadata) | git::https://github.com/tech4life-labs/azure-terraform-labels.git | 4dccfc9bfbc84d00efe9023facfc6edc9cf81046 |

## Resources

| Name | Type |
| ---- | ---- |
| [azurerm_resource_group.chatapp_infra](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/resource_group) | data source |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_environment"></a> [environment](#input\_environment) | Environment name. Also the name of its GitHub environment | `string` | `"prod"` | no |
| <a name="input_name_suffix"></a> [name\_suffix](#input\_name\_suffix) | Suffix for resource names, the same as in the bootstrap repository | `string` | `"prd1"` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_ai_project_endpoint"></a> [ai\_project\_endpoint](#output\_ai\_project\_endpoint) | The address apps use to reach the Foundry project |
<!-- END_TF_DOCS -->

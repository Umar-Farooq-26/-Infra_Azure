variable "my_storage_account" {
    type = map(object({
        name = string
        resource_group_name = string
        location = string
        account_tier = string
        account_replication_type = string
    }))  
}

# variable "storage_account_data" {
#     type = object({
#         name = string
#         resource_group_name = string
#     })
# }

# variable "my_storage_container" {
#     type = map(object({
#         name = string
#         storage_account_id = string
#         container_access_type = string
#     }))
  
# }
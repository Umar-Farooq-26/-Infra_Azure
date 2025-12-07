variable "vnet-app" {
    type = map(object({
        name = string
        resource_group_name = string
        location = string
        address_space = list(string)

        subnets = map(object({
            name = string
            address_prefixes = list(string)
        }))
    }))
}

# variable "subnet" {

#     type = map(object({
#         name = string
#         resource_group_name = string
#         virtual_network_name = string
#         address_prefixes = list(string)
#     }))
# }
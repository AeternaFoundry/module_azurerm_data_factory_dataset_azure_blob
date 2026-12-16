variable "data_factory_dataset_azure_blobs" {
  description = <<EOT
Map of data_factory_dataset_azure_blobs, attributes below
Required:
    - data_factory_id
    - linked_service_name
    - name
Optional:
    - additional_properties
    - annotations
    - description
    - dynamic_filename_enabled
    - dynamic_path_enabled
    - filename
    - folder
    - parameters
    - path
    - schema_column (block):
        - description (optional)
        - name (required)
        - type (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    data_factory_id          = string
    linked_service_name      = string
    name                     = string
    additional_properties    = optional(map(string))
    annotations              = optional(list(string))
    description              = optional(string)
    dynamic_filename_enabled = optional(bool)
    dynamic_path_enabled     = optional(bool)
    filename                 = optional(string)
    folder                   = optional(string)
    parameters               = optional(map(string))
    path                     = optional(string)
    schema_column = optional(list(object({
      description = optional(string)
      name        = string
      type        = optional(string)
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.data_factory_dataset_azure_blobs : (
        !can(regex("^[-.+?/<>*%&:\\\\]+$", v.name))
      )
    ])
    error_message = "any of '-' '.', '+', '?', '/', '<', '>', '*', '%', '&', ':', '\\', are not allowed"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_dataset_azure_blobs : (
        can(regex("^(/[^/]+/[^/]+)+$", v.data_factory_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_dataset_azure_blobs : (
        length(v.linked_service_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_dataset_azure_blobs : (
        v.path == null || (length(v.path) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_dataset_azure_blobs : (
        v.filename == null || (length(v.filename) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_dataset_azure_blobs : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_dataset_azure_blobs : (
        v.folder == null || (length(v.folder) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_dataset_azure_blobs : (
        v.schema_column == null || alltrue([for item in v.schema_column : (length(item.name) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_dataset_azure_blobs : (
        v.schema_column == null || alltrue([for item in v.schema_column : (item.type == null || (contains(["Byte", "Byte[]", "Boolean", "Date", "DateTime", "DateTimeOffset", "Decimal", "Double", "Guid", "Int16", "Int32", "Int64", "Single", "String", "TimeSpan"], item.type)))])
      )
    ])
    error_message = "must be one of: \"Byte\", \"Byte[]\", \"Boolean\", \"Date\", \"DateTime\", \"DateTimeOffset\", \"Decimal\", \"Double\", \"Guid\", \"Int16\", \"Int32\", \"Int64\", \"Single\", \"String\", \"TimeSpan\""
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_dataset_azure_blobs : (
        v.schema_column == null || alltrue([for item in v.schema_column : (item.description == null || (length(item.description) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
}


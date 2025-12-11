# Key Pair Module Variables

variable "key_name" {
  description = "Name for the key pair"
  type        = string
}

variable "output_path" {
  description = "Path where to save the private key file"
  type        = string
  default     = "."
}

variable "tags" {
  description = "Tags to apply to the key pair"
  type        = map(string)
  default     = {}
}

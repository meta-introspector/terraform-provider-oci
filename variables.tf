variable "compartment_id" {
  description = "Compartment OCID where the instance will be created. (Required)"
  type        = string
}

variable "subnet_id" {
  description = "Subnet OCID to place the instance in. (Required)"
  type        = string
}

variable "availability_domain" {
  description = "Availability Domain (exact name) for the instance. (Required)"
  type        = string
}

variable "ubuntu_image_ocid" {
  description = "OCID of an Ubuntu ARM64 image. Find an Ubuntu arm64 image in the Console and paste its OCID. (Required)"
  type        = string
}

variable "shape" {
  description = "Compute shape for ARM64. VM.Standard.A1.Flex is inexpensive and ARM-based."
  type        = string
  default     = "VM.Standard.A1.Flex"
}

variable "display_name" {
  description = "Instance display name"
  type        = string
  default     = "oneclick-arm-bootstrap"
}

variable "assign_public_ip" {
  description = "Whether to give the instance a public IP. Set false if you will use private networking or a bastion."
  type        = bool
  default     = true
}

variable "ssh_public_key" {
  description = "SSH public key to inject to the ubuntu user (single-line). Supply your public key to enable SSH access."
  type        = string
  default     = ""
}

variable "repo_url" {
  description = "Git clone URL for the repo to run on boot. Default is the public pick-up-nix repo."
  type        = string
  default     = "https://github.com/meta-introspector/pick-up-nix.git"
}

variable "branch" {
  description = "Branch to checkout in the repo."
  type        = string
  default     = "main"
}

variable "submodule" {
  description = "Path (relative inside repo) of the submodule or folder containing the Rust bootstrap. Use '.' for repo root."
  type        = string
  default     = "."
}

variable "target_arch" {
  description = "Rust/cargo target triple or arch string (e.g. aarch64-unknown-linux-gnu). Use the native target for fastest builds on an ARM VM."
  type        = string
  default     = "aarch64-unknown-linux-gnu"
}

variable "ssh_user" {
  description = "User to run the bootstrap as (Ubuntu cloud images normally provide 'ubuntu')."
  type        = string
  default     = "ubuntu"
}

variable "freeform_tags" {
  description = "Optional freeform tags map"
  type        = map(string)
  default     = {}
}
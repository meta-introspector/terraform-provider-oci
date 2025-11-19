resource "oci_core_instance" "oneclick" {
  availability_domain = var.availability_domain
  compartment_id      = var.compartment_id
  display_name        = var.display_name
  shape               = var.shape

  source_details {
    source_type = "image"
    image_id    = var.ubuntu_image_ocid
  }

  create_vnic_details {
    subnet_id        = var.subnet_id
    assign_public_ip = var.assign_public_ip
    display_name     = "${var.display_name}-vnic"
  }

  metadata = {
    ssh_authorized_keys = var.ssh_public_key
    user_data           = base64encode(templatefile("${path.module}/cloud-init.tpl", {
      repo_url    = var.repo_url
      branch      = var.branch
      submodule   = var.submodule
      target_arch = var.target_arch
      ssh_user    = var.ssh_user
    }))
  }

  timeouts {
    create = "30m"
  }

  freeform_tags = var.freeform_tags
}
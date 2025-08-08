# VM Information Outputs
output "vm_id" {
  description = "The ID of the created VM"
  value       = proxmox_virtual_environment_vm.ubuntu_vm.vm_id
}

output "vm_name" {
  description = "The name of the created VM"
  value       = proxmox_virtual_environment_vm.ubuntu_vm.name
}

output "vm_node" {
  description = "The Proxmox node where the VM is running"
  value       = proxmox_virtual_environment_vm.ubuntu_vm.node_name
}

output "vm_template_name" {
  description = "The template name used to create the VM"
  value       = var.vm_template
}

output "vm_template_id" {
  description = "The template ID used to create the VM"
  value       = local.template_vm_id
}

# VM Configuration Outputs
output "vm_cores" {
  description = "Number of CPU cores assigned to the VM"
  value       = var.vm_cores
}

output "vm_memory" {
  description = "Amount of memory (MB) assigned to the VM"
  value       = var.vm_memory
}

output "vm_sockets" {
  description = "Number of CPU sockets assigned to the VM"
  value       = var.vm_sockets
}

# Network Information
output "vm_ip_config" {
  description = "IP configuration of the VM"
  value       = var.vm_ip_config
  sensitive   = false
}

output "vm_network_bridge" {
  description = "Network bridge used by the VM"
  value       = var.vm_network_bridge
}

# Cloud-Init Information
output "vm_ci_user" {
  description = "Cloud-init username"
  value       = var.vm_ci_user
}

# VM Status and Connection Info
output "vm_tags" {
  description = "Tags assigned to the VM"
  value       = var.vm_tags
}

# SSH Connection Information
output "ssh_connection_info" {
  description = "SSH connection information for the VM"
  value = var.vm_ip_config != "" && var.vm_ip_config != "ip=dhcp" && var.vm_ci_user != "" ? {
    user = var.vm_ci_user
    host = split("/", split("=", var.vm_ip_config)[1])[0]
    command = "ssh ${var.vm_ci_user}@${split("/", split("=", var.vm_ip_config)[1])[0]}"
  } : {
    user = var.vm_ci_user
    host = "DHCP - check Proxmox console for IP"
    command = "Check Proxmox console for assigned IP address"
  }
}

# Summary Output
output "vm_summary" {
  description = "Summary of the created VM"
  value = {
    id          = proxmox_virtual_environment_vm.ubuntu_vm.vm_id
    name        = proxmox_virtual_environment_vm.ubuntu_vm.name
    node        = proxmox_virtual_environment_vm.ubuntu_vm.node_name
    template_id = local.template_vm_id
    template_name = var.vm_template
    cores       = var.vm_cores
    memory      = var.vm_memory
    ip_config   = var.vm_ip_config
    tags        = var.vm_tags
  }
}

# Debugging
output "template_vms_debug" {
    value = local.template_vms
}

output "all_vm_names" {
    value = [for vm in data.proxmox_virtual_environment_vms.all_vms.vms : vm.name]
}
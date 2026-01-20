output "master_nodes" {
  value = {
    master_01 = {
      vm_id      = module.master_01.vm_id
      ip_address = module.master_01.ip_address
    }
    master_02 = {
      vm_id      = module.master_02.vm_id
      ip_address = module.master_02.ip_address
    }
    master_03 = {
      vm_id      = module.master_03.vm_id
      ip_address = module.master_03.ip_address
    }
  }
  description = "Master node details"
}

output "worker_nodes" {
  value = {
    worker_01 = {
      vm_id      = module.worker_01.vm_id
      ip_address = module.worker_01.ip_address
    }
    worker_02 = {
      vm_id      = module.worker_02.vm_id
      ip_address = module.worker_02.ip_address
    }
    worker_03 = {
      vm_id      = module.worker_03.vm_id
      ip_address = module.worker_03.ip_address
    }
  }
  description = "Worker node details"
}

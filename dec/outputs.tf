output "nlb_public_ip" {
  value = one([
    for l in yandex_lb_network_load_balancer.web_nlb.listener :
    one(l.external_address_spec).address
  ])
}

output "web_public_ips" {
  value = [for vm in yandex_compute_instance.web : vm.network_interface[0].nat_ip_address]
}

output "manafishrov_vaultwarden_pocketid_client_id" {
  value = pocketid_client.vaultwarden.id
}

output "manafishrov_vaultwarden_pocketid_client_secret" {
  value     = pocketid_client.vaultwarden.client_secret
  sensitive = true
}

output "manafishrov_nextcloud_pocketid_client_id" {
  value = pocketid_client.nextcloud.id
}

output "manafishrov_nextcloud_pocketid_client_secret" {
  value     = pocketid_client.nextcloud.client_secret
  sensitive = true
}

output "manafishrov_leafen_pocketid_client_id" {
  value = pocketid_client.leafen.id
}

output "manafishrov_leafen_pocketid_client_secret" {
  value     = pocketid_client.leafen.client_secret
  sensitive = true
}

output "manafishrov_hermes_pocketid_client_id" {
  value = pocketid_client.hermes.id
}

output "manafishrov_hermes_pocketid_client_secret" {
  value     = pocketid_client.hermes.client_secret
  sensitive = true
}

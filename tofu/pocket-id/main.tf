# Emails are for verifying addresses and for notices about sign-ins. Login codes
# stay off: everyone's address is a mailbox that itself needs a Pocket ID login,
# so a code can't help someone who is locked out. Use a one-time login link from
# the admin page, or `pocket-id one-time-access-token` in the pod.
resource "pocketid_application_config" "recovery" {
  smtp_enabled = "true"
  smtp_host    = "mail-eu.smtp2go.com"
  smtp_port    = "465"
  smtp_tls     = "tls"
  smtp_from    = "no-reply@manafishrov.com"
  smtp_user    = "pocket-id-manafish"
  # Never kept in the state. Raise the version to send a new password.
  smtp_password_wo         = var.manafishrov_pocketid_smtp_password
  smtp_password_wo_version = 1

  email_verification           = "optional"
  email_login_codes            = "disabled"
  email_login_codes_for_admins = "false"
}

resource "pocketid_group" "vaultwarden" {
  name          = "vaultwarden"
  friendly_name = "Vaultwarden Users"
}

resource "pocketid_client" "vaultwarden" {
  name                = "Vaultwarden"
  callback_urls       = ["https://vault.manafishrov.com/identity/connect/oidc-signin"]
  launch_url          = "https://vault.manafishrov.com"
  pkce_enabled        = true
  allowed_user_groups = [pocketid_group.vaultwarden.id]
}

resource "pocketid_group" "nextcloud" {
  name          = "nextcloud"
  friendly_name = "Nextcloud Users"
}

resource "pocketid_group" "admin" {
  name          = "admin"
  friendly_name = "Administrators"
}

resource "pocketid_group" "management" {
  name          = "management"
  friendly_name = "Management Team"
}

resource "pocketid_client" "nextcloud" {
  name          = "Nextcloud"
  callback_urls = ["https://cloud.manafishrov.com/apps/user_oidc/code"]
  launch_url    = "https://cloud.manafishrov.com"
  pkce_enabled  = true
  allowed_user_groups = sort([
    pocketid_group.nextcloud.id,
    pocketid_group.admin.id,
    pocketid_group.management.id,
  ])
}

resource "pocketid_group" "leafen" {
  name          = "leafen"
  friendly_name = "Leafen Users"
}

resource "pocketid_client" "leafen" {
  name = "Hub"
  # Leafen makes the ID in this address when its Pocket ID connection is
  # created, so a rebuilt Leafen needs a new one.
  callback_urls       = ["https://hub.manafishrov.com/api/leafen/v1/auth/providers/oidc-bmdw3am0dxqlddu/callback"]
  launch_url          = "https://hub.manafishrov.com"
  pkce_enabled        = true
  allowed_user_groups = [pocketid_group.leafen.id]
}

# Whoever can open these screens can use every account the agent is signed in
# to, so they have a group of their own.
resource "pocketid_group" "hermes" {
  name          = "hermes"
  friendly_name = "Hermes Users"
}

resource "pocketid_client" "hermes" {
  name = "Hermes"
  callback_urls = [
    "https://hermes-browser.manafishrov.com/oauth2/callback",
    "https://hermes-phone.manafishrov.com/oauth2/callback",
  ]
  launch_url          = "https://hermes-browser.manafishrov.com"
  pkce_enabled        = true
  allowed_user_groups = [pocketid_group.hermes.id]
}

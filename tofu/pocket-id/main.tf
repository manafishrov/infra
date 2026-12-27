resource "pocketid_application_config" "recovery" {
  smtp_enabled          = "true"
  smtp_host             = "smtp.resend.com"
  smtp_port             = "465"
  smtp_from             = "noreply@manafishrov.com"
  smtp_user             = "resend"
  smtp_password         = var.manafishrov_pocketid_resend_smtp_password
  smtp_tls              = "tls"
  smtp_skip_cert_verify = "false"

  # v3 leaves admins out of emailed login codes by default. Keep them included:
  # this is how an admin without a passkey gets back in.
  email_login_codes            = "enabled"
  email_login_codes_for_admins = "true"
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

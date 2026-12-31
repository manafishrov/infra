# Pocket ID sends no email: everyone's address is a mailbox that itself needs a
# Pocket ID login, so an emailed code can't help someone who is locked out. Use a
# one-time login link from the admin page, or `pocket-id one-time-access-token`
# in the pod. Keep these values set: the provider leaves live settings as they
# are when they are removed from here.
resource "pocketid_application_config" "recovery" {
  smtp_enabled  = "false"
  smtp_host     = ""
  smtp_port     = ""
  smtp_from     = ""
  smtp_user     = ""
  smtp_password = ""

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

# Everyone in this group shares the team's one space.
resource "pocketid_group" "opencloud" {
  name          = "opencloud"
  friendly_name = "OpenCloud Users"
}

# The apps use fixed public client IDs, so each gets a client with that ID.
# The web client's ID is set to match WEB_OIDC_CLIENT_ID.
locals {
  opencloud_clients = {
    web = {
      name      = "OpenCloud"
      client_id = "OpenCloudWeb"
      callback_urls = [
        "https://drive.manafishrov.com/",
        "https://drive.manafishrov.com/oidc-callback.html",
        "https://drive.manafishrov.com/oidc-silent-redirect.html",
      ]
      logout_callback_urls = ["https://drive.manafishrov.com"]
      launch_url           = "https://drive.manafishrov.com"
    }
    desktop = {
      name                 = "OpenCloud Desktop"
      client_id            = "OpenCloudDesktop"
      callback_urls        = ["http://127.0.0.1", "http://localhost"]
      logout_callback_urls = null
      launch_url           = null
    }
    android = {
      name                 = "OpenCloud Android"
      client_id            = "OpenCloudAndroid"
      callback_urls        = ["oc://android.opencloud.eu"]
      logout_callback_urls = null
      launch_url           = null
    }
    ios = {
      name                 = "OpenCloud iOS"
      client_id            = "OpenCloudIOS"
      callback_urls        = ["oc://ios.opencloud.eu"]
      logout_callback_urls = null
      launch_url           = null
    }
  }
}

resource "pocketid_client" "opencloud" {
  for_each = local.opencloud_clients

  name                 = each.value.name
  client_id            = each.value.client_id
  callback_urls        = each.value.callback_urls
  logout_callback_urls = each.value.logout_callback_urls
  launch_url           = each.value.launch_url
  is_public            = true
  pkce_enabled         = true

  allowed_user_groups = sort([
    pocketid_group.opencloud.id,
    pocketid_group.admin.id,
  ])
}

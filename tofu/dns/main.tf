data "cloudflare_zone" "manafishrov" {
  filter = {
    name = "manafishrov.com"
  }
}

locals {
  dns_records = {

    # Cloudflare flattens the CNAME, so it can sit next to the apex MX and
    # TXT records. The gateway redirects it to the website and, for JMAP
    # discovery, to the mail server.
    apex = {
      name    = "@"
      type    = "CNAME"
      content = "router.asgard.michaelbrusegard.com"
    }
    website = {
      name    = "www"
      type    = "A"
      content = "185.158.133.1"
    }
    lovable_website = {
      name    = "_lovable.www"
      type    = "TXT"
      content = "lovable_verify=9d45e49616e85ed56fb7a8f0b4b37e3fe60b1b69f88acad682aeb158a6ef3bc6"
    }

    files = {
      name    = "files"
      type    = "A"
      content = "185.158.133.1"
    }
    lovable_files = {
      name    = "_lovable.files"
      type    = "TXT"
      content = "lovable_verify=1633dd859817ff1068321b7dd3f0fa29bdb51a5cd7a4e94962465cd91130c1dc"
    }

    shopline = {
      name    = "vip"
      type    = "CNAME"
      content = "vip.myshopline.shop"
    }

    beta = {
      name    = "beta"
      type    = "CNAME"
      content = "router.asgard.michaelbrusegard.com"
    }

    join = {
      name    = "join"
      type    = "CNAME"
      content = "cname.tally.so"
    }

    landing = {
      name    = "landing"
      type    = "CNAME"
      content = "manafishrov.github.io"
    }
    ui = {
      name    = "ui"
      type    = "CNAME"
      content = "manafishrov.github.io"
    }
    sim = {
      name    = "sim"
      type    = "CNAME"
      content = "manafishrov.github.io"
    }

    s3 = {
      name    = "s3"
      type    = "CNAME"
      content = "router.asgard.michaelbrusegard.com"
    }
    id = {
      name    = "id"
      type    = "CNAME"
      content = "router.asgard.michaelbrusegard.com"
    }
    vault = {
      name    = "vault"
      type    = "CNAME"
      content = "router.asgard.michaelbrusegard.com"
    }
    cloud = {
      name    = "cloud"
      type    = "CNAME"
      content = "router.asgard.michaelbrusegard.com"
    }
    hub = {
      name    = "hub"
      type    = "CNAME"
      content = "router.asgard.michaelbrusegard.com"
    }
    # Where browsers send the sound and video of Leafen's calls.
    calls = {
      name    = "calls"
      type    = "CNAME"
      content = "router.asgard.michaelbrusegard.com"
    }
    # Proves the domain to Leafen, so Pocket ID users on it get an account.
    leafen_domain = {
      name    = "_leafen-challenge"
      type    = "TXT"
      content = "leafen-domain-verification=ldv_eTSQSh0zutofrUUtAO37gvbqGLSRsI8_"
    }
    office = {
      name    = "office"
      type    = "CNAME"
      content = "router.asgard.michaelbrusegard.com"
    }
    talk = {
      name    = "talk"
      type    = "CNAME"
      content = "router.asgard.michaelbrusegard.com"
    }
    whiteboard = {
      name    = "whiteboard"
      type    = "CNAME"
      content = "router.asgard.michaelbrusegard.com"
    }
    hermes_android = {
      name    = "hermes-android"
      type    = "CNAME"
      content = "router.asgard.michaelbrusegard.com"
    }
    hermes_browser = {
      name    = "hermes-browser"
      type    = "CNAME"
      content = "router.asgard.michaelbrusegard.com"
    }
    status = {
      name    = "status"
      type    = "CNAME"
      content = "router.asgard.michaelbrusegard.com"
    }
    mail = {
      name    = "mail"
      type    = "CNAME"
      content = "router.asgard.michaelbrusegard.com"
    }
    stalwart = {
      name    = "stalwart"
      type    = "CNAME"
      content = "router.asgard.michaelbrusegard.com"
      proxied = true
    }

    dmarc = {
      name    = "_dmarc"
      type    = "TXT"
      content = "v=DMARC1; p=reject; adkim=s; rua=mailto:postmaster@manafishrov.com"
    }

    dkim_k2_updates = {
      name    = "k2._domainkey.updates"
      type    = "CNAME"
      content = "dkim2.mcsv.net"
    }
    dkim_k3_updates = {
      name    = "k3._domainkey.updates"
      type    = "CNAME"
      content = "dkim3.mcsv.net"
    }

    protonmail_domainkey_updates = {
      name    = "protonmail._domainkey.updates"
      type    = "CNAME"
      content = "protonmail.domainkey.dvobtm6qh2g4ugep6qy5niizj5ksma5s7hdehpq7igj63htmwngja.domains.proton.ch"
    }
    protonmail2_domainkey_updates = {
      name    = "protonmail2._domainkey.updates"
      type    = "CNAME"
      content = "protonmail2.domainkey.dvobtm6qh2g4ugep6qy5niizj5ksma5s7hdehpq7igj63htmwngja.domains.proton.ch"
    }
    protonmail3_domainkey_updates = {
      name    = "protonmail3._domainkey.updates"
      type    = "CNAME"
      content = "protonmail3.domainkey.dvobtm6qh2g4ugep6qy5niizj5ksma5s7hdehpq7igj63htmwngja.domains.proton.ch"
    }

    updates_mx_protonmail = {
      name     = "updates"
      type     = "MX"
      content  = "mail.protonmail.ch"
      priority = 20
    }
    updates_mx_protonmail_sec = {
      name     = "updates"
      type     = "MX"
      content  = "mailsec.protonmail.ch"
      priority = 30
    }
    updates_spf = {
      name    = "updates"
      type    = "TXT"
      content = "v=spf1 include:_spf.protonmail.ch ~all"
    }
    updates_protonmail_verification = {
      name    = "updates"
      type    = "TXT"
      content = "protonmail-verification=acc7d667357e78d99f1a07a06b39bf6ffe63b11f"
    }

    stalwart_tlsrpt = {
      name    = "_smtp._tls"
      type    = "TXT"
      content = "v=TLSRPTv1; rua=mailto:postmaster@manafishrov.com"
    }
    stalwart_mta_sts_policy = {
      name = "_mta-sts"
      type = "TXT"
      # Senders refetch the policy when this id changes: set it to the date
      # whenever tofu/stalwart's stalwart_mta_sts changes.
      content = "v=STSv1; id=20261119"
    }
    stalwart_mta_sts = {
      name = "mta-sts"
      type = "CNAME"
      # Use the HTTPS Gateway, not the SMTP VIP's split-DNS address.
      content = "router.asgard.michaelbrusegard.com"
    }
    stalwart_mx = {
      name     = "@"
      type     = "MX"
      content  = "mx.manafishrov.com"
      priority = 10
    }
    # Backup MX on cortado: queues mail while the primary is unreachable and
    # hands it back over the pinned handoff; it never delivers locally.
    stalwart_backup_mx = {
      name     = "@"
      type     = "MX"
      content  = "router.midgard.michaelbrusegard.com"
      priority = 20
    }
    stalwart_spf = {
      name    = "@"
      type    = "TXT"
      content = "v=spf1 mx include:spf.smtp2go.com -all"
    }

    # Stalwart signs with these; the private keys live in infra-secrets.
    stalwart_dkim_rsa = {
      name    = "stalwart-rsa._domainkey"
      type    = "TXT"
      content = "v=DKIM1; k=rsa; p=MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAslFxpHYTY4Py1ITq+Siz5HYm/xDuj9eB6a+xqCkkvuVaB7laI2vpqre7A/BaDCIYcusNTdY/bHYM+ZOjD7/V0b/x1OShYh7nMd52gAAIot67OaO5tKdEkHUu9UOUm71MVGXud4LCFqcW1pj/mFxYw7NCibJU2gDNvWjWUnbFgt5pUwU+iJLM0GSdvCCaWbwzgIUuKNFQjJNnfsMCZfJPLfj4aKG5Mw8YD7DEaSYRgY1ThJygOE3JKm8tUHQ4fvRlH85T5unS5ahMVRTb3fZs4/IPhUxjTkAmCo6pZAt3GvznZYXEUZkHMZKNmKJpZR/GOv7ty6JQ2CrxtWg8wkOjpQIDAQAB"
    }
    stalwart_dkim_ed25519 = {
      name    = "stalwart-ed25519._domainkey"
      type    = "TXT"
      content = "v=DKIM1; k=ed25519; p=lkxrpwQPeXQR8sppBRJKTkOOE+ZX9BDpeRLhithgrSU="
    }

    # SMTP2GO outbound relay: bounce return path and DKIM. Its link-tracking
    # CNAME is left out because tracking stays off.
    smtp2go_return_path = {
      name    = "em1400169"
      type    = "CNAME"
      content = "return.smtp2go.net"
    }
    smtp2go_dkim = {
      name    = "s1400169._domainkey"
      type    = "CNAME"
      content = "dkim.smtp2go.net"
    }

    shopline_dkim_1 = {
      name    = "p2gdop53qr32xn65dpvz4p43yqbqn5ah._domainkey"
      type    = "CNAME"
      content = "p2gdop53qr32xn65dpvz4p43yqbqn5ah.dkim.amazonses.com"
    }
    shopline_dkim_2 = {
      name    = "dhcqvqxogor3tkiee5mse4jy6kcr6itx._domainkey"
      type    = "CNAME"
      content = "dhcqvqxogor3tkiee5mse4jy6kcr6itx.dkim.amazonses.com"
    }
    shopline_dkim_3 = {
      name    = "trj447hf7zklabqe2g7hzvraus4gwskq._domainkey"
      type    = "CNAME"
      content = "trj447hf7zklabqe2g7hzvraus4gwskq.dkim.amazonses.com"
    }
    shopline_edms_spf = {
      name    = "edms"
      type    = "TXT"
      content = "v=spf1 include:amazonses.com ~all"
    }
    shopline_edms_mx = {
      name     = "edms"
      type     = "MX"
      content  = "feedback-smtp.ap-northeast-2.amazonses.com"
      priority = 10
    }
    shopline_smartpush_verification = {
      name    = "smartpush"
      type    = "TXT"
      content = "v=d8ffe70d89347e3821f035bb2dc01a95"
    }

    lovable_email = {
      name    = "_lovable-email"
      type    = "TXT"
      content = "lovable_email_verify=db706f0f543b6750fefd12a755663b5fd2743aac7cf616352551f193ed35e17f"
      ttl     = 300
    }
    lovable_email_ns3 = {
      name    = "notify"
      type    = "NS"
      content = "ns3.lovable.cloud"
      ttl     = 300
    }
    lovable_email_ns4 = {
      name    = "notify"
      type    = "NS"
      content = "ns4.lovable.cloud"
      ttl     = 300
    }

    openai_business_profile_verification = {
      name    = "openai-business-profile"
      type    = "TXT"
      content = "openai-business-profile=2R7lszMMpC4kWyNjrFpboZOXf4IiHL33Ip1eA44ZMv4"
    }
  }
}

resource "cloudflare_dns_record" "manafishrov" {
  for_each = local.dns_records

  zone_id  = data.cloudflare_zone.manafishrov.zone_id
  name     = each.value.name
  type     = each.value.type
  content  = each.value.content
  ttl      = try(each.value.ttl, 1)
  proxied  = try(each.value.proxied, false)
  priority = try(each.value.priority, null)
}

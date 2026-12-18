locals {
  public_subdomains = toset([
    "accounts",
    "chat",
    "ci",
    "connect",
    "forge",
    "push",
    "rtc",
  ])
}

resource "cloudflare_dns_record" "terraform_managed_resource_95c2e3c0e8e56e3f9d3f588dbde17ac4_0" {
  content  = "163.176.153.241"
  name     = "guedescloud.com.br"
  proxied  = false
  tags     = []
  ttl      = 1
  type     = "A"
  zone_id  = var.zone_id
  settings = {}
}

resource "cloudflare_dns_record" "terraform_managed_resource_7646d9414ee5d880dfcd7de343eacdba_1" {
  content  = "2603:c021:c00d:5900:0:7470:66db:a442"
  name     = "guedescloud.com.br"
  proxied  = false
  tags     = []
  ttl      = 1
  type     = "AAAA"
  zone_id  = var.zone_id
  settings = {}
}

resource "cloudflare_dns_record" "public_subdomains" {
  for_each = local.public_subdomains

  content = "guedescloud.com.br"
  name    = "${each.key}.guedescloud.com.br"
  proxied = false
  tags    = []
  ttl     = 1
  type    = "CNAME"
  zone_id = var.zone_id
  settings = {
    flatten_cname = false
  }
}

resource "cloudflare_dns_record" "terraform_managed_resource_bd51af098a4f66919f4e5e175be2f4cb_3" {
  content = "rocketguedes.github.io"
  name    = "landscape.guedescloud.com.br"
  proxied = false
  tags    = []
  ttl     = 1
  type    = "CNAME"
  zone_id = var.zone_id
  settings = {
    flatten_cname = false
  }
}

resource "cloudflare_dns_record" "terraform_managed_resource_cae856caff0300d52f3cbdbe997557b0_6" {
  content  = "\"v=DMARC1; p=reject; sp=reject; adkim=s; aspf=s;\""
  name     = "_dmarc.guedescloud.com.br"
  proxied  = false
  tags     = []
  ttl      = 1
  type     = "TXT"
  zone_id  = var.zone_id
  settings = {}
}

resource "cloudflare_dns_record" "terraform_managed_resource_8a5ce312e3931f2472d1bdbdf1ce3d1a_7" {
  content  = "\"v=DKIM1; p=\""
  name     = "*._domainkey.guedescloud.com.br"
  proxied  = false
  tags     = []
  ttl      = 1
  type     = "TXT"
  zone_id  = var.zone_id
  settings = {}
}

resource "cloudflare_dns_record" "terraform_managed_resource_e8f5ffab1804df5673ec2ddf0b65216f_8" {
  content  = "\"v=spf1 -all\""
  name     = "guedescloud.com.br"
  proxied  = false
  tags     = []
  ttl      = 1
  type     = "TXT"
  zone_id  = var.zone_id
  settings = {}
}

resource "cloudflare_dns_record" "terraform_managed_resource_45e132348b1dad9010c6c23aca07253a_9" {
  content  = "\"ec32cebd6b750cf3ca1fea00ab3511bbfe227af414cf547d93d3ee9810bf89df\""
  name     = "hytale-server-verification.guedescloud.com.br"
  proxied  = false
  tags     = []
  ttl      = 1
  type     = "TXT"
  zone_id  = var.zone_id
  settings = {}
}

resource "cloudflare_dns_record" "hytale_play" {
  for_each = {
    A    = "163.176.153.241"
    AAAA = "2603:c021:c00d:5900:0:7470:66db:a442"
  }

  content  = each.value
  name     = "play.guedescloud.com.br"
  proxied  = false
  tags     = []
  ttl      = 1
  type     = each.key
  zone_id  = var.zone_id
  settings = {}
}

resource "cloudflare_dns_record" "hytale_srv" {
  depends_on = [cloudflare_dns_record.hytale_play]

  name    = "_hytale._udp.play.guedescloud.com.br"
  ttl     = 1
  type    = "SRV"
  zone_id = var.zone_id
  data = {
    priority = 0
    weight   = 5
    port     = 5520
    target   = "play.guedescloud.com.br"
  }

  lifecycle {
    ignore_changes = [priority]
  }
}

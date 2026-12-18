resource "oci_core_default_security_list" "default" {
  lifecycle {
    ignore_changes = [defined_tags, display_name, freeform_tags]
  }
  compartment_id             = var.compartment_id
  manage_default_resource_id = "ocid1.securitylist.oc1.sa-saopaulo-1.aaaaaaaaydp4im4f3x4lnufxjt37jhu73pnxzg2rsvac5mso72n2tq4khvaq"
  egress_security_rules {
    description      = ""
    destination      = "0.0.0.0/0"
    destination_type = "CIDR_BLOCK"
    protocol         = "all"
    stateless        = false
  }
  egress_security_rules {
    description      = ""
    destination      = "::/0"
    destination_type = "CIDR_BLOCK"
    protocol         = "all"
    stateless        = false
  }
  ingress_security_rules {
    description = ""
    protocol    = "1"
    source      = "10.0.0.0/16"
    source_type = "CIDR_BLOCK"
    stateless   = false
    icmp_options {
      code = -1
      type = 3
    }
  }
  ingress_security_rules {
    description = ""
    protocol    = "58"
    source      = "::/0"
    source_type = "CIDR_BLOCK"
    stateless   = false
    icmp_options {
      code = 0
      type = 2
    }
  }
  ingress_security_rules {
    description = ""
    protocol    = "1"
    source      = "0.0.0.0/0"
    source_type = "CIDR_BLOCK"
    stateless   = false
    icmp_options {
      code = 4
      type = 3
    }
  }
  ingress_security_rules {
    description = ""
    protocol    = "17"
    source      = "0.0.0.0/0"
    source_type = "CIDR_BLOCK"
    stateless   = false
    udp_options {
      max = 3478
      min = 3478
    }
  }
  ingress_security_rules {
    description = ""
    protocol    = "17"
    source      = "0.0.0.0/0"
    source_type = "CIDR_BLOCK"
    stateless   = false
    udp_options {
      max = 51820
      min = 51820
    }
  }
  ingress_security_rules {
    description = ""
    protocol    = "17"
    source      = "0.0.0.0/0"
    source_type = "CIDR_BLOCK"
    stateless   = false
    udp_options {
      max = 7882
      min = 7882
    }
  }
  ingress_security_rules {
    description = "Hytale Server"
    protocol    = "17"
    source      = "0.0.0.0/0"
    source_type = "CIDR_BLOCK"
    stateless   = false
    udp_options {
      max = 5520
      min = 5520
    }
  }
  ingress_security_rules {
    description = ""
    protocol    = "17"
    source      = "::/0"
    source_type = "CIDR_BLOCK"
    stateless   = false
    udp_options {
      max = 3478
      min = 3478
    }
  }
  ingress_security_rules {
    description = ""
    protocol    = "17"
    source      = "::/0"
    source_type = "CIDR_BLOCK"
    stateless   = false
    udp_options {
      max = 51820
      min = 51820
    }
  }
  ingress_security_rules {
    description = ""
    protocol    = "17"
    source      = "::/0"
    source_type = "CIDR_BLOCK"
    stateless   = false
    udp_options {
      max = 7882
      min = 7882
    }
  }
  ingress_security_rules {
    description = "Hytale Server"
    protocol    = "17"
    source      = "::/0"
    source_type = "CIDR_BLOCK"
    stateless   = false
    udp_options {
      max = 5520
      min = 5520
    }
  }
  ingress_security_rules {
    description = ""
    protocol    = "6"
    source      = "0.0.0.0/0"
    source_type = "CIDR_BLOCK"
    stateless   = false
    tcp_options {
      max = 443
      min = 443
    }
  }
  ingress_security_rules {
    description = ""
    protocol    = "6"
    source      = "0.0.0.0/0"
    source_type = "CIDR_BLOCK"
    stateless   = false
    tcp_options {
      max = 7881
      min = 7881
    }
  }
  ingress_security_rules {
    description = ""
    protocol    = "6"
    source      = "0.0.0.0/0"
    source_type = "CIDR_BLOCK"
    stateless   = false
    tcp_options {
      max = 80
      min = 80
    }
  }
  ingress_security_rules {
    description = ""
    protocol    = "6"
    source      = "::/0"
    source_type = "CIDR_BLOCK"
    stateless   = false
    tcp_options {
      max = 443
      min = 443
    }
  }
  ingress_security_rules {
    description = ""
    protocol    = "6"
    source      = "::/0"
    source_type = "CIDR_BLOCK"
    stateless   = false
    tcp_options {
      max = 7881
      min = 7881
    }
  }
  ingress_security_rules {
    description = ""
    protocol    = "6"
    source      = "::/0"
    source_type = "CIDR_BLOCK"
    stateless   = false
    tcp_options {
      max = 80
      min = 80
    }
  }
}

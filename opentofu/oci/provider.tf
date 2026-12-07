terraform {
  required_providers {
    oci = {
      source  = "oracle/oci"
      version = "~> 9"
    }
  }
}

provider "oci" {
  # Configuration options
}

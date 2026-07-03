terraform {
  required_providers {
    external = { source = "hashicorp/external", version = "2.3.5" }
  }
}
data "external" "x" {
  program = ["bash", "/tmp/tf-repro/extract.sh"]
}
output "p" { value = data.external.x.result }

# trigger plan

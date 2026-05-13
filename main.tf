# Terraform configuration that sleeps for 1 hour
# This uses a null_resource with a local-exec provisioner to execute a sleep command

terraform {
  required_version = ">= 1.0"
  required_providers {
    null = {
      source  = "hashicorp/null"
      version = "~> 3.0"
    }
  }
}

resource "null_resource" "sleep_one_hour" {
  # This resource will sleep for 1 hour (3600 seconds)
  provisioner "local-exec" {
    command = "sleep 3600"
  }

  # Optional: Add a trigger to force re-execution
  triggers = {
    always_run = timestamp()
  }
}

output "sleep_started" {
  value       = "Sleep started at ${timestamp()}"
  description = "Timestamp when the sleep operation started"
}

output "sleep_duration" {
  value       = "3600 seconds (1 hour)"
  description = "Duration of the sleep operation"
}

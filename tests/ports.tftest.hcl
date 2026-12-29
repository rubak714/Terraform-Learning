mock_provider "docker" {}

run "local_only" {
  command = plan
  assert {
    condition     = one(docker_container.web.ports).ip == "127.0.0.1" && one(docker_container.web.ports).internal == 80 && one(docker_container.web.ports).external == 8080
    error_message = "Expose nginx on loopback only, from 8080 to 80."
  }
}

run "change_host_port" {
  command = plan
  variables { host_port = 9090 }
  assert {
    condition     = output.url == "http://127.0.0.1:9090" && one(docker_container.web.ports).external == 9090
    error_message = "The printed address must follow the actual port."
  }
}

run "reject_privileged" {
  command = plan
  variables { host_port = 80 }
  expect_failures = [var.host_port]
}

run "reject_too_large" {
  command = plan
  variables { host_port = 65536 }
  expect_failures = [var.host_port]
}

run "reject_fraction" {
  command = plan
  variables { host_port = 8080.5 }
  expect_failures = [var.host_port]
}

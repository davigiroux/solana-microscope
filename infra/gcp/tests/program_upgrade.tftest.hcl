mock_provider "google" {}

variables {
  project_id             = "microscope-test"
  geyser_url             = "https://example.invalid:443"
  geyser_x_token         = "token"
  grafana_admin_password = "a-strong-password-for-tests"
  telegram_bot_token     = "000000:test"
  telegram_chat_id       = "-100000"
}

run "renders_a_program_upgrade_alert" {
  command = apply

  variables {
    program_id = "De1egAFMkMWZSN5rYXRj9CAdheBamobVNubTsi9avR44"
    alerts = [
      { kind = "program_upgrade", name = "program_upgraded", severity = "critical", channels = ["telegram"], label_fields = ["authority", "new_authority"] },
    ]
  }

  assert {
    condition     = strcontains(local.microscope_config, "kind = \"program_upgrade\"\nname = \"program_upgraded\"\n")
    error_message = "a program_upgrade alert renders its kind and action"
  }
}

run "rejects_an_unknown_alert_kind" {
  command = plan

  variables {
    program_id = "De1egAFMkMWZSN5rYXRj9CAdheBamobVNubTsi9avR44"
    alerts = [
      { kind = "loader", name = "program_upgraded", severity = "critical" },
    ]
  }

  expect_failures = [var.alerts]
}

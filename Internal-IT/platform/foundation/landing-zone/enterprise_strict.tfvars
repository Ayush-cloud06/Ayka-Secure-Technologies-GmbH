aws_region           = "eu-central-1"
security_alert_email = "secops@ayka.example"

# Account IDs for org-style multi-account deployment (AWS documentation IDs; replace them).
security_account_id = "111122223333"
dev_account_id      = "444455556666"
prod_account_id     = "777788889999"

# Stricter enterprise defaults.
vpc_quota            = 5
monthly_budget_limit = 20

features = {
  siem_integration = true
  quotas           = true
  break_glass      = true
  cost_controls    = true
}

# Compliance Report 🟢
**Decision:** PASS
**Schema Version:** 2.2
**Workload:** `Internal-IT/workloads/ayka-portal`
**Scan mode:** plan

## Summary Totals
Raw findings count every report from every tool; distinct issues count one issue on one resource once.

| Severity | Distinct issues | Raw findings |
|----------|-----------------|--------------|
| HIGH | 0 | 0 |
| MEDIUM | 0 | 0 |
| LOW | 6 | 6 |

## Mapping Coverage
_Share of reported findings that map to a control. It is not detection coverage: a problem no scanner reports never enters the denominator._

- **Reported findings:** 6
- **Mapped to a control:** 6
- **Unmapped:** 0
- **Share mapped:** 100.0%

## Distinct Issues
| Issue | Resource | Severity | Tools | Reports |
|-------|----------|----------|-------|---------|
| CLOUDWATCH_LOG_GROUP_KMS_ENCRYPTION | module.compute.aws_cloudwatch_log_group.ecs | LOW | checkov | 1 |
| CLOUDWATCH_LOG_GROUP_KMS_ENCRYPTION | module.compute.aws_cloudwatch_log_group.waf | LOW | checkov | 1 |
| CLOUDWATCH_LOG_GROUP_KMS_ENCRYPTION | module.networking.aws_cloudwatch_log_group.vpc_flow_logs | LOW | checkov | 1 |
| RDS_PERFORMANCE_INSIGHTS_ENCRYPTION | module.database.aws_db_instance.this | LOW | checkov | 1 |
| SECRETS_MANAGER_CMK_ENCRYPTION | module.database.aws_secretsmanager_secret.db | LOW | checkov | 1 |
| SNS_TOPIC_KMS_ENCRYPTION | module.storage.aws_sns_topic.bucket_events | LOW | checkov | 1 |

## Findings by Control
| Control ID | Title | Severity | ISO 27001 | SOC 2 | Findings | Resources |
|------------|-------|----------|-----------|-------|----------|-----------|
| CLOUDWATCH_LOG_GROUP_KMS_ENCRYPTION | CloudWatch log groups should use KMS-backed encryption | LOW | A.8.15, A.8.16, A.8.24 | CC6.1, CC7.2 | 3 | module.compute.aws_cloudwatch_log_group.ecs, module.compute.aws_cloudwatch_log_group.waf, module.... |
| RDS_PERFORMANCE_INSIGHTS_ENCRYPTION | RDS Performance Insights should use KMS-backed encryption | LOW | A.8.24 | CC6.1 | 1 | module.database.aws_db_instance.this |
| SECRETS_MANAGER_CMK_ENCRYPTION | Secrets Manager secrets should use a customer-managed KMS key | LOW | A.8.24 | CC6.1 | 1 | module.database.aws_secretsmanager_secret.db |
| SNS_TOPIC_KMS_ENCRYPTION | SNS topics should use KMS-backed encryption | LOW | A.8.24 | CC6.1 | 1 | module.storage.aws_sns_topic.bucket_events |

## SOC 2 Criteria Touched
_Criteria of controls with a counted or excepted finding in this run. Supported by the plan check, not met by it._

| Criterion | Controls |
|-----------|----------|
| CC6.1 | CLOUDWATCH_LOG_GROUP_KMS_ENCRYPTION, RDS_PERFORMANCE_INSIGHTS_ENCRYPTION, S3_ENCRYPTION_MISSING, S3_KMS_ENCRYPTION_REQUIRED, SECRETS_MANAGER_CMK_ENCRYPTION, SECRETS_MANAGER_ROTATION_DISABLED, SNS_TOPIC_KMS_ENCRYPTION |
| CC6.6 | SECURITY_GROUP_UNUSED |
| CC7.1 | WAF_LOG4J_PROTECTION |
| CC7.2 | CLOUDWATCH_LOG_GROUP_KMS_ENCRYPTION, S3_LOGGING_DISABLED |
| A1.2 | S3_REPLICATION_DISABLED |
| C1.1 | S3_ENCRYPTION_MISSING, S3_KMS_ENCRYPTION_REQUIRED |

## Excepted Findings (accepted with a reason, not counted)
| Tool | Source | Resource | Reason | Owner | Expires |
|------|--------|----------|--------|-------|---------|
| checkov | CKV_AWS_166 | module.backup.aws_backup_vault.this | False positive in plan scans. The vault sets kms_key_arn to the workload key (modules/backup/main.tf), but the key ARN is unknown until apply, so Checkov sees no key. | Ayush-cloud06 | 2027-04-16 |
| checkov | CKV2_AWS_5 | module.security.aws_security_group.alb | False positive. The group is attached in another module (compute/alb.tf, compute/ecs.tf, compute/ec2.tf, database/main.tf); CKV2_AWS_5 only checks attachments inside the module that declares the group. | Ayush-cloud06 | 2027-02-19 |
| checkov | CKV2_AWS_5 | module.security.aws_security_group.ec2 | False positive. The group is attached in another module (compute/alb.tf, compute/ecs.tf, compute/ec2.tf, database/main.tf); CKV2_AWS_5 only checks attachments inside the module that declares the group. | Ayush-cloud06 | 2027-02-19 |
| checkov | CKV2_AWS_5 | module.security.aws_security_group.ecs | False positive. The group is attached in another module (compute/alb.tf, compute/ecs.tf, compute/ec2.tf, database/main.tf); CKV2_AWS_5 only checks attachments inside the module that declares the group. | Ayush-cloud06 | 2027-02-19 |
| checkov | CKV2_AWS_5 | module.security.aws_security_group.rds | False positive. The group is attached in another module (compute/alb.tf, compute/ecs.tf, compute/ec2.tf, database/main.tf); CKV2_AWS_5 only checks attachments inside the module that declares the group. | Ayush-cloud06 | 2027-02-19 |
| checkov | CKV_AWS_145 | module.storage.aws_s3_bucket.access_logs | ALB access logs and S3 server access logs can only be delivered to a bucket encrypted with SSE-S3 (AES256), not SSE-KMS: https://docs.aws.amazon.com/elasticloadbalancing/latest/application/enable-access-logging.html https://docs.aws.amazon.com/AmazonS3/latest/userguide/enable-server-access-logging.html The data bucket (aws_s3_bucket.this) still uses the workload KMS key. | Ayush-cloud06 | 2027-03-19 |
| checkov | CKV2_AWS_76 | module.compute.aws_lb.app | The ALB's web ACL attaches AWSManagedRulesKnownBadInputsRuleSet, which carries the Log4j rules (compute/alb.tf); Checkov does not follow the separate aws_wafv2_web_acl_association to the ACL. | Ayush-cloud06 | 2027-02-05 |
| checkov | CKV_AWS_144 | module.storage.aws_s3_bucket.access_logs | Cross-region replication is out of scope for a single-region dev workload; versioning covers recovery (see the S3_REPLICATION_DISABLED rationale). | Ayush-cloud06 | 2027-03-31 |
| checkov | CKV_AWS_144 | module.storage.aws_s3_bucket.this | Cross-region replication is out of scope for a single-region dev workload; versioning covers recovery (see the S3_REPLICATION_DISABLED rationale). | Ayush-cloud06 | 2027-03-31 |
| checkov | CKV2_AWS_57 | module.database.aws_secretsmanager_secret.db | Rotation needs a rotation Lambda, which this plan-only dev workload does not deploy. Accepted for dev only; see the SECRETS_MANAGER_ROTATION_DISABLED rationale. | Ayush-cloud06 | 2027-01-08 |
| tfsec | AVD-AWS-0053 | module.compute | The portal ALB is internet-facing by design (modules/compute/alb.tf:33). It sits behind WAF (aws_wafv2_web_acl_association.alb; CKV2_AWS_28 passes) and a TLS 1.2+ listener policy (alb.tf:71). | Ayush-cloud06 | 2027-02-12 |
| tfsec | AVD-AWS-0057 | module.networking | The only wildcard is the log-stream suffix ":*" on one named log group (modules/networking/main.tf:169-172), which the VPC flow-log service needs. tfsec cannot resolve the ARN at scan time and reports a placeholder. | Ayush-cloud06 | 2027-01-22 |
| tfsec | AVD-AWS-0057 | module.networking | The only wildcard is the log-stream suffix ":*" on one named log group (modules/networking/main.tf:169-172), which the VPC flow-log service needs. tfsec cannot resolve the ARN at scan time and reports a placeholder. | Ayush-cloud06 | 2027-01-22 |
| tfsec | AVD-AWS-0089 | module.storage | access_logs is the target bucket for server access logs (modules/storage/main.tf:22). Logging it into itself creates a log loop; the real fix is a separate log-archive bucket, which is out of scope for this workload. | Ayush-cloud06 | 2027-03-12 |
| tfsec | AVD-AWS-0132 | module.storage | Same SSE-S3 requirement for aws_s3_bucket.access_logs. tfsec names only the module, so this entry would also hide a customer-key gap on aws_s3_bucket.this; Checkov CKV_AWS_145 still checks that bucket by resource address. | Ayush-cloud06 | 2027-03-19 |

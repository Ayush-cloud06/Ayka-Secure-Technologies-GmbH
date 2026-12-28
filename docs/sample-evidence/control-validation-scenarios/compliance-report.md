# Compliance Report 🔴
**Decision:** FAIL
**Schema Version:** 2.2
**Workload:** `Internal-IT/workloads/control-validation-scenarios`
**Scan mode:** plan

## Summary Totals
Raw findings count every report from every tool; distinct issues count one issue on one resource once.

| Severity | Distinct issues | Raw findings |
|----------|-----------------|--------------|
| HIGH | 7 | 20 |
| MEDIUM | 25 | 34 |
| LOW | 9 | 10 |

## Mapping Coverage
_Share of reported findings that map to a control. It is not detection coverage: a problem no scanner reports never enters the denominator._

- **Reported findings:** 64
- **Mapped to a control:** 48
- **Unmapped:** 16
- **Share mapped:** 75.0%

## Distinct Issues
| Issue | Resource | Severity | Tools | Reports |
|-------|----------|----------|-------|---------|
| EC2_MISSING_IMDSV2 | module.ec2_imdsv2[0].aws_instance.bad_instance | HIGH | checkov, opa, tfsec | 3 |
| EC2_MISSING_TAGS | module.ec2_imdsv2[0].aws_instance.bad_instance | LOW | opa | 1 |
| EC2_OPEN_SSH | module.ec2_openssh[0].aws_security_group.open_ssh | HIGH | checkov, opa, tfsec | 3 |
| EC2_PUBLIC_EGRESS | module.ec2_openssh[0].aws_security_group.open_ssh | HIGH | checkov, tfsec | 2 |
| EC2_ROOT_VOLUME_UNENCRYPTED | module.ec2_imdsv2[0] | HIGH | tfsec | 1 |
| EC2_SECURITY_GROUP_RULE_DESCRIPTION | module.ec2_openssh[0] | LOW | tfsec | 2 |
| NETWORK_ACL_UNRESTRICTED_INGRESS | module.vpc_permissive_network_acl[0].aws_network_acl.permissive | HIGH | opa | 1 |
| S3_ENCRYPTION_MISSING | module.s3_encryption[0].aws_s3_bucket.unencrypted_bucket | MEDIUM | opa, tfsec | 3 |
| S3_ENCRYPTION_MISSING | module.s3_public[0].aws_s3_bucket.public_bucket | MEDIUM | opa, tfsec | 3 |
| S3_KMS_ENCRYPTION_REQUIRED | module.s3_encryption[0].aws_s3_bucket.unencrypted_bucket | MEDIUM | checkov | 1 |
| S3_KMS_ENCRYPTION_REQUIRED | module.s3_public[0].aws_s3_bucket.public_bucket | MEDIUM | checkov | 1 |
| S3_LIFECYCLE_DISABLED | module.s3_encryption[0].aws_s3_bucket.unencrypted_bucket | LOW | checkov | 1 |
| S3_LIFECYCLE_DISABLED | module.s3_public[0].aws_s3_bucket.public_bucket | LOW | checkov | 1 |
| S3_LOGGING_DISABLED | module.s3_encryption[0].aws_s3_bucket.unencrypted_bucket | MEDIUM | checkov, tfsec | 2 |
| S3_LOGGING_DISABLED | module.s3_public[0].aws_s3_bucket.public_bucket | MEDIUM | checkov, tfsec | 2 |
| S3_NOTIFICATIONS_DISABLED | module.s3_encryption[0].aws_s3_bucket.unencrypted_bucket | LOW | checkov | 1 |
| S3_NOTIFICATIONS_DISABLED | module.s3_public[0].aws_s3_bucket.public_bucket | LOW | checkov | 1 |
| S3_PUBLIC_ACCESS | module.s3_encryption[0] | HIGH | tfsec | 4 |
| S3_PUBLIC_ACCESS | module.s3_public[0].aws_s3_bucket.public_bucket | HIGH | opa, tfsec | 6 |
| S3_REPLICATION_DISABLED | module.s3_encryption[0].aws_s3_bucket.unencrypted_bucket | LOW | checkov | 1 |
| S3_REPLICATION_DISABLED | module.s3_public[0].aws_s3_bucket.public_bucket | LOW | checkov | 1 |
| S3_VERSIONING_DISABLED | module.s3_encryption[0].aws_s3_bucket.unencrypted_bucket | MEDIUM | checkov, tfsec | 2 |
| S3_VERSIONING_DISABLED | module.s3_public[0].aws_s3_bucket.public_bucket | MEDIUM | checkov, tfsec | 2 |
| SECURITY_GROUP_UNUSED | module.ec2_openssh[0].aws_security_group.open_ssh | LOW | checkov | 1 |
| VPC_FLOW_LOGS_MISSING | module.vpc_permissive_network_acl[0].aws_vpc.scenario | MEDIUM | checkov, opa | 2 |
| checkov:CKV2_AWS_1 | module.vpc_permissive_network_acl[0].aws_network_acl.permissive | MEDIUM | checkov | 1 |
| checkov:CKV2_AWS_12 | module.vpc_permissive_network_acl[0].aws_vpc.scenario | MEDIUM | checkov | 1 |
| checkov:CKV2_AWS_41 | module.ec2_imdsv2[0].aws_instance.bad_instance | MEDIUM | checkov | 1 |
| checkov:CKV2_AWS_6 | module.s3_encryption[0].aws_s3_bucket.unencrypted_bucket | MEDIUM | checkov | 1 |
| checkov:CKV2_AWS_6 | module.s3_public[0].aws_s3_bucket.public_bucket | MEDIUM | checkov | 1 |
| checkov:CKV_AWS_126 | module.ec2_imdsv2[0].aws_instance.bad_instance | MEDIUM | checkov | 1 |
| checkov:CKV_AWS_135 | module.ec2_imdsv2[0].aws_instance.bad_instance | MEDIUM | checkov | 1 |
| checkov:CKV_AWS_20 | module.s3_public[0].aws_s3_bucket.public_bucket | MEDIUM | checkov | 1 |
| checkov:CKV_AWS_229 | module.vpc_permissive_network_acl[0].aws_network_acl.permissive | MEDIUM | checkov | 1 |
| checkov:CKV_AWS_230 | module.vpc_permissive_network_acl[0].aws_network_acl.permissive | MEDIUM | checkov | 1 |
| checkov:CKV_AWS_231 | module.vpc_permissive_network_acl[0].aws_network_acl.permissive | MEDIUM | checkov | 1 |
| checkov:CKV_AWS_232 | module.vpc_permissive_network_acl[0].aws_network_acl.permissive | MEDIUM | checkov | 1 |
| checkov:CKV_AWS_8 | module.ec2_imdsv2[0].aws_instance.bad_instance | MEDIUM | checkov | 1 |
| tfsec:AVD-AWS-0094 | module.s3_encryption[0] | MEDIUM | tfsec | 1 |
| tfsec:AVD-AWS-0094 | module.s3_public[0] | MEDIUM | tfsec | 1 |
| tfsec:AVD-AWS-0178 | module.vpc_permissive_network_acl[0] | MEDIUM | tfsec | 1 |

## Findings by Control
| Control ID | Title | Severity | ISO 27001 | SOC 2 | Findings | Resources |
|------------|-------|----------|-----------|-------|----------|-----------|
| EC2_MISSING_IMDSV2 | EC2 instances must enforce IMDSv2 | HIGH | A.8.9, A.8.20 | CC6.6, CC7.1 | 3 | module.ec2_imdsv2[0], module.ec2_imdsv2[0].aws_instance.bad_instance |
| EC2_OPEN_SSH | Security groups must not allow public SSH access | HIGH | A.8.20, A.8.21 | CC6.1, CC6.6 | 3 | module.ec2_openssh[0], module.ec2_openssh[0].aws_security_group.open_ssh |
| EC2_PUBLIC_EGRESS | Security groups should not allow unrestricted public egress | HIGH | A.8.20, A.8.21 | CC6.6 | 2 | module.ec2_openssh[0], module.ec2_openssh[0].aws_security_group.open_ssh |
| S3_NOTIFICATIONS_DISABLED | S3 buckets should have event notifications enabled | LOW | A.8.15, A.8.16 | CC7.2 | 2 | module.s3_encryption[0].aws_s3_bucket.unencrypted_bucket, module.s3_public[0].aws_s3_bucket.publi... |
| SECURITY_GROUP_UNUSED | Security groups should be attached to a resource | LOW | A.8.15, A.5.15 | CC6.6 | 1 | module.ec2_openssh[0].aws_security_group.open_ssh |
| VPC_FLOW_LOGS_MISSING | VPCs should have flow logs enabled | MEDIUM | A.8.15, A.8.16 | CC7.2 | 2 | module.vpc_permissive_network_acl[0].aws_vpc.scenario |
| S3_KMS_ENCRYPTION_REQUIRED | S3 buckets should use KMS-backed server-side encryption | MEDIUM | A.8.24 | CC6.1, C1.1 | 2 | module.s3_encryption[0].aws_s3_bucket.unencrypted_bucket, module.s3_public[0].aws_s3_bucket.publi... |
| S3_REPLICATION_DISABLED | S3 bucket replication should be enabled | LOW | A.8.13, A.5.30 | A1.2 | 2 | module.s3_encryption[0].aws_s3_bucket.unencrypted_bucket, module.s3_public[0].aws_s3_bucket.publi... |
| S3_LOGGING_DISABLED | S3 buckets should have access logging enabled | MEDIUM | A.8.15, A.8.16 | CC7.2 | 4 | module.s3_encryption[0], module.s3_encryption[0].aws_s3_bucket.unencrypted_bucket, module.s3_publ... |
| S3_VERSIONING_DISABLED | S3 bucket versioning should be enabled | MEDIUM | A.8.13, A.5.30 | A1.2 | 4 | module.s3_encryption[0], module.s3_encryption[0].aws_s3_bucket.unencrypted_bucket, module.s3_publ... |
| S3_LIFECYCLE_DISABLED | S3 buckets should have a lifecycle configuration | LOW | A.8.13 | C1.2 | 2 | module.s3_encryption[0].aws_s3_bucket.unencrypted_bucket, module.s3_public[0].aws_s3_bucket.publi... |
| EC2_MISSING_TAGS | EC2 instances should include mandatory governance tags | LOW | A.5.9 | CC6.1 | 1 | module.ec2_imdsv2[0].aws_instance.bad_instance |
| S3_ENCRYPTION_MISSING | S3 buckets should use server-side encryption | MEDIUM | A.8.24 | CC6.1, C1.1 | 6 | module.s3_encryption[0], module.s3_encryption[0].aws_s3_bucket.unencrypted_bucket, module.s3_publ... |
| S3_PUBLIC_ACCESS | S3 buckets must not be publicly accessible | HIGH | A.8.12, A.8.24 | CC6.1, CC6.6, C1.1 | 10 | module.s3_encryption[0], module.s3_public[0], module.s3_public[0].aws_s3_bucket.public_bucket |
| NETWORK_ACL_UNRESTRICTED_INGRESS | Network ACLs must not allow unrestricted ingress | HIGH | A.8.20, A.8.21 | CC6.6 | 1 | module.vpc_permissive_network_acl[0].aws_network_acl.permissive |
| EC2_SECURITY_GROUP_RULE_DESCRIPTION | Security group rules should include descriptions | LOW | A.5.37 | CC6.6, CC8.1 | 2 | module.ec2_openssh[0] |
| EC2_ROOT_VOLUME_UNENCRYPTED | EC2 root volumes should be encrypted | HIGH | A.8.24 | CC6.1 | 1 | module.ec2_imdsv2[0] |

## SOC 2 Criteria Touched
_Criteria of controls with a counted or excepted finding in this run. Supported by the plan check, not met by it._

| Criterion | Controls |
|-----------|----------|
| CC6.1 | EC2_MISSING_TAGS, EC2_OPEN_SSH, EC2_ROOT_VOLUME_UNENCRYPTED, S3_ENCRYPTION_MISSING, S3_KMS_ENCRYPTION_REQUIRED, S3_PUBLIC_ACCESS |
| CC6.6 | EC2_MISSING_IMDSV2, EC2_OPEN_SSH, EC2_PUBLIC_EGRESS, EC2_SECURITY_GROUP_RULE_DESCRIPTION, NETWORK_ACL_UNRESTRICTED_INGRESS, S3_PUBLIC_ACCESS, SECURITY_GROUP_UNUSED |
| CC7.1 | EC2_MISSING_IMDSV2 |
| CC7.2 | S3_LOGGING_DISABLED, S3_NOTIFICATIONS_DISABLED, VPC_FLOW_LOGS_MISSING |
| CC8.1 | EC2_SECURITY_GROUP_RULE_DESCRIPTION |
| A1.2 | S3_REPLICATION_DISABLED, S3_VERSIONING_DISABLED |
| C1.1 | S3_ENCRYPTION_MISSING, S3_KMS_ENCRYPTION_REQUIRED, S3_PUBLIC_ACCESS |
| C1.2 | S3_LIFECYCLE_DISABLED |

## Unmapped Findings
| Tool | Source | Severity | Message | Resource |
|------|--------|----------|---------|----------|
| checkov | CKV_AWS_8 | MEDIUM | Ensure all data stored in the Launch configuration or instance Elastic Blocks Store is securely encrypted | module.ec2_imdsv2[0].aws_instance.bad_instance |
| checkov | CKV_AWS_135 | MEDIUM | Ensure that EC2 is EBS optimized | module.ec2_imdsv2[0].aws_instance.bad_instance |
| checkov | CKV_AWS_126 | MEDIUM | Ensure that detailed monitoring is enabled for EC2 instances | module.ec2_imdsv2[0].aws_instance.bad_instance |
| checkov | CKV_AWS_232 | MEDIUM | Ensure no NACL allow ingress from 0.0.0.0:0 to port 22 | module.vpc_permissive_network_acl[0].aws_network_acl.permissive |
| checkov | CKV_AWS_231 | MEDIUM | Ensure no NACL allow ingress from 0.0.0.0:0 to port 3389 | module.vpc_permissive_network_acl[0].aws_network_acl.permissive |
| checkov | CKV_AWS_230 | MEDIUM | Ensure no NACL allow ingress from 0.0.0.0:0 to port 20 | module.vpc_permissive_network_acl[0].aws_network_acl.permissive |
| checkov | CKV_AWS_229 | MEDIUM | Ensure no NACL allow ingress from 0.0.0.0:0 to port 21 | module.vpc_permissive_network_acl[0].aws_network_acl.permissive |
| checkov | CKV2_AWS_12 | MEDIUM | Ensure the default security group of every VPC restricts all traffic | module.vpc_permissive_network_acl[0].aws_vpc.scenario |
| checkov | CKV2_AWS_6 | MEDIUM | Ensure that S3 bucket has a Public Access block | module.s3_encryption[0].aws_s3_bucket.unencrypted_bucket |
| checkov | CKV2_AWS_6 | MEDIUM | Ensure that S3 bucket has a Public Access block | module.s3_public[0].aws_s3_bucket.public_bucket |
| checkov | CKV_AWS_20 | MEDIUM | S3 Bucket has an ACL defined which allows public READ access. | module.s3_public[0].aws_s3_bucket.public_bucket |
| checkov | CKV2_AWS_1 | MEDIUM | Ensure that all NACL are attached to subnets | module.vpc_permissive_network_acl[0].aws_network_acl.permissive |
| checkov | CKV2_AWS_41 | MEDIUM | Ensure an IAM role is attached to EC2 instance | module.ec2_imdsv2[0].aws_instance.bad_instance |
| tfsec | AVD-AWS-0178 | MEDIUM | VPC Flow Logs is not enabled for VPC  | module.vpc_permissive_network_acl[0] |
| tfsec | AVD-AWS-0094 | MEDIUM | Bucket does not have a corresponding public access block. | module.s3_public[0] |
| tfsec | AVD-AWS-0094 | MEDIUM | Bucket does not have a corresponding public access block. | module.s3_encryption[0] |

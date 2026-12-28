# Record of Processing Activities (RoPA)

- **Organization:** Ayka Secure Technologies GmbH (simulated case study), Stuttgart, Germany
- **Framework:** GDPR Art. 30(1) (controller) and Art. 30(2) (processor)
- **Owner:** GDPR Lead role (EMP-004, fictional), reporting to the CISO role
- **Version:** 1.1
- **Last updated:** 2026-11-12
- **Status:** Draft. Not approved: no approval record exists.

## 1. Reality column

Each activity says whether it is real today:

- **Real**: personal data is actually processed now, by this repository or its hosting.
- **Simulated**: the activity belongs to the fictional company; the data is invented.
- **Planned**: the system that would process the data is design-only; nothing is processed.

Real processing is small but not zero: see PA-01 and PA-02.

## 2. Controller activities (Art. 30(1))

### PA-01 Employee identity and access management

| Field | Entry |
|---|---|
| Reality | **Simulated, with one real record.** 24 entries in [`personnel.json`](../../Internal-IT/platform/domains/identity/entra-id/modules/core/personnel.json); EMP-001 is the real repository owner. The file is public on GitHub, so it is really disclosed |
| Purpose | Create staff accounts, department and tier groups, and AWS access from one personnel source |
| Data subjects | Employees |
| Data categories | First and last name, display name, role, secondary role, department, employment type, line manager, security role, privilege tier, privileged flag, start date |
| Special categories (Art. 9) | None |
| Legal basis | Art. 6(1)(b) employment contract, with § 26 BDSG for employee data (to verify against the current BDSG after the 2023 CJEU ruling C‑34/21) |
| Recipients | Microsoft (Entra ID), AWS (IAM Identity Center): both planned; GitHub (repository hosting): real |
| Third-country transfer | GitHub: yes, United States (real). Microsoft and AWS: none intended once in `eu-central-1` |
| Retention | Proposed only. [POL-RET-01](../policies/records-and-data-retention-policy.md) requires a purpose and an expiry before personnel records are collected, and no employment period is approved. Nothing has been deleted under that schedule |
| TOMs | [Identity and access TOMs](technical-and-organisational-measures/identity-and-access-toms.md) |

### PA-02 Source control and CI

| Field | Entry |
|---|---|
| Reality | **Real** |
| Purpose | Version control, code review and the compliance gate |
| Data subjects | Repository contributors |
| Data categories | Git author name and e-mail address, GitHub username, pull-request comments, CI workflow logs |
| Legal basis | Art. 6(1)(f) legitimate interest in traceable changes ([assessment](legitimate-interests-assessment.md)) |
| Recipients | GitHub (processor for private data; commit metadata in a public repository is public) |
| Third-country transfer | United States (GitHub) |
| Retention | Git history: kept indefinitely by design. CI artifacts: `retention-days: 90` is set in [`.github/`](../../.github/) since 2026-11-12 (before that the repository default applied, measured on 2026-10-14 as 90 days; [ISMS objectives](../ISMS/00-context-and-governance/isms-objectives.md) OBJ-08). [POL-RET-01](../policies/records-and-data-retention-policy.md) proposes at least 18 months outside the pipeline. That copy does not exist |
| TOMs | Repository access through GitHub accounts; [segregation of duties](technical-and-organisational-measures/segregation-of-duties.md) |

### PA-03 Security logging

| Field | Entry |
|---|---|
| Reality | **Planned** |
| Purpose | Detect and investigate security events |
| Data subjects | Staff and customer users whose actions or requests are logged |
| Data categories | IP address, user/role identifier, request metadata, timestamps |
| Legal basis | Art. 6(1)(f) legitimate interest in security ([assessment](legitimate-interests-assessment.md)); Art. 32 supports necessity. DPIA: [dpia-ayka-portal.md](dpia-ayka-portal.md) |
| Recipients | AWS (CloudTrail, S3, CloudWatch) |
| Third-country transfer | None intended (`eu-central-1`); remote support access from outside the EEA would be a transfer ([DF-05](data-flow-and-transfer-assessment.md)). Region of the Terraform source: see the [GDPR index](README.md#region) |
| Retention | Not approved. [POL-RET-01](../policies/records-and-data-retention-policy.md) proposes 365 days for selected workload logs and a longer CloudTrail target. Those logs are not delivered |
| Source | CloudTrail in the landing zone ([`landing-zone/modules/core/logging/`](../../Internal-IT/platform/foundation/landing-zone/modules/core/logging/)); ALB and S3 access logs in [`ayka-portal`](../../Internal-IT/workloads/ayka-portal/). Delivery never tested (RISK-006) |

### PA-04 Personnel administration and training records

| Field | Entry |
|---|---|
| Reality | **Simulated**: [`personnel-register.md`](../../organization/personnel-register.md) and [`training-and-awareness.md`](../../organization/training-and-awareness.md) describe fictional staff; no training record exists |
| Purpose | Role assignment, onboarding, awareness training |
| Data subjects | Employees |
| Data categories | Name, role, manager, start date, training completion |
| Legal basis | Art. 6(1)(b); § 26 BDSG (to verify) |
| Recipients | None outside Ayka |
| Retention | Not approved. [POL-RET-01](../policies/records-and-data-retention-policy.md) refuses a blanket employment period until purpose and expiry are set. No real training record exists |

### PA-05 Website and contact enquiries

| Field | Entry |
|---|---|
| Reality | **Planned**: no website is published from this repository |
| Purpose | Present the company, answer enquiries, secure the site |
| Data subjects | Website visitors, people who write to Ayka |
| Data categories | IP address and request data in server logs; name, e-mail address and message of an enquiry; cookie or consent choice if a banner is built |
| Legal basis | Art. 6(1)(f); Art. 6(1)(a) and § 25 TDDDG for non-essential cookies or a newsletter (**to verify**) |
| Recipients | Hosting provider (not selected), mail provider (not selected) |
| Third-country transfer | None intended; depends on the providers chosen |
| Retention | Not approved. [Website notice](privacy-notice-website.md) states a working figure for logs |
| TOMs | None specific |

### PA-06 Customer contacts and billing

| Field | Entry |
|---|---|
| Reality | **Planned**: no customer exists |
| Purpose | Contract administration, onboarding, support contact, invoices |
| Data subjects | Contact persons at customers and prospects |
| Data categories | Name, business e-mail, telephone, role, contract and invoice data |
| Legal basis | Art. 6(1)(b); Art. 6(1)(c) for commercial-law bookkeeping |
| Recipients | Accounting and CRM providers (not selected) |
| Third-country transfer | None intended |
| Retention | Not approved; HGB § 257 and AO § 147 periods are the starting point in [POL-RET-01](../policies/records-and-data-retention-policy.md) |
| TOMs | None specific |

## 3. Processor activities (Art. 30(2))

### PP-01 Customer compliance data in the SaaS platform

| Field | Entry |
|---|---|
| Reality | **Planned**: [`ayka-portal`](../../Internal-IT/workloads/ayka-portal/) is plan-only with mock credentials; no customer exists |
| Controllers | Ayka's customers (EU SMEs and automotive suppliers, per [`business-model.md`](../../organization/business-model.md)) |
| Processing | Store and display customer users' accounts and the compliance evidence they upload |
| Data categories | Customer user name, e-mail, role; any personal data inside uploaded evidence |
| Sub-processors | AWS; see [processor register](processor-register.md) |
| Third-country transfer | None intended. The Terraform names `eu-central-1` ([`dev.tfvars`](../../Internal-IT/workloads/ayka-portal/envs/dev.tfvars); see the [GDPR index](README.md#region)). Only the console-made Identity Center instance is in `ap-south-1`; if it held personal data that would be a transfer to India, so it must be re-created in `eu-central-1` first |
| TOMs | Storage, network and encryption controls that the gate checks on the Terraform plan (Implemented at plan time; nothing deployed), in [`control-mapping.yaml`](../../Internal-IT/engineering/policy-as-code/metadata/control-mapping.yaml) |

## 4. Gaps

1. The real public disclosure in PA-01 should be minimized: replace `personnel.json` entries with clearly fictional data, or accept it as the owner's own choice, and record the decision.
2. [POL-RET-01](../policies/records-and-data-retention-policy.md) now proposes periods. They are not approved. The only configured retention this record relies on is GitHub's 90-day artifact setting. No activity has an implemented deletion job.
3. Legal bases are reviewed in the [legal-basis register](dpo-and-legal-basis.md) by the repository owner with AI assistance. No counsel has reviewed them.
4. PA-03 and PP-01 make no EU-location claim while nothing is applied; see the [GDPR index](README.md#region).
5. PA-05 and PA-06 were missing in version 1.0 and were found by the walk-through in [SIM-GDPR-002](../records/simulated/privacy/SIM-GDPR-002-ropa-annual-review.md). Recruitment applicants (HR support role in the personnel register) are still not covered.

## 5. Review

Review when a new data flow, system, processor or Region enters scope, and at least annually.

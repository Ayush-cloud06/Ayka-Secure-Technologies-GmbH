# Ayka: a compliance-as-code gate for Terraform plans

[![PR Compliance Pipeline](https://github.com/Ayush-cloud06/Ayka-Secure-Technologies-GmbH/actions/workflows/test.yml/badge.svg?branch=main)](https://github.com/Ayush-cloud06/Ayka-Secure-Technologies-GmbH/actions/workflows/test.yml)

Every pull request's Terraform plan is scanned by **Checkov, tfsec and custom OPA rules**. Findings are mapped to **38 internal controls**, which reference 16 ISO/IEC 27001:2022 Annex A controls and SOC 2 criteria. A **fail-closed evaluator** decides **pass / approval required / fail**, and the run leaves a **checksummed evidence bundle** that the apply job verifies. `main` only accepts changes through that gate.

## 1. What it shows

The gate runs on every pull request and every push to `main`. The figures below are from [run 52216989944](https://github.com/Ayush-cloud06/Ayka-Secure-Technologies-GmbH/actions/runs/52216989944) on `main` (release `v1.0.0`, commit `aac30ef`, 2026-12-28), where every gate job passed. The reports and manifests of that run are kept in [`docs/sample-evidence/`](docs/sample-evidence/README.md), because GitHub deletes artifacts after 90 days.

| Workload | What it is | Decision | Detail |
|---|---|---|---|
| [`ayka-portal`](Internal-IT/workloads/ayka-portal/) | Reference workload, 97 planned resources: VPC, ALB + WAF, ECS Fargate, Multi-AZ RDS, S3, KMS, AWS Backup with Vault Lock | **pass** | 6 LOW; 15 findings set aside by 14 entries in [`exceptions.yaml`](Internal-IT/engineering/policy-as-code/metadata/exceptions.yaml), each with a reason, owner and expiry |
| [`control-validation-scenarios`](Internal-IT/workloads/control-validation-scenarios/) | Deliberately insecure: public S3, open SSH, IMDSv1, no encryption, open NACL, VPC without flow logs | **fail** (required) | 20 HIGH / 34 MEDIUM / 10 LOW raw, 7 / 25 / 9 as distinct issues; every control in [`expected-controls.txt`](Internal-IT/workloads/control-validation-scenarios/expected-controls.txt) must be reported by its named tools, or the build fails |

The second row is the point: a gate that has never been shown to fail proves nothing. Any MEDIUM finding stops the run at a GitHub environment that needs a human reviewer; the evaluator tests cover that path. It stops the run, not yet the merge: see Known limitations.

Older push runs on `main` look worse than they were. In 14 of 20 October runs all five gate jobs passed and the run still ended red, because the simulated apply waited 30 days for an approval that never came. Nothing was applied, and the apply now runs only when started by hand ([REAL-SDLC-002](Governance/records/real/sdlc/REAL-SDLC-002-first-github-runs-and-apply-timeout.md), [REAL-SOC2-001](Governance/records/real/soc2/REAL-SOC2-001-change-review-2026-10.md) addendum A1).

Each run's `compliance-evidence` artifact holds the plan, raw scanner output, `compliance-summary.json`, a Markdown report, `manifest.json` (commit, run, tool versions, SHA-256 of the mapping, exceptions, evaluator and every Rego file) and `artifacts.sha256` over all of it. One control is traced end to end, from risk to evidence, in [control-chain-s3-encryption.md](Governance/ISMS/04-controls-and-soa/control-chain-s3-encryption.md).

## 2. Scope: a plan-analysis gate

This project judges **Terraform plans**. It does not deploy them.

- Plans run offline with mock credentials. The apply job verifies the evidence and then prints `SIMULATED APPLY`; nothing is created.
- `ayka-portal` is realistic enough to give the scanners real work, but its runtime parts are placeholders: the `nginx:stable` container image, a placeholder AMI, AWS's documentation account ID (`123456789012`, a validated variable) and a self-signed certificate.
- So a pass means "this plan meets the mapped controls", not "this system runs securely". Operating evidence would need a deployment, which is out of scope.
- Ayka Secure Technologies GmbH and its ISMS are a simulated case study, not a certified or operating ISMS.

## 3. How it works

```mermaid
flowchart LR
    PR["pull request<br/>or push to main"] --> UT["unit tests<br/>pytest and opa test"]
    UT --> V["validate<br/>fmt, init, validate, tflint"]
    UT --> RG["regression job<br/>insecure scenarios must fail<br/>with the expected controls"]
    V --> P["terraform plan<br/>mock credentials, no cloud login"]
    P --> J[("tfplan.json")]
    J --> CK["Checkov<br/>reads the plan"]
    J --> OP["OPA via conftest<br/>reads the plan"]
    SRC[("Terraform source")] --> TS["tfsec<br/>reads the source"]
    CK --> E["evaluator<br/>checks every input,<br/>maps findings to 38 controls"]
    OP --> E
    TS --> E
    X[("exceptions.yaml<br/>reason, owner, expiry")] --> E
    E --> D{"decision"}
    D -->|"any HIGH"| F["fail<br/>red build"]
    D -->|"any MEDIUM"| A["approval_required<br/>a human approves"]
    D -->|"only LOW"| OK["pass"]
    A --> AP["apply job<br/>SIMULATED, labelled"]
    OK --> AP
    E --> EV["evidence bundle<br/>summary, report,<br/>manifest, sha256"]
```

**How a finding becomes a decision.** A scanner reports a rule ID (for example tfsec `AVD-AWS-0107`, Checkov `CKV_AWS_24`, or OPA `[EC2_OPEN_SSH]`). The evaluator looks it up in [`control-mapping.yaml`](Internal-IT/engineering/policy-as-code/metadata/control-mapping.yaml), and the *control's* severity counts, not the scanner's. A finding nobody has mapped counts as at least MEDIUM, so a human sees it. Any HIGH fails the build, any MEDIUM needs approval. A finding can only be set aside through [`exceptions.yaml`](Internal-IT/engineering/policy-as-code/metadata/exceptions.yaml), with a reason, an owner and an expiry date, and it still appears in the report.

## 4. Capability status

- **Implemented** = runs in CI, and a run or a test shows it doing the real thing.
- **Simulated** = runs, but its effect is faked on purpose, and it says so.
- **Planned** = designed or written down only, including Terraform that is scanned but has never run through CI on GitHub or been deployed. The qualifier after the label says which.

The ISMS and SOC 2 documents use a finer control vocabulary (Designed, Gated design, Simulated operation, Partial, Implemented); see [ADR-0001](Governance/ADR/0001-evidence-labels.md) and [ADR-0006](Governance/ADR/0006-simulated-operating-records.md).

| Capability | Status | Evidence |
|---|---|---|
| Checkov scan of the Terraform plan | ✅ Implemented | `run-checkov.sh`, evidence run |
| OPA/conftest custom rules on the plan, all modules, resources linked through plan references | ✅ Implemented (blind spot: policy JSON unknown at plan time, see Limitations) | `OPA/terraform/*.rego`, `OPA/tests/` |
| tfsec scan of the Terraform source | ✅ Implemented (until 2026-09 a wrapper bug dropped every tfsec finding; fixed and now tested) | `run-tfsec.sh`, `tests/compliance/test_run_tfsec.py` |
| Finding → control mapping (38 controls, ISO/IEC 27001:2022 Annex A references) | ✅ Implemented | `control-mapping.yaml`, `tests/compliance/test_control_mapping.py` |
| Three-way decision, fail-closed on missing, malformed, errored or empty scanner output and on invalid severities | ✅ Implemented | `evaluate-results.py`, `tests/compliance/test_evaluate_results.py` |
| Reviewed exceptions with reason, owner and expiry | ✅ Implemented | `exceptions.yaml`, "Excepted Findings" in `compliance-report.md` |
| Negative test that must fail with named controls and tools | ✅ Implemented | `check-regression.sh`, `expected-controls.txt` |
| Unit tests and policy tests in CI | ✅ Implemented | `unit-tests` job (pytest and Rego tests) |
| Pinned tools and actions (checksums, commit SHAs) | ✅ Implemented | `.github/actions/*/action.yml` |
| Evidence bundle: plan, raw scanner JSON, summary, Markdown report, logs, and a run manifest (commit, run, tool versions, SHA-256 of mapping, exceptions, evaluator and every Rego file) | ✅ Implemented | `.github/actions/evidence/action.yml`, `write-manifest.py` |
| SHA-256 integrity check between scan and apply over every bundled file, required files enforced, evidence must match the applied commit | ✅ Implemented (integrity, **not** tamper-proof: the hash travels with the files) | `run-apply.sh`, `tests/compliance/test_evidence.py` |
| No cloud credentials in plan-only CI | ✅ Implemented | no OIDC or `id-token` anywhere in `.github/` |
| Human approval before apply | ✅ Configured: `manual-apply-approval` and `medium-risk-approval` environments require the owner's review (solo repo, so self-review is allowed). The simulated apply runs only on a manual `workflow_dispatch` on `main`; push runs stop after the gate | GitHub environment settings, `test.yml` |
| Branch protection with required checks | ✅ Configured: ruleset `protect-main` requires a PR and the five pipeline checks, and blocks force-push and deletion (0 approvals: a solo owner can't approve their own PR) | GitHub ruleset |
| Terraform apply | 🎭 Simulated: the verified plan is not applied; the job prints `SIMULATED APPLY`. Manual dispatch from `main` only | `run-apply.sh` |
| Cost estimation | 🎭 Simulated: infracost isn't installed; the step says so and gates nothing | `run-cost-check.sh` |
| Workload infrastructure | 🎭 Simulated: mock credentials, plan-only, never deployed (by design, see "Scope") | `ayka-portal/provider.tf` |
| The company, ISMS, personnel, risk register | 🎭 Simulated case study; placeholders replaced by one [ISMS index](Governance/ISMS/README.md) | `Governance/`, `organization/` |
| Operating records (approvals, access review, incident, restore tabletop, audit, management review) | 🎭 Simulated: bannered tabletop walk-throughs with fictional staff; none of it happened. Real records are kept apart | [`records/simulated/`](Governance/records/simulated/INDEX.md), [`records/real/`](Governance/records/real/README.md) |
| Platform roots: AWS Organizations and SCPs, landing zone, evidence archive, IAM core (plan mode); remote state, Identity Center (source mode, no OPA) | 📐 Planned: gated design. CI jobs `Platform Gate` pass locally and on GitHub (first run 2026-11-12); not required checks, never deployed | [REAL-INFRA-001](Governance/records/real/infra/REAL-INFRA-001-gate-run-all-roots.md), [REAL-SDLC-002](Governance/records/real/sdlc/REAL-SDLC-002-first-github-runs-and-apply-timeout.md), `test.yml` |
| Entra ID | 📐 Planned: validate-only in CI (`Platform Validate`); no scanner has rules for the `azuread` provider | `Internal-IT/platform/domains/identity/entra-id/` |
| Region `eu-central-1` in all Terraform and the region SCP | 📐 Planned: source migrated and verified by grep and plan; nothing is deployed and no residency decision is recorded | [REAL-INFRA-003](Governance/records/real/infra/REAL-INFRA-003-region-migration-verification.md) |
| Detection (GuardDuty, Security Hub, Config, EventBridge to `security-alerts`), AWS Backup with Vault Lock, evidence archive with Object Lock | 📐 Planned: gated design (scanned, never deployed); the archive has no upload step | landing zone `modules/detection/`, `ayka-portal/modules/backup/`, `platform/foundation/evidence-archive/` |
| Security checks: gitleaks, actionlint, shellcheck, Bandit, pip-audit, CycloneDX SBOM, weekly and on every change | ✅ Implemented (not a required check, so a red run does not block a merge): on GitHub since 2026-11-12, where Bandit rejected one real change before the fix passed. zizmor was added after that run and has run locally only | `security-checks.yml`, [REAL-SDLC-002](Governance/records/real/sdlc/REAL-SDLC-002-first-github-runs-and-apply-timeout.md) |
| DSR tool (find, export, erase) and masking library | 📐 Planned: fixture-tested only (SQLite, synthetic data); no deployed data store | `Internal-IT/engineering/privacy/`, [REAL-PRIV-001](Governance/records/real/privacy/REAL-PRIV-001-dsr-tool-test-run.md) |
| Restore test | 📐 Planned: `restore-test.sh local` verified a dump and restore on a local PostgreSQL container; the AWS mode has never run | [REAL-INFRA-002](Governance/records/real/infra/REAL-INFRA-002-restore-test-local-postgres.md) |
| SOC 2 criteria per finding (control mapping and report) | ✅ Implemented: in `control-mapping.yaml` and in the report of CI run 43207830165 | `control-mapping.yaml`, `generate-report.py`, [REAL-SDLC-002](Governance/records/real/sdlc/REAL-SDLC-002-first-github-runs-and-apply-timeout.md) |
| Drift detection | 📐 Planned: a manual workflow exists and refuses to run without a remote backend | `drift-detection.yml` |
| Governance ↔ evidence links (SoA) | 📐 Draft documentation: 93 Annex A rows, 0 Implemented, 7 Partial, 62 Simulated operation, 11 Gated design, 13 Designed | [SoA](Governance/ISMS/04-controls-and-soa/statement-of-applicability.md), [evidence index](Governance/ISMS/07-technical-evidence/control-evidence-index.md) |
| Remote state and real sandbox apply | 📐 Planned | — |

**Not claimed:** Terragrunt, SIEM integration, a SOC 2 report or attestation, NIST CSF / CIS mappings, zero-trust, continuous monitoring, automated remediation, delegated administration, incident-response workflows, audit-readiness, certification.

---

## 5. Run it locally

Every tool is pinned in [`toolchain.versions`](Internal-IT/engineering/ci-cd/toolchain.versions), with the same versions and checksums as CI (a test keeps them in sync). One command installs them into `.tools/` (Linux x86-64; needs `curl`, `unzip`, `python3`, `jq`):

```bash
git clone https://github.com/Ayush-cloud06/Ayka-Secure-Technologies-GmbH.git && cd Ayka-Secure-Technologies-GmbH
bash Internal-IT/engineering/ci-cd/scripts/bootstrap-tools.sh
export PATH="$PWD/.tools/bin:$PATH"
.tools/venv/bin/python -m pytest -q tests/ && opa test Internal-IT/engineering/policy-as-code/OPA
bash Internal-IT/engineering/ci-cd/scripts/run-local-chain.sh Internal-IT/workloads/ayka-portal
bash Internal-IT/engineering/ci-cd/scripts/run-local-chain.sh Internal-IT/workloads/control-validation-scenarios
```

The local runner checks the tool versions first and stops if they differ from CI (`ALLOW_TOOL_DRIFT=1` turns that into a warning).

Expected: `ayka-portal` → `pass` (LOW 6, 15 excepted); scenarios → `fail` (HIGH 20, MEDIUM 34, LOW 10). Results land in `output/` (summary, raw scanner JSON, `compliance-report.md`) and `evidence/` (raw copy plus `artifacts.sha256`), as in CI. The exit code follows the decision: `0` pass, `1` fail, `2` approval required, `3` tool or input error. Each run first deletes the previous `output/` and `evidence/`.

---

## 6. Known limitations

- Nothing is deployed; the apply is simulated. Drift detection needs remote state, which doesn't exist yet.
- The platform and security-check jobs are not required checks in `protect-main`, so a red one does not block a merge. Neither is the approval job, so a MEDIUM decision holds the simulated apply but not the merge (read from the configuration, not tested: [REAL-SDLC-002](Governance/records/real/sdlc/REAL-SDLC-002-first-github-runs-and-apply-timeout.md) section 5). The `Gate Summary` and `Security Summary` jobs exist so the ruleset can require two names; adding them is an owner action ([REAL-ISMS-001](Governance/records/real/isms/REAL-ISMS-001-owner-actions-open.md)).
- OPA cannot judge an IAM policy whose JSON is unknown at plan time (it references a resource created in the same apply). Checkov is mapped to the same control.
- The decision counts raw findings, so one problem reported by three tools counts three times there; the summary and report also give `distinct_findings` (one issue on one resource). tfsec only names a module, so its findings are matched to resources inside that module.
- The checksum proves integrity between jobs, not authenticity.
- Rego uses pre-1.0 syntax pinned to conftest v0.45.0 (OPA 0.56.0). Upgrade path: rewrite rules as `deny contains msg if`, which OPA 0.56 already accepts with `future.keywords`, then raise the conftest and OPA pins together in `toolchain.versions` and `.github/`. tfsec is being folded into Trivy upstream.
- Exceptions for tfsec name a whole module (tfsec reports no resource), so one entry can cover more than one resource.

## 7. Repository map

| Path | What it is |
|---|---|
| [`.github/`](.github/) | The pipeline: workflows and composite actions (the only CI source) |
| [`Internal-IT/engineering/ci-cd/scripts/`](Internal-IT/engineering/ci-cd/scripts/) | Scanner wrappers, evaluator, report generator, regression check, local chain |
| [`Internal-IT/engineering/policy-as-code/`](Internal-IT/engineering/policy-as-code/) | Rego rules and tests, `control-mapping.yaml`, `exceptions.yaml` |
| [`Internal-IT/workloads/`](Internal-IT/workloads/) | `ayka-portal` (should pass) and the insecure scenarios (must fail) |
| [`tests/`](tests/) | Evaluator, wrapper, mapping, governance-document and workflow-hardening tests |
| [`Internal-IT/platform/`](Internal-IT/platform/) | Organization, landing zone (incl. detection), evidence archive, remote state, identity: scanned by the platform CI jobs (not required checks), never deployed |
| [`Governance/`](Governance/README.md), [`organization/`](organization/) | The simulated ISMS case study ([start here](Governance/README.md): three documents to read first); [`Governance/ISMS/README.md`](Governance/ISMS/README.md) lists every document as Draft, Covered elsewhere, Simulated operation or Planned |
| [`Governance/records/`](Governance/records/) | `real/`: things actually done (tool runs, tests, readings, open owner actions). `simulated/`: tabletop walk-throughs, bannered ([ADR-0006](Governance/ADR/0006-simulated-operating-records.md)) |
| [`docs/sample-evidence/`](docs/sample-evidence/README.md) | Reports and manifests of one CI run: the portal passing and the insecure scenarios failing |
| [`docs/restoration-history.md`](docs/restoration-history.md) | How the repository was restored in 2026: phases, Definition of Done, audit remediation |

How the repository was restored in 2026, including the Definition of Done, is in [docs/restoration-history.md](docs/restoration-history.md).

## About

Built by [Ayush Kumar Yadav](https://github.com/Ayush-cloud06) ([ayushcloud.dev](https://www.ayushcloud.dev/)). I design the controls, write the requirements and tests, and review every change; AI coding agents help with the implementation. More in [How I build](https://github.com/Ayush-cloud06#how-i-build).

Related: [Cloud Platform Control Plane](https://github.com/Ayush-cloud06/cloud-platform-control-plane) · [Cloud Policy Engine](https://github.com/Ayush-cloud06/Cloud-Policy-Engine) (before deploy) · [Cloud Security & Compliance Automation](https://github.com/Ayush-cloud06/cloud-security-compliance-automation) (at runtime) · [AWS Automated Remediation Guardrails](https://github.com/Ayush-cloud06/aws-automated-remediation-guardrails) (after a finding)

## License

[Apache 2.0](LICENSE)

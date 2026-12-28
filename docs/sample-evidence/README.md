# Sample evidence

Copied unchanged from the artifacts of [run 52216989944](https://github.com/Ayush-cloud06/Ayka-Secure-Technologies-GmbH/actions/runs/52216989944) on `main` (commit `aac30ef`, release `v1.0.0`, 2026-12-28). GitHub deletes the originals after 90 days.

| Workload | Decision | Files |
|---|---|---|
| `ayka-portal`, 97 planned resources | **pass**: 6 LOW, 15 excepted | [report](ayka-portal/compliance-report.md) · [summary](ayka-portal/compliance-summary.json) · [manifest](ayka-portal/manifest.json) · [checksums](ayka-portal/artifacts.sha256) |
| `control-validation-scenarios`, insecure on purpose | **fail** (required): 20 HIGH, 34 MEDIUM, 10 LOW | [report](control-validation-scenarios/compliance-report.md) · [summary](control-validation-scenarios/compliance-summary.json) · [manifest](control-validation-scenarios/manifest.json) · [checksums](control-validation-scenarios/artifacts.sha256) |

**Limits.** The bundle in CI also holds the plan and the raw scanner output. They are not copied here, so `artifacts.sha256` lists files you will not find in this folder. The hashes show that the files belong together, not who made them. Links inside a report may only work in its original location.

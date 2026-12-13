# GateShield

Automated Container Security Gate using
Jenkins, Docker, Bash and Trivy.

## Objective

Prevent vulnerable container images from
passing the CI/CD security approval stage.

## Security Policy

- HIGH vulnerabilities: Block
- CRITICAL vulnerabilities: Block
- Scanner execution errors: Block
- Successful security verification: Allow

## Verified Local Results

Baseline findings:
- HIGH: 308
- CRITICAL: 33
- Total: 341

Local security gate exit code: 42
Vulnerable image blocking test: PASS

## Project Status

Under development.
Jenkins integration verification is pending.

The outdated baseline image is intentionally
used for local security testing only.
Do not deploy it to production.

## Author

Syed Muhammad Hasnain Abbas Naqvi
DevOps Engineering Portfolio

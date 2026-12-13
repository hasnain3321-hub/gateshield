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

## Security Dashboard

GateShield includes an Nginx-hosted dashboard
displaying verified historical security results.

Features:
- Vulnerability remediation comparison
- HIGH and CRITICAL findings
- Jenkins pipeline verification
- Container size optimization
- Security gate policy

Dashboard version: v0.4
Security scan: PASS
Website smoke test: PASS

The dashboard displays historical results,
not live security monitoring.

### Run Dashboard

    docker build -t gateshield:0.4 .
    bash scripts/security-gate.sh gateshield:0.4
    docker run -d -p 127.0.0.1:8097:80 gateshield:0.4

Open: http://localhost:8097

## Security Dashboard

GateShield includes an Nginx-hosted dashboard
displaying verified historical security results.

Features:
- Vulnerability remediation comparison
- HIGH and CRITICAL findings
- Jenkins pipeline verification
- Container size optimization
- Security gate policy

Dashboard version: v0.4
Security scan: PASS
Website smoke test: PASS

The dashboard displays historical results,
not live security monitoring.

### Run Dashboard

    docker build -t gateshield:0.4 .
    bash scripts/security-gate.sh gateshield:0.4
    docker run -d -p 127.0.0.1:8097:80 gateshield:0.4

Open: http://localhost:8097

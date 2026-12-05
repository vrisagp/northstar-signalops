
# Northstar SignalOps

## Azure Monitoring, Docker, Kubernetes & CI/CD

A hands-on cloud operations portfolio project built for the fictional company Northstar Cloud Services.

### Project Objectives

- Containerize and operate a web application using Docker
- Automate image builds and testing using GitHub Actions
- Publish multi-architecture images to GitHub Container Registry
- Deploy and manage applications using Kubernetes
- Investigate application failures and document incidents
- Configure Azure Monitor, Log Analytics, KQL and alerts
- Automate basic Azure operational checks

## Architecture

```mermaid
flowchart TD
    A[Application Source Code] --> B[GitHub Actions CI/CD]
    B --> C[GitHub Container Registry]
    C --> D[Local Kubernetes Cluster]
    D --> E[Northstar Web Pods]

    F[Azure Subscription Activity Logs] --> G[Log Analytics Workspace]
    G --> H[KQL Investigations]

    F --> I[NSG Deletion Alert]
    I --> J[Azure Monitor Action Group]
```

## Technologies

Azure Monitor, Log Analytics, KQL, Azure CLI, Bash, Docker, Kubernetes, GitHub Actions, GitHub Container Registry and Git.

## Implemented Features

### Docker and CI/CD
- Built a custom Nginx-based Docker image
- Implemented automated Docker builds and HTTP application tests
- Published AMD64 and ARM64 container images
- Practised application version updates and rollback

### Kubernetes
- Created a local Kubernetes cluster using Docker Desktop
- Deployed two application replicas
- Configured a ClusterIP Service
- Tested Pod self-healing, scaling and rolling updates
- Implemented liveness and readiness probes
- Managed Deployment and Service configuration using YAML

### Azure Monitoring
- Created a Log Analytics workspace in Canada Central
- Exported Azure administrative activity logs
- Queried real subscription events using KQL
- Configured an NSG deletion Activity Log alert
- Created an Azure Monitor Action Group with a verified email recipient

### Incident Response and Automation
- Simulated and investigated an Nginx startup failure
- Documented the incident in INC-001
- Created a read-only Azure CLI operational health-check script

## Repository Structure

- `app/` — Dockerfile and application source
- `.github/workflows/` — CI/CD automation
- `k8s/` — Kubernetes manifests
- `incidents/` — Incident reports
- `monitoring/` — Azure KQL queries
- `scripts/` — Operational scripts

## Scope and Limitations

This project uses local Docker and Kubernetes rather than AKS.

Azure Monitor Agent and VM guest-log collection, production dashboards, and automated remediation are outside the completed fast-track scope.

The Action Group email recipient was verified, but the notification test returned an inconclusive result. End-to-end notification delivery has not been verified.

## Related Project

Secure Enterprise Azure Infrastructure:
https://github.com/vrisagp/northstar-azure-infrastructure


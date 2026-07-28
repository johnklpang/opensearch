# John Pang
**On-Premises Kubernetes & Platform Engineer**

[devops2029@gmail.com](mailto:devops2029@gmail.com) · [github.com/johnklpang](https://github.com/johnklpang) · Open to On-Prem / Data Center Roles

---

## Professional Summary

Platform engineer specializing in **on-premises Kubernetes**, container platforms, and data-center infrastructure. Hands-on experience installing and operating production clusters, packaging workloads with Docker and Helm, integrating Kafka for event-driven pipelines, and hardening environments with RBAC, network policies, and monitoring stacks (Prometheus, Grafana, ELK/OpenSearch). Comfortable owning infrastructure as code (Terraform, Ansible, Helm/Kustomize) and collaborating across teams in fast-paced on-prem environments.

---

## Core Technical Skills

| Area | Skills |
|------|--------|
| **Kubernetes** | Cluster install & lifecycle, pods, Services, Deployments, StatefulSets, Ingress, CNI, RBAC, NetworkPolicies, Pod Security |
| **Containers** | Docker image build & runtime, container registries, on-prem workload packaging & rollout |
| **Streaming** | Apache Kafka integration, event-driven patterns, Connect / sink pipelines into search & analytics |
| **IaC & GitOps** | Helm, Kustomize, Terraform, Ansible, CloudFormation-style declarative ops |
| **Observability** | Prometheus, Grafana, ELK / OpenSearch, logging, metrics, alerting for on-prem clusters |
| **Access & Security** | Apache Guacamole (secure remote access), least-privilege RBAC, network segmentation, secrets hygiene |
| **Infrastructure** | On-premises / data-center servers, Linux, storage classes, NodePort/Ingress exposure, capacity planning |

---

## Professional Experience

### Platform / Kubernetes Engineer — On-Premises Infrastructure
**[Organization]** · *[City / Remote-Hybrid]* · *[Dates]*

- Installed, configured, and maintained **on-premises Kubernetes** clusters (control-plane + worker topology), including node lifecycle, upgrades, and day-2 operations.
- Deployed and operated containerized applications with **Docker** and **Helm**, including StatefulSets with persistent volumes for data services on shared worker capacity.
- Integrated **Apache Kafka** with cluster workloads for event-driven communication and streaming into analytics/search backends (e.g., OpenSearch sink patterns).
- Built and maintained **Infrastructure as Code** using Helm charts, Terraform, and Ansible for reproducible on-prem cluster and application delivery.
- Implemented monitoring, logging, and alerting with **Prometheus**, **Grafana**, and **ELK/OpenSearch** for cluster health, application metrics, and log search.
- Applied Kubernetes security controls: **RBAC**, **NetworkPolicies**, pod security standards, secrets management, and least-privilege service accounts.
- Leveraged **Apache Guacamole** for secure, audited remote access to jump hosts and administrative systems without exposing RDP/SSH directly to the WAN.
- Collaborated with application and networking teams to troubleshoot CNI, Ingress, storage, and scheduling issues in constrained data-center environments.

### Systems / DevOps Engineer — Data Center Operations
**[Organization]** · *[City]* · *[Dates]*

- Operated Linux servers and container platforms in **on-premises data centers**, supporting high-availability services and change windows.
- Automated provisioning and configuration with **Ansible** and declarative manifests; reduced manual drift across environments.
- Containerized legacy and greenfield services with Docker; standardized image build pipelines and registry usage for on-prem deployments.
- Stood up observability baselines (metrics, logs, alerts) and participated in on-call response for infrastructure incidents.
- Documented runbooks and communicated clearly with cross-functional stakeholders during incidents and planned maintenance.

---

## Selected Project

### OpenSearch on Kubernetes (co-located with Kafka)
[github.com/johnklpang/opensearch](https://github.com/johnklpang/opensearch)

- Designed a **Helm-based** OpenSearch + Dashboards deployment for a small on-prem cluster (**1 control-plane + 2 workers**) sharing capacity with an existing **Kafka** install.
- Configured StatefulSets, PVCs, resource limits/heap tuning, worker-only scheduling, and soft anti-affinity for resilient placement.
- Automated deploy/verify/undeploy scripts; secured admin credentials via Kubernetes Secrets and documented Kafka → OpenSearch integration patterns.

---

## Education

**Bachelor’s / Diploma in Computer Science, Engineering, or related field**  
*[Institution]* · *[Year]*  
*(Or equivalent professional experience in on-premises infrastructure and Kubernetes.)*

---

## Certifications *(optional — add if held)*

- Certified Kubernetes Administrator (**CKA**) — *[Year / In progress]*
- Additional: CKS, Linux Foundation, HashiCorp Terraform Associate — *[as applicable]*

---

## Soft Skills Alignment

- Strong problem-solving in complex on-prem Kubernetes and data-center environments  
- Clear communication with developers, security, and operations stakeholders  
- Detail-oriented configuration of cluster resources, policies, and IaC  
- Proactive identification of capacity, reliability, and security risks  
- Continuous learning across the evolving Kubernetes and CNCF ecosystem  

---

*Replace bracketed placeholders ([Organization], dates, education) with your actual details before submitting.*

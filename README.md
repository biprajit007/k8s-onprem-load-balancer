# k8s-onprem-load-balancer

## Overview
A research/demo repo for on-prem Kubernetes load balancing with MetalLB, NGINX, and traffic policy settings.

## Architecture
- MetalLB advertises service IPs on the local network
- NGINX workloads are exposed through `LoadBalancer` services
- Traffic policies are used to discuss source IP preservation and locality

## Components
- `configs/metallb-config.yaml`
- `configs/nginx-service.yaml`
- `scripts/validate.sh`

## Prerequisites
- Kubernetes cluster on bare metal or local lab
- MetalLB installed
- Shell environment for validation scripts

## Local / Dev Notes
```bash
bash scripts/validate.sh
```

## Kubernetes Manifests
The repo contains address-pool and service examples that can be adapted to your subnet.

## Configuration
Update the IP pool range in `metallb-config.yaml` to match your LAN.

## Implemented vs Conceptual
Implemented: address pool example, LB service example, validation helper.
Conceptual: BGP mode, advanced traffic engineering, HA failover validation.

## Limitations
- Static lab IPs
- No bundled ingress controller install flow

## Safety Notes
Do not announce IP ranges that overlap critical infrastructure.

# ADR-001: Active-Active Multi-Region Ingress via Azure Front Door

## Status
Accepted

## Context
Enterprise workloads require sub-50ms latency across India (Central India) and USA (East US) with automated regional failover, zero-downtime deployments, and centralized WAF enforcement at the edge.

## Decision
We selected **Azure Front Door (Premium)** with **Private Link** origins instead of Traffic Manager + public Application Gateways:
1. **Anycast Edge Routing**: Terminates TLS at the nearest Microsoft PoP.
2. **Zero Public Origin Exposure**: Backend App Gateways / ILBs are accessed over Microsoft backbone via Private Link.
3. **Integrated WAF**: OWASP DRS 2.1 + Bot Manager enforced at the edge before traffic hits regional VNets.

## Consequences
- **Pros**: Instant health-probe failover (<15s), no public IP attack surface on regional origins, unified SSL/TLS cert lifecycle.
- **Cons**: Higher baseline SKU cost (Front Door Premium) compared to Standard Traffic Manager.

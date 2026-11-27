# Migration from sidecar to ambient
---


We start with:
1. A Deployemnt and Service (httpbin)
2. A VirtualService pointing to the service
3. A Gateway (istio), referred to by the VirtualService
4. A IngressGateway in istio-sytem, referred to by the Gateway
5. A LoadBalancer created by the ALB controller, pointing to the IngressGateway

## Test




We want to move to ambient mode:
1. Install the ambient components
2. Create a waypoint deployment
3. Create a new IngressGateway using a Kubernetes Gateway
4. Create a HTTPRoute  

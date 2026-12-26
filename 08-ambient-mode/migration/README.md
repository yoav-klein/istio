# Migration from sidecar to ambient
---

The goal of this lab is to simulate the migration from Sidecar mode to Ambient mode.

We start with:
1. Istio deployed in sidecar mode (use the `installation-terraform` directory)
2. A Deployemnt and Service (httpbin)
3. A VirtualService pointing to the service
4. A Gateway (istio), referred to by the VirtualService
5. A IngressGateway in istio-sytem, referred to by the Gateway
6. A LoadBalancer created by the ALB controller, pointing to the IngressGateway

## Test

We want to move to ambient mode:
1. Install Istio in ambient mode - use the `08-ambient-mode/terraform` folder
2. Create a waypoint deployment
3. Create a new IngressGateway using a Kubernetes Gateway
4. Create a HTTPRoute  

## Starting point
1. cd to the `starting-point` directory, and apply the resources there.
2. You should now have a AWS Application Load Balancer named `istio-ingress-old`
3. Run `curl http://<dns-of-load-balancer>/batata -HHost:httpbin.example.com`
4. This will route you to the `delay/2` endpoint of httpbin.

## Migrate to Ambient
1. cd to `migrate-to-ambient` directory, and apply the resources there.
2. You should now have a new AWS Application Load Balancer named `istio-ingress-new`
3. Run `curl http://<dns-of-load-balancer>/batata -HHost:httpbin.example.com`
4. This will route you to `/delay/2` as before

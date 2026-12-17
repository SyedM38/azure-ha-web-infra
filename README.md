# azure-ha-web-infra
# High-Availability Web Infrastructure on Microsoft Azure

A live cloud infrastructure deployment built to practice fault-tolerant web hosting and automated provisioning on Microsoft Azure.

## Architecture Overview
- **Region:** Spain Central
- **Networking:** Virtual Network (VNet) with Network Security Groups (NSGs) restricting direct public access
- **Compute:** 2x Ubuntu Linux Virtual Machines running NGINX
- **Load Balancing:** Azure Standard Load Balancer with HTTP health probes
- **Automation:** Cloud-init bash scripts for automated NGINX installation and setup

## Failover Testing
To verify high availability, I configured HTTP health probes and manually shut down one of the Ubuntu VMs. The Standard Load Balancer detected the unhealthy node and automatically rerouted live traffic to the remaining server with zero downtime.

## Cost Management
All resources were deleted immediately after testing and capturing screenshots to preserve Azure student credits.

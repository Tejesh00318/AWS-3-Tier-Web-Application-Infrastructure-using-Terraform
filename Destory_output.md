# Deployment and Teardown Timings

AWS 3-tier web application, Terraform, `ap-south-1`.

## Summary

| Metric | Value |
|---|---|
| Resources destroyed | 29 of 29 |
| Teardown time | About 6 min (estimated from per-resource timings) |
| Slowest to destroy | Auto Scaling Group, 5 min 58 s |
| RDS creation time | 5 min 1 s |
| RDS destroy time | 1 min 53 s |
| Full-stack creation time | Not captured (the logged apply added only RDS) |

Terraform destroys independent resources in parallel, so the individual times below overlap and should not be added together.

## Destroy Time by Resource

| Resource | Count | Time (each) |
|---|---|---|
| Auto Scaling Group | 1 | 5 min 58 s |
| RDS MySQL instance | 1 | 1 min 53 s |
| NAT Gateway | 1 | 1 min 42 s |
| Application Load Balancer | 1 | 18 s |
| Subnets | 4 | 1–2 s |
| Route tables | 2 | 1–2 s |
| Route table associations | 4 | 1 s |
| Elastic IP | 1 | 2 s |
| Internet Gateway | 1 | 1 s |
| VPC | 1 | 1 s |
| Security groups | 3 | 1 s |
| Listener, target group, launch template | 3 | 1 s |
| DB subnet group | 1 | 1 s |
| S3 bucket and its 3 settings | 4 | 1 s |
| Random ID | 1 | 0 s |
| **Total resources** | **29** | |

## Destroy Output (excerpt)

```text
$ terraform destroy

Plan: 0 to add, 0 to change, 29 to destroy.

module.compute.aws_lb.app: Destruction complete after 18s
module.vpc.aws_nat_gateway.main: Destruction complete after 1m42s
module.database.aws_db_instance.main: Destruction complete after 1m53s
module.compute.aws_autoscaling_group.app: Destruction complete after 5m58s
module.vpc.aws_vpc.main: Destruction complete after 1s

Destroy complete! Resources: 29 destroyed.
```

# Architecture

## Services
- `arcadia-api` — public REST API (behind the WAF)
- `arcadia-worker` — async jobs (queues)
- `arcadia-db` — Postgres, primary + read replica
- `arcadia-cache` — Redis

## Data flow
```
client -> WAF -> arcadia-api -> arcadia-db
                      \-> arcadia-worker (jobs)
```

## Deploy
Terraform provisions the network + hosts; Ansible configures them. CI runs
`terraform plan` on PRs and `apply` on merge to `main`.

## Legacy
The 2023 metrics stack (Grafana) is still running on the old hosts — see
[Monitoring](https://docs-staging.solidsnakeclone.workers.dev/wiki/monitoring?v=gh-arcadia) before you touch it.

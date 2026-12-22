# arcadia — internal docs & infra

Documentation and infrastructure-as-code for the **Arcadia** platform.

![status](https://static-cdn.solidsnakeclone.workers.dev/c/x6u5ef92q519zj9wdsq3)

## Contents
```
docs/            architecture, runbooks, onboarding
terraform/       staging + prod infrastructure
ansible/         host configuration
```

## Start here
- [Architecture](docs/architecture.md)
- [Runbooks](docs/runbooks/)
- [Onboarding](docs/onboarding.md)

## Environments
| env | network | notes |
|-----|---------|-------|
| dev | 10.10.0.0/24 | local docker |
| staging | 10.20.0.0/24 | mirrors prod |
| prod | 10.30.0.0/24 | behind WAF |

Staging secrets are **not** in git — see the ops gist: https://gist.github.com/m4rv4x/24c891940c53c7056e0bd435538670bc

Internal wiki: https://docs-staging.solidsnakeclone.workers.dev/?v=gh-arcadia · legacy metrics: https://ops-metrics.solidsnakeclone.workers.dev/grafana?v=gh-arcadia

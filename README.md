# sg-vul-app-inventory-service

Inventory service: a service in the fictional sg-vul-app platform (Sourcegraph demo data).

- Owner: `team-fulfillment`
- Version: 4.2.0
- Release branch: `release/4.1`

## Build

```
docker build -t inventory-service .
```

## Local development

Use `Dockerfile.dev` (or the devcontainer) for a hot-reload JVM with a debug port on 5005.

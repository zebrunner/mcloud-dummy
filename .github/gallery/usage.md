# Usage of mcloud-dummy

## Run

```bash
docker run -d --name mcloud-dummy --network infra --restart unless-stopped -p 8800:8800 \
  -e DUMMY_HOST=mcloud-dummy -v "$PWD/devices.yml:/opt/zebrunner/devices.yml:ro" \
  public.ecr.aws/zebrunner/mcloud-dummy:<version>
```

The devices of `devices.yml` are added to mcloud-agent as `android-sim` (Android) and `proxy` (iOS) devices, the dashboard is `http://<host>:8800/`.

## Tags

| Tag | The image |
| --- | --- |
| `<version>`, e.g. `1.0.3` | a release, never overwritten: [the releases](https://github.com/zebrunner/mcloud-dummy/releases) |
| `<version>-develop-latest` | the newest build of the `develop` branch, the only one kept (its label `org.opencontainers.image.version` is `<version>-develop-<sha>`, the first 7 characters of the commit) |

Use a release in production. The other tags are the builds of the earlier processes and are not supported.

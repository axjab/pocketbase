# pocketbase
Pocketbase in a compose

## Compose

```yaml
services:
  pocketbase:
    container_name: pocketbase
    image: ghcr.io/axjab/pocketbase:latest
    restart: unless-stopped
    ports:
      - 127.0.0.1:9000:8080
    healthcheck:
      test: ["CMD", "wget", "--spider", "-q", "http://localhost:8080/api/health"]
      interval: 30s
      timeout: 5s
      retries: 3
    volumes:
      - /data/pocketbase:/pb/pb_data
      - ./migrations:/pb/pb_migrations
      - ./hooks:/pb/pb_hooks
```

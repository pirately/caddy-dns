# Caddy DNS

基于 Caddy 官方 Docker 镜像，通过 xcaddy 集成多个 DNS 服务商插件。

## DNS Providers

- Cloudflare
- TencentCloud / DNSPod
- AliDNS

## Features

- 自动更新 Caddy 基础镜像
- 自动更新 DNS 插件
- GitHub Actions 每日自动构建
- GitHub Container Registry
- AMD64 / ARM64
- DNS-01 ACME
- Wildcard TLS Certificates
- Compatible with Watchtower

## Docker Image

```
docker pull ghcr.io/YOUR_USERNAME/caddy-dns:latest
```

## Verify

```
docker run --rm ghcr.io/YOUR_USERNAME/caddy-dns:latest caddy version
docker run --rm ghcr.io/YOUR_USERNAME/caddy-dns:latest caddy list-modules
```

## Image Tags

- `latest`: 最新成功构建的镜像
- `build-*`: 历史构建版本，可用于回滚

## License

Apache-2.0
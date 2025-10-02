# SI-MCP Server Cloudflare Warp Workaround

This repository contains a workaround for running the System Initiative MCP (Model Context Protocol) server when using Cloudflare Warp, which causes SSL/TLS connectivity issues due to the NIST P-521 elliptic curve used in Cloudflare's SSL certificates.

## Solution

This workaround uses `stunnel` as a TLS proxy to handle the SSL/TLS connections on behalf of the SI-MCP server. The proxy:

1. Accepts local HTTP connections from the SI-MCP server
2. Establishes secure HTTPS connections to System Initiative's endpoints
3. Forwards traffic between the local server and remote endpoints

## Architecture

```
SI-MCP Server → stunnel (TLS Proxy) → Cloudflare Warp → System Initiative APIs
    (HTTP)           (HTTPS)              (P-521 curve)
```

## Files

- **`Dockerfile`**: Extends the official SI-MCP server image with stunnel and networking tools
- **`stunnel.conf`**: Configuration for the TLS proxy, defining local ports and remote endpoints
- **`tls-proxy-wrapper.sh`**: Startup script that initializes the proxy and configures the environment

## Configuration

The stunnel configuration creates two proxy tunnels:

- **Port 8443**: Proxies to `e.systeminit.com:443` (PostHog analytics)
- **Port 8444**: Proxies to `api.systeminit.com:443` (System Initiative API)

## Usage

### Building the Docker Image

```bash
docker build -t si-mcp-warp .
```

### Running the Container

Update container name in .mcp.json created by https://github.com/systeminit/si-ai-agent

It will spew errors for posthog calls, but that's okay and we can ignore 


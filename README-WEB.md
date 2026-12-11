# Rustudio Web (Self-Hosted)

Run Rustudio in any modern desktop or mobile browser.

## Quick Start

Requires **Node.js 20+** and **Python 3** (optional: `python3-pil` for smaller material textures).

```bash
./start.sh
```

On first launch, `./start.sh` downloads Roblox Studio's built-in content directly from Roblox's CDN (`setup.rbxcdn.com`) into `./studio-packs/` and starts the local web server + Team Create UDP relay on `http://127.0.0.1:8088`.

## Environment Variables

| Variable | Default | Description |
| :--- | :--- | :--- |
| `HOSTS` | `127.0.0.1` | Comma-separated bind addresses (`0.0.0.0` for LAN) |
| `PORT` | `8088` | HTTP / WebSocket listen port |
| `STUDIO_PACKS_DIR` | `./studio-packs` | Directory containing `studio-*.pack.gz`, `DataModelPatch.rbxm`, `rbx-assets/` |
| `TC_RELAY_ALLOWED_ORIGINS` | *(empty)* | Comma-separated allowed `Origin` headers for `/__tc_udp` in production |
| `TC_RELAY_MAX_PER_IP` | `0` | Max concurrent Team Create sockets per IP (`0` = unlimited) |
| `TC_RELAY_MAX_CONNS` | `0` | Max total concurrent Team Create sockets (`0` = unlimited) |

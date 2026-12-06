# DSH Web on Render

DeepSeek Harness Web UI deployed on Render free tier via Docker.

- Dockerfile installs `deepseek-harness-sdk` + native runtime from Tsinghua PyPI mirror.
- `start.sh` binds DSH to 127.0.0.1:$PORT and advertises the Render public URL via `--public-url` / `--trusted-host`.
- Access URL is printed in logs: `https://<service>.onrender.com/?token=...`

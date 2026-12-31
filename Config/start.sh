
#!/usr/bin/env bash

set -e

PROJECT="${1:-}"

if [[ -z "$PROJECT" ]]; then
    WORKDIR="/workspace/Projects"
else
    if [[ "$PROJECT" == */* || "$PROJECT" == "." || "$PROJECT" == ".." ]]; then
        echo "Error: provide only a project name."
        exit 1
    fi

    if [[ ! -d "$HOME/OpenCode/Projects/$PROJECT" ]]; then
        echo "Error: project '$PROJECT' not found."
        exit 1
    fi

    WORKDIR="/workspace/Projects/$PROJECT"
fi

IA="$HOME/Documents/Obsidian/Exchanges/IA"

# Locate and validate the global AGENTS.md file
VOLUME_PATH="$(docker volume inspect opencode-home --format '{{.Mountpoint}}')"
AGENTS_FILE="$VOLUME_PATH/.config/opencode/AGENTS.md"

if [[ ! -f "$AGENTS_FILE" ]]; then
    echo "Error: global AGENTS.md not found: $AGENTS_FILE"
    exit 1
fi

docker run --rm -it \
  --name opencode-dev \
  --init \
  --read-only \
  --cap-drop=ALL \
  --security-opt=no-new-privileges \
  --pids-limit=512 \
  --cpus=4 \
  --tmpfs /tmp:rw,nosuid,nodev,exec,size=1g \
  -v opencode-home:/root \
  --mount "type=bind,source=$AGENTS_FILE,target=/root/.config/opencode/AGENTS.md,readonly" \
  -v "$HOME/OpenCode/Projects:/workspace/Projects:rw" \
  -v "$IA/Archives:/workspace/Archives:ro" \
  -v "$IA/Transfers:/workspace/Transfers:rw" \
  -v "$IA/Workspaces:/workspace/Shared:rw" \
  -w "$WORKDIR" \
  opencode-dev:2.7.0


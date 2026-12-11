
#!/bin/bash

set -e

NEW_IMAGE="${1:-releaseguard:v1}"
CONTAINER="releaseguard-app"
BACKUP_CONTAINER="releaseguard-app-previous"
PORT="8081"

echo "Starting ReleaseGuard deployment..."
echo "New image: $NEW_IMAGE"

# Check if an old backup already exists
if docker inspect "$BACKUP_CONTAINER" >/dev/null 2>&1; then
    echo "Backup container already exists. Resolve it before deploying."
    exit 1
fi

# Preserve the existing container
HAD_OLD=false

if docker inspect "$CONTAINER" >/dev/null 2>&1; then
    docker rename "$CONTAINER" "$BACKUP_CONTAINER"
    docker stop "$BACKUP_CONTAINER" 2>/dev/null || true
    HAD_OLD=true
fi

# Start the new container
if ! docker run -d --name "$CONTAINER" -p "$PORT:80" "$NEW_IMAGE"; then
    echo "New container failed to start. Rolling back..."

    if [ "$HAD_OLD" = true ]; then
        docker rm -f "$CONTAINER" 2>/dev/null || true
        docker rename "$BACKUP_CONTAINER" "$CONTAINER"
        docker start "$CONTAINER"
        echo "Previous container restored."
    fi

    exit 1
fi

echo "Checking application health..."
sleep 5

if curl -fsS "http://localhost:$PORT" > /dev/null; then
    echo "Deployment successful!"

    if [ "$HAD_OLD" = true ]; then
        docker rm -f "$BACKUP_CONTAINER"
    fi

    echo "Application running on port $PORT"
else
    echo "Deployment failed! Starting rollback..."

    docker rm -f "$CONTAINER" 2>/dev/null || true

    if [ "$HAD_OLD" = true ]; then
        docker rename "$BACKUP_CONTAINER" "$CONTAINER"
        docker start "$CONTAINER"
        echo "Rollback completed. Previous container restored."
    else
        echo "No previous container available."
    fi

    exit 1
fi

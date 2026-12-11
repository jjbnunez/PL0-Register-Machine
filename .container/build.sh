export HOST_UID=$(id -u)
export HOST_GID=$(id -g)
podman compose --file .container/compose.yaml build

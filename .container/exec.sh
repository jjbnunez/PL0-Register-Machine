#export UID=$(id -u)
#export GID=$(id -g)
podman compose --file .container/compose.yaml exec --user lua dev nvim

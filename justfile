image := "simplepgbackup"

# List available recipes
default:
    @just --list

# Build the Docker image locally
build:
    docker build -t {{image}} .

# Open a shell in the image for debugging
debug:
    docker run --rm -it --entrypoint sh {{image}}

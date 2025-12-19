image := debian-slim-claude-sandbox:latest

agent: ensure-build
    docker run {{image}}

shell: ensure-build
    docker run -it --rm {{image}}

ensure-build:
    @docker image inspect {{image}} >/dev/null 2>&1 || just build

build:
    docker build -t {{image}} . --progress=plain

rebuild: ## no cache
    docker build -t {{image}} . --progress=plain --no-cache

clean:
    docker rmi {{image}}

info:
    docker image inspect {{image}}

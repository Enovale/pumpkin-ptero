FROM ubuntu:26.04
RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates \
 && rm -rf /var/lib/apt/lists/*
WORKDIR /mnt/server
CMD ["/bin/bash", "-c", "exec ${STARTUP}"]

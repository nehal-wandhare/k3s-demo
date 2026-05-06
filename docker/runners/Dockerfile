FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt update && apt install -y \
curl \
git \
jq \
sudo \
docker.io \
libicu70

RUN useradd -m runner

WORKDIR /home/runner

RUN curl -o actions-runner-linux-x64-2.317.0.tar.gz -L \
https://github.com/actions/runner/releases/download/v2.317.0/actions-runner-linux-x64-2.317.0.tar.gz

RUN tar xzf actions-runner-linux-x64-2.317.0.tar.gz

COPY start.sh /start.sh

RUN chmod +x /start.sh

USER runner

ENTRYPOINT ["/start.sh"]

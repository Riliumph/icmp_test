FROM debian:bullseye-slim

RUN apt-get update -qq && \
    DEBIAN_FRONTEND=noninteractive apt-get install --no-install-recommends -y \
    curl \
    dnsutils \
    iproute2 \
    iputils-ping \
    telnet \
    traceroute \
    && apt-get clean\
    && rm -rf /var/lib/apt/lists/*


# install hadolint
# ARG HADOLINT_URL=https://github.com/hadolint/hadolint/releases/download/v2.12.0/hadolint-Linux-x86_64
# ARG HADOLINT_PATH=/usr/local/bin/hadolint
# RUN curl -sL --insecure ${HADOLINT_URL} -o ${HADOLINT_PATH} &&\
#     chmod +x ${HADOLINT_PATH}

CMD ["/bin/bash"]

FROM ubuntu:25.10

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Europe/Helsinki

RUN userdel -r ubuntu

RUN apt-get update && apt-get install -y curl gnupg2 ca-certificates lsb-release \
    wget curl nano rsync net-tools screen dnsutils apt-transport-https tini \
    software-properties-common unzip wget git bc tzdata locales tcpdump \
    mtr traceroute inetutils-ping iproute2 && \
    rm -rf /var/lib/apt/lists/* && \
    rm -f /etc/ssl/private/ssl-cert-snakeoil.key # Removing certificate for trivy scanning vulnerability

RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ >/etc/timezone

RUN sed -i -e 's/# en_US.UTF-8 UTF-8/en_US.UTF-8 UTF-8/' /etc/locale.gen && \
    dpkg-reconfigure --frontend=noninteractive locales && \
    update-locale LANG=en_US.UTF-8

RUN mkdir -p /logs

ENV LANG=en_US.UTF-8

COPY layers/ /

ENTRYPOINT ["/entrypoint.sh"]

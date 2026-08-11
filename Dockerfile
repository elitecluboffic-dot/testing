FROM ubuntu:22.04

RUN apt-get update && apt-get install -y openssh-server \
    && mkdir /var/run/sshd \
    && useradd -m -s /bin/bash tunneluser \
    && echo 'tunneluser:PASSWORD_KAMU' | chpasswd \
    && sed -i 's/#PermitRootLogin.*/PermitRootLogin no/' /etc/ssh/sshd_config \
    && sed -i 's/#PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config

EXPOSE 22
CMD ["/usr/sbin/sshd", "-D"]

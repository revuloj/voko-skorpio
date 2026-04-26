FROM alpine:3.23

RUN apk update && apk upgrade \
    && apk add --no-cache openssh-server openssh-client \
    # && ssh-keygen 
    && adduser -D skorpio \
    # ni faros per docker secret kaj legas/skribas en entry-point.sh: 
    # echo "skorpio:<sekreto>" | chpasswd
    # dosierujo por alvenantaj tgz-arĥivoj
    && mkdir -p /home/skorpio/alveno \
    && chown skorpio:skorpio /home/skorpio/alveno \
    # sekurigo de ssh
    && sed -i 's/#PermitRootLogin.*/PermitRootLogin no/' /etc/ssh/sshd_config \
    && cat <<EOF >> /etc/ssh/sshd_config
Match User skorpio
    ForceCommand internal-sftp
    AllowTcpForwarding no
    X11Forwarding no
    PasswordAuthentication yes
EOF

EXPOSE 22

CMD ["/usr/sbin/sshd", "-D"]
# One target for each kind of machine. lab.sh builds them.
FROM alpine:3.25.1@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e AS base
# mandoc and the -doc packages are the manuals that `man` opens. man3 is only for programmers.
RUN apk add --no-cache apk-tools-doc curl curl-doc mandoc nano nano-doc openssh openssh-doc && rm -r /usr/share/man/man3* && : >/etc/motd
# Every machine has the same key, so `ssh server` works from all of them. It only
# opens this lab, which has no way in or out. The lab's name is in it, so two labs
# that are built at the same moment don't mix their keys.
ARG lab
RUN ssh-keygen -A && ssh-keygen -q -t ed25519 -N '' -C "$lab" -f /root/.ssh/id_ed25519 && \
	cp /root/.ssh/id_ed25519.pub /root/.ssh/authorized_keys && \
	printf 'StrictHostKeyChecking no\nUserKnownHostsFile /dev/null\nLogLevel ERROR\n' >/root/.ssh/config
COPY files/profile.sh /etc/profile.d/lab.sh
COPY files/start.sh /start.sh
WORKDIR /root
# EVE-NG only starts programs given by their full path.
CMD ["/bin/sh", "/start.sh"]

FROM base AS visitor

FROM base AS server
RUN apk add --no-cache busybox-extras python3 vsftpd && adduser -D -H shop && adduser -D trainee && mkdir /srv/shop
COPY files/shop.py /srv/shop/shop.py
# The lab has no internet, so the package tool must not wait for it.
RUN : >/etc/apk/repositories
COPY files/server.sh /services.sh
RUN python3 /srv/shop/shop.py --new && chown -R shop:shop /srv/shop && \
	printf 'password = %s\n' "$(head -c 60 /dev/urandom | sha256sum | cut -c1-16)" >/etc/shop.conf && chown shop:shop /etc/shop.conf && chmod 600 /etc/shop.conf

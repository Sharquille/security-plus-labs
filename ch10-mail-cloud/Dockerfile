# One target for each kind of machine. lab.sh builds them.
FROM alpine:3.25.1@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e AS base
# mandoc and the -doc packages are the manuals that `man` opens. man3 is only for programmers.
RUN apk add --no-cache curl curl-doc mandoc nano nano-doc openssh openssh-doc && rm -r /usr/share/man/man3* && : >/etc/motd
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

# The keys that sign the shop's mail: the old one, and this month's. Real ones have
# 2048 bits. These have 1024, so that each fits in one short DNS record.
FROM base AS keys
RUN apk add --no-cache openssl && for name in june december; do \
	openssl genrsa -out $name.key 1024 2>/dev/null && openssl rsa -in $name.key -pubout -outform DER 2>/dev/null | base64 | tr -d '\n' >$name.pub; done

# Another company, which gets the shop's mail.
FROM base AS partner
RUN apk add --no-cache bind-doc bind-tools libspf2-tools py3-dkimpy py3-dnspython
COPY --from=keys /root/june.key /root/december.key /opt/
COPY files/judge /usr/local/bin/judge
COPY files/write-mail /opt/write-mail
COPY files/partner.sh /services.sh
RUN chmod +x /usr/local/bin/judge /opt/write-mail

FROM base AS dns
RUN apk add --no-cache dnsmasq dnsmasq-doc
COPY --from=keys /root/june.pub /root/december.pub /root/
COPY files/dns.sh /services.sh

FROM base AS storage
RUN apk add --no-cache python3
COPY files/storage.py /srv/storage.py
COPY files/storage.sh /services.sh

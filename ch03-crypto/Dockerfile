# One target for each kind of machine. lab.sh builds them.
FROM alpine:3.25.1@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e AS base
# mandoc and the -doc packages are the manuals that `man` opens. man3 is only for programmers.
RUN apk add --no-cache ca-certificates curl curl-doc mandoc nano nano-doc openssh openssh-doc openssl openssl-doc tcpdump tcpdump-doc && rm -r /usr/share/man/man3* && : >/etc/motd
# Every machine has the same key, so `ssh shop` works from all of them. It only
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

# The company's own certificate authority, and the first certificate it signed.
FROM base AS ca
COPY files/ca.cnf /root/ca.cnf
RUN mkdir issued && : >index.txt && echo 1000 >serial && echo 1000 >crlnumber && \
	openssl req -x509 -newkey rsa:2048 -nodes -days 3650 -subj "/O=Lab/CN=Lab Root CA" -keyout ca.key -out ca.crt && \
	openssl req -newkey rsa:2048 -nodes -subj "/O=Lab/CN=shop" -addext "subjectAltName=DNS:shop" -keyout shop.key -out shop.csr && \
	openssl ca -batch -config ca.cnf -in shop.csr -out issued/shop.crt && rm shop.csr && \
	openssl ca -config ca.cnf -gencrl -out ca.crl

FROM base AS shop
RUN apk add --no-cache nginx nginx-doc
COPY files/nginx.conf /etc/nginx/nginx.conf
COPY --from=ca /root/shop.key /root/issued/shop.crt /etc/nginx/
COPY files/shop.sh /services.sh

# It trusts the company's root certificate, as every laptop in the company would.
FROM base AS client
COPY --from=ca /root/ca.crt /usr/local/share/ca-certificates/lab-root.crt
RUN update-ca-certificates

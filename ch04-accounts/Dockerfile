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

# The keys that Ana, Ben and Mia use.
FROM base AS keys
RUN mkdir keys && for name in ana ben mia; do ssh-keygen -q -t ed25519 -N '' -C "$name@laptop" -f "keys/$name"; done

FROM base AS laptop
COPY --from=keys /root/keys /root/keys

FROM base AS server
RUN apk add --no-cache shadow shadow-doc sudo sudo-doc
COPY --from=keys /root/keys/ben.pub /root/keys/mia.pub /tmp/
COPY files/restart-shop /usr/local/bin/restart-shop
# Every account has a password, or sshd counts it as locked.
RUN chmod 755 /usr/local/bin/restart-shop && for group in finance support shop; do groupadd "$group"; done && \
	useradd -m -s /bin/ash -G shop,finance ana && useradd -m -s /bin/ash -G shop,support ben && \
	useradd -m -s /bin/ash -G shop,support eva && useradd -m -s /bin/ash -G shop mia && \
	printf 'ana:tea-and-cake-42\nben:%s\neva:%s\nmia:%s\n' $(head -c 60 /dev/urandom | sha256sum | fold -w 16 | head -3) | chpasswd && \
	for name in ben mia; do mkdir -m 700 /home/$name/.ssh && cp /tmp/$name.pub /home/$name/.ssh/authorized_keys && chown -R $name:$name /home/$name/.ssh; done && \
	echo 'Orders for January: 40 boxes of green tea.' >/home/mia/orders.txt && chown mia:mia /home/mia/orders.txt && \
	mkdir /srv/payroll /srv/support /srv/shop && echo 'ana,4100' >/srv/payroll/salaries.csv && \
	echo 'Printer: turn it off and on.' >/srv/support/answers.txt && echo 'Monday: Ana, Ben, Eva' >/srv/shop/rota.txt && \
	chgrp -R finance /srv/payroll && chgrp -R support /srv/support && chgrp -R shop /srv/shop && \
	chmod 2750 /srv/payroll /srv/support /srv/shop && chmod 640 /srv/*/*

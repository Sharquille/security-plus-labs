# One target for each kind of machine. lab.sh builds them.
FROM alpine:3.25.1@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e AS base
# mandoc and the -doc packages are the manuals that `man` opens.
RUN apk add --no-cache mandoc nano nano-doc openssh openssh-doc && : >/etc/motd
# Every machine has the same key, so `ssh ap` works from all of them. It only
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

# The shop's authority, and the certificate that it signed for the RADIUS server. The false
# access point has an authority of its own, which uses the same names.
FROM base AS certificates
RUN apk add --no-cache openssl
RUN for who in shop twin; do mkdir "$who" && cd "$who" && \
	openssl req -x509 -newkey rsa:2048 -nodes -days 3650 -subj "/O=Corner Shop/CN=Corner Shop CA" -keyout ca.key -out ca.pem 2>/dev/null && \
	openssl req -newkey rsa:2048 -nodes -subj "/O=Corner Shop/CN=radius.corner.example" -keyout server.key -out server.csr 2>/dev/null && \
	printf 'subjectAltName=DNS:radius.corner.example\nextendedKeyUsage=serverAuth\n' >names && \
	openssl x509 -req -in server.csr -CA ca.pem -CAkey ca.key -CAcreateserial -days 3650 -extfile names -out server.pem 2>/dev/null && cd .. || exit 1; done

FROM base AS laptop
COPY --from=certificates /root/shop/ca.pem /root/shop-ca.pem
COPY files/laptop/ /root/
COPY files/join files/survey /usr/local/bin/
RUN chmod 755 /usr/local/bin/*

# An access point. It has no radio, so `join` and `survey` ask it over the cable what it would send
# out. It passes a login on to the RADIUS server as a real one does, with eapol_test.
FROM base AS ap
RUN apk add --no-cache hostapd wpa_supplicant
COPY --from=certificates /root/shop/ca.pem /root/shop-ca.pem
COPY files/hostapd.conf /etc/hostapd.conf
COPY files/restart-wifi /usr/local/bin/
COPY files/ap.sh /services.sh
RUN chmod 755 /usr/local/bin/*

FROM base AS login
RUN apk add --no-cache freeradius freeradius-eap openssl && cd /etc/raddb && \
	sed -i -e 's/^\([[:space:]]*\)auth = no/\1auth = yes/' -e 's/^\([[:space:]]*\)proxy_requests *= yes/\1proxy_requests = no/' radiusd.conf && \
	sed -i -e 's/default_eap_type = md5/default_eap_type = ttls/' -e 's/^\([[:space:]]*\)private_key_password = .*/\1/' \
		-e 's|^\([[:space:]]*\)private_key_file = .*|\1private_key_file = /etc/raddb/certs/server.key|' \
		-e 's|^\([[:space:]]*\)certificate_file = .*|\1certificate_file = /etc/raddb/certs/server.pem|' \
		-e 's|^\([[:space:]]*\)ca_file = .*|\1ca_file = /etc/raddb/certs/ca.pem|' mods-available/eap && rm -f users
COPY files/restart-radius /usr/local/bin/
COPY files/radius.sh /services.sh
RUN chmod 755 /usr/local/bin/*

FROM login AS radius
COPY --from=certificates /root/shop/ca.pem /root/shop/server.pem /root/shop/server.key /etc/raddb/certs/
COPY files/clients.conf files/users /etc/raddb/
RUN ln -sf ../../users /etc/raddb/mods-config/files/authorize && chown -R root:radius /etc/raddb && chmod 640 /etc/raddb/users /etc/raddb/clients.conf /etc/raddb/certs/server.key

# The attacker's machine: a false access point with its own RADIUS server, which lets everybody in
# and writes down their password. It is only on in case 3.
FROM login AS twin
RUN apk add --no-cache hostapd wpa_supplicant && \
	sed -i 's/^\([[:space:]]*\)auth_goodpass = no/\1auth_goodpass = yes/' /etc/raddb/radiusd.conf
COPY --from=certificates /root/twin/ca.pem /root/twin/server.pem /root/twin/server.key /etc/raddb/certs/
COPY --from=certificates /root/shop/ca.pem /root/shop-ca.pem
RUN printf 'client me {\n\tipaddr = 127.0.0.1\n\tsecret = twin\n}\n' >/etc/raddb/clients.conf && \
	echo 'DEFAULT Auth-Type := Accept' >/etc/raddb/mods-config/files/authorize && \
	chown -R root:radius /etc/raddb && chmod 640 /etc/raddb/certs/server.key && rm /services.sh

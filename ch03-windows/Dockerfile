# One target for each kind of machine. lab.sh builds them.
FROM alpine:3.25.1@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e AS base
RUN apk add --no-cache openssl

# This one runs a copy of Windows, and shows its screen on a web page.
FROM base AS windows
RUN apk add --no-cache nginx novnc python3 qemu-img qemu-system-x86_64 zstd
COPY files/win.py /usr/local/bin/win
COPY files/screen.conf /etc/nginx/nginx.conf
COPY files/screen.html /usr/share/novnc/screen.html
RUN chmod +x /usr/local/bin/win
COPY files/clock.ps1 files/start.sh /
CMD ["/bin/sh", "/start.sh"]

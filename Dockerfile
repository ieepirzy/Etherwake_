FROM python:3.12-slim-trixie
# Wake-on-LAN uses a plain UDP socket with SO_BROADCAST, which needs no
# capability (no NET_RAW), so the server runs as an unprivileged user.
RUN groupadd --system --gid 10001 app \
	&& useradd --system --uid 10001 --gid 10001 --no-create-home --shell /usr/sbin/nologin app
COPY main.py /app/wake_server.py
USER 10001:10001
CMD ["python","-u", "/app/wake_server.py"]

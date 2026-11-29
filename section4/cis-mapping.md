# CIS Docker Benchmark Evidence

| CIS Benchmark control | Evidence |
|---|---|
| 2.14 — Ensure containers are restricted from acquiring new privileges | `/etc/docker/daemon.json`: `"no-new-privileges": true` |
| 2.15 — Ensure live restore is enabled | `/etc/docker/daemon.json`: `"live-restore": true` |
| 3.1 — Ensure `docker.service` ownership is `root:root` | Docker Bench result; host `docker.service` file metadata |
| 3.2 — Ensure `docker.service` permissions are appropriately set | Docker Bench result; host `docker.service` file mode |
| 3.3 — Ensure `docker.socket` ownership is `root:root` | Docker Bench result; host `docker.socket` file metadata |
| 3.4 — Ensure `docker.socket` permissions are `644` or more restrictive | Docker Bench result; host `docker.socket` file mode |
| 3.5 — Ensure `/etc/docker` ownership is `root:root` | Docker Bench result; `/etc/docker` directory metadata |
| 3.6 — Ensure `/etc/docker` permissions are `755` or more restrictive | Docker Bench result; `/etc/docker` directory mode |
| 3.15 — Ensure the Docker socket ownership is `root:docker` | Docker Bench result; Docker socket file metadata, `/var/run/docker.sock` |
| 3.16 — Ensure Docker socket permissions are `660` or more restrictive | Docker Bench result; Docker socket file mode, `/var/run/docker.sock` |

# Rootless Docker Setup

## How It Runs Rootless
Docker runs under your normal user account instead of root, so no root process exists on the host. The daemon starts inside a user namespace, which is a private mapping of user IDs. Container root (UID 0) is translated to your own account, and other container IDs map to a reserved range listed in `/etc/subuid`. Inside the container, `appuser` is not real root.

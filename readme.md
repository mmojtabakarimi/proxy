# Proxy Setup for APT, Git, and Docker

A Bash script to configure proxy settings for `apt`, `git`, Docker daemon, and the current shell session.

This is useful when you connect to the internet through an SSH SOCKS proxy and want your Linux tools to use it consistently.

## Features

- Configures proxy variables for the current shell session.
- Sets Git global proxy settings.
- Creates an APT proxy configuration file.
- Configures Docker daemon proxy settings through systemd.
- Restarts Docker after applying changes.

## Requirements

- Ubuntu or Debian-based Linux.
- `sudo` access.
- `git` installed.
- Docker installed and managed by systemd.
- A working proxy endpoint, such as an SSH SOCKS tunnel on `127.0.0.1:1080`.

## Usage

Make the script executable:

```bash
chmod +x bash_proxy.sh
```

Run it with the proxy host and port:

```bash
sudo ./bash_proxy.sh <IP_ADDRESS> <PROXY_PORT>
```

Example:

```bash
sudo ./bash_proxy.sh 127.0.0.1 1080
```

## What the script does

The script applies proxy settings for:

- `apt` via `/etc/apt/apt.conf.d/12proxy`
- `git` via global Git config
- Docker via `/etc/systemd/system/docker.service.d/proxy.conf`
- The current shell environment


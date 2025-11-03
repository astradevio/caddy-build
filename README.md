# Caddy Webserver — Custom Build with RFC2136 DNS Support

[![License: Apache 2.0](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](https://www.apache.org/licenses/LICENSE-2.0)  
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](https://opensource.org/licenses/MIT)

---

## 📖 Overview

This project provides a **custom build of the Caddy Web Server** that replaces the default Ubuntu package.  
It includes **RFC2136 DNS provider support**, enabling Caddy to issue **Let's Encrypt certificates using DNS-01 challenges** through DNS TXT records.

- **Official website:** [https://caddyserver.com/](https://caddyserver.com/)  
- **Source code:** [https://github.com/caddyserver/caddy](https://github.com/caddyserver/caddy)

---

## 📚 Table of Contents

1. [Overview](#-overview)  
2. [Requirements](#-requirements)  
3. [Installing Go](#-installing-go)  
4. [Installing xcaddy](#-installing-xcaddy)  
5. [Installing fpm](#-installing-fpm)  
6. [Building Caddy](#-building-caddy)  
7. [Package Structure](#-package-structure)  
8. [Usage Example](#-usage-example)  
9. [License](#-license)

---

## 🧰 Requirements

- Ubuntu or Debian-based Linux distribution  
- Go (latest stable release)  
- `xcaddy` (for building custom binaries)  
- `fpm` (for creating `.deb` packages)

---

## 🪄 Installing Go

1. Download the latest Go release from [https://go.dev/dl/](https://go.dev/dl/).  
2. Extract the archive into `/usr/local/go`.  
3. Add the following environment variables to your `~/.bashrc` file:

```bash
# Go environment setup
export GOROOT="/usr/local/go"
export GOPATH="/home/$USER/go"
export PATH="$PATH:$GOROOT/bin:$GOPATH/bin"
```

4. Reload your shell environment:

```bash
source ~/.bashrc
```

---

## ⚙️ Installing xcaddy

[`xcaddy`](https://github.com/caddyserver/xcaddy) is the official tool used to build custom Caddy binaries with additional or custom modules.

Install `xcaddy` using Go:

```bash
go install github.com/caddyserver/xcaddy/cmd/xcaddy@latest
```

---

## 📦 Installing fpm

[`fpm`](https://github.com/jordansissel/fpm) is a flexible packaging tool used to generate `.deb`, `.rpm`, and other package formats.

Install `fpm` and its dependencies:

```bash
sudo apt update
sudo apt install -y ruby ruby-dev build-essential
sudo gem install --no-document fpm
```

---

## 🏗️ Building Caddy

To build the Caddy Web Server with RFC2136 DNS support, run the following commands:

```bash
cd build
xcaddy build --with github.com/caddy-dns/rfc2136
```

Optionally, you may specify an output file name:

```bash
xcaddy build --with github.com/caddy-dns/rfc2136 --output ./caddy-rfc2136
```

After compilation, the resulting binary will include support for DNS-based certificate issuance using RFC2136.

---

## 🗂️ Package Structure

| Folder | Description |
|--------|--------------|
| `astradev/` | Contains the `systemd` unit file and configuration scripts used to run the Caddy service. |
| `package/`  | Contains `post-install` and `pre-remove` scripts, as well as build automation tools for creating the `.deb` package. |

Use `fpm` to package the custom build into a Debian-compatible `.deb` installer.

---

## 🧪 Usage Example

The following example demonstrates how to configure Caddy to obtain TLS certificates via the **DNS-01 challenge using RFC2136**.  
This assumes your authoritative DNS server supports **dynamic updates via TSIG keys**.

### Example: `/etc/caddy/Caddyfile`

```caddyfile
example.com {
    tls {
        dns rfc2136 {
            # master IP and port of bind master  (ipv4 or ipv6)            
            server "127.0.0.1:53" 
            # keys must have same name
            key_name "tsig-example-com-update-key"
            key_alg "hmac-sha256"
            key "base64encodedTSIGkey=="
        }
    }

    reverse_proxy 127.0.0.1:3000
}

```

### Example: TSIG key (Bind format)

```bash
key "tsig-example-com-update-key" {
    algorithm hmac-sha256;
    secret "base64encodedTSIGkey==";
};
```

### Notes

- Ensure your DNS server allows updates for the relevant zone (e.g., `example.com`) using the specified key.  
- You can verify that DNS TXT records are being updated correctly by checking your DNS server logs.  
- If you manage multiple zones, you can define multiple blocks with their respective credentials.

---

## 📜 License

- **Caddy:** Licensed under the [Apache License, Version 2.0](https://www.apache.org/licenses/LICENSE-2.0)  
- **AstraDev Scripts:** Licensed under the [MIT License](https://opensource.org/licenses/MIT)

---


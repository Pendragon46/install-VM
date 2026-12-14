# install-VM

## New developer environment (Debian/Ubuntu)

Open a terminal and update the package index, then install common development
tools:

```sh
sudo apt update
sudo apt install -y ca-certificates curl git build-essential
```

Confirm the tools are available:

```sh
git --version
curl --version
```

Clone this repository and enter its directory:

```sh
git clone https://github.com/Pendragon46/install-VM.git
cd install-VM
```

Project-specific dependencies and setup commands are not documented yet.

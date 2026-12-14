
#!/usr/bin/env bash
# this script is used to install the environment in  a new Debian or Ubuntu system
set -e

echo "================================"
echo " Installation de l'environnement"
echo "================================"

echo "================================"
echo " Add user as sudo "
echo "================================"

    

# Vérification Debian
if ! command -v apt >/dev/null 2>&1; then
    echo "Ce script nécessite Debian ou Ubuntu."
    exit 1
fi

# Vérification des droits sudo
if ! sudo -v; then
    echo "Impossible d'obtenir les droits sudo."
    exit 1
fi

echo "[1/3] Mise à jour du système..."
sudo apt update
sudo apt upgrade -y

echo "[2/3] Installation des dépendances..."

sudo apt install -y \
    curl wget git \
    vim nano tree htop less \
    unzip zip \
    build-essential \
    openssh-client openssh-server \
    python3 python3-pip python3-venv \
    zsh

echo "[3/3] Configuration terminée !"

echo "Redémarre ton terminal pour appliquer les changements."

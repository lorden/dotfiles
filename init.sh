#!/bin/bash
set -e

echo "Starting Ubuntu configuration setup..."

# Move to the dotfiles directory
cd ~/dotfiles

# Install Ansible if not already installed
if ! command -v ansible &> /dev/null; then
    echo "Installing Ansible..."
    sudo apt update
    sudo apt install -y ansible
fi

echo "Running Ansible playbook..."
ansible-playbook ansible/ubuntu_setup.yml -K

echo "Setup complete!"

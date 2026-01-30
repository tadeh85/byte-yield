#!/bin/bash

ARCH=$(uname -m)

echo "🔍 Checking CPU Architecture..."

if [[ "$ARCH" == "aarch64" || "$ARCH" == "arm64" ]]; then
    echo "⚠️  ARM64 architecture detected ($ARCH)."
    echo "🛠  Installing QEMU x86 emulation binaries..."
    
    # 1. Install dependencies (Optional but good practice)
    if command -v apt-get &> /dev/null; then
        sudo apt-get update
        sudo apt-get install -y qemu-user-static binfmt-support
    fi

    # 2. THE FIX: Use 'tonistiigi/binfmt' which supports ARM native execution
    echo "🐳 Registering QEMU with Docker..."
    docker run --privileged --rm tonistiigi/binfmt --install all
    
    echo "✅ Emulation enabled! You can now run x86 containers on this Pi."

elif [[ "$ARCH" == "x86_64" || "$ARCH" == "amd64" ]]; then
    echo "✅ x86_64 architecture detected."
    echo "ℹ️  Native execution supported. No emulation needed."
else
    echo "❓ Unknown architecture: $ARCH"
fi
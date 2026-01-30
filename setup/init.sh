#!/bin/bash
# Variables
env_folder='./containers/'

echo "🚀 Byte-Yield Setup Initialized..."

# 1. Check if .env exists, if not, copy from example
if [ ! -f "$env_folder".env ]; then
    echo "📄 Creating .env file..."
    cp "$env_folder".env.example "$env_folder".env
else
    echo "ℹ️  .env file already exists. Skipping creation."
fi

# 2. Detect Architecture, set Traffmonetizer Image & Setup Emulation
ARCH=$(uname -m)
TM_IMAGE=""

if [[ "$ARCH" == "aarch64" || "$ARCH" == "arm64" ]]; then
    echo "✅ Detected ARM64 (Raspberry Pi)"
    TM_IMAGE="traffmonetizer/cli_v2:arm64v8"
    chmod +x ./setup/emulation.sh
    ./setup/emulation.sh
else
    echo "✅ Detected x86_64 (Standard PC)"
    TM_IMAGE="traffmonetizer/cli_v2:latest"
fi

# Write the image variable to .env (Update if exists, Append if not)
if grep -q "TRAFFMONETIZER_IMAGE=" "$env_folder".env; then
    # Modify existing line
    if [[ "$OSTYPE" == "darwin"* ]]; then
        sed -i '' "s|^TRAFFMONETIZER_IMAGE=.*|TRAFFMONETIZER_IMAGE=$TM_IMAGE|" "$env_folder".env
    else
        sed -i "s|^TRAFFMONETIZER_IMAGE=.*|TRAFFMONETIZER_IMAGE=$TM_IMAGE|" "$env_folder".env
    fi
else
    # Append to end
    echo "TRAFFMONETIZER_IMAGE=$TM_IMAGE" >> .env
fi
echo "🔧 Configured Traffmonetizer for $ARCH"

# 3. Generate EarnApp UUID (Only if standard placeholder exists)
if grep -q "EARNAPP_UUID=" "$env_folder".env && ! grep -q "sdk-node-" "$env_folder".env; then
    echo "🎲 Generating unique EarnApp UUID..."
    UUID="sdk-node-$(head -c 1024 /dev/urandom | md5sum | tr -d ' -')"
    
    if [[ "$OSTYPE" == "darwin"* ]]; then
        sed -i '' "s|^EARNAPP_UUID=.*|EARNAPP_UUID=$UUID|" "$env_folder".env
    else
        sed -i "s|^EARNAPP_UUID=.*|EARNAPP_UUID=$UUID|" "$env_folder".env
    fi
    echo "✅ UUID Generated: $UUID"
fi

echo "🎉 Setup Complete! Edit your .env file and run: docker compose up -d"
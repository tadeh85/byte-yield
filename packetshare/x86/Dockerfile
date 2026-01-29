# We force the platform to linux/386 to match the 32-bit architecture of the file
FROM --platform=linux/386 debian:stable-slim

# Install certificates and wget
RUN apt-get update && apt-get install -y \
    ca-certificates \
    wget \
    && rm -rf /var/lib/apt/lists/*

# Set the working directory
WORKDIR /app

# Download the Packetshare binary version 1.0.6 for i386
RUN wget -O Packetshare https://www.packetshare.io/file/linux/1.0.6/i386/Packetshare \
    && chmod +x Packetshare

# Set the entrypoint
ENTRYPOINT ["/app/Packetshare"]
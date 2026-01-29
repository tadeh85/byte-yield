# We force the platform to arm/v7 to match the binary you are downloading
# This ensures it works even if your Pi 4 is running a 64-bit OS.
FROM --platform=linux/arm/v7 debian:stable-slim

# Install certificates (for HTTPS) and wget (to download the file)
RUN apt-get update && apt-get install -y \
    ca-certificates \
    wget \
    && rm -rf /var/lib/apt/lists/*

# Set the working directory
WORKDIR /app

# Download the Packetshare binary version 1.0.6 for armv7
# We rename it to 'Packetshare' and make it executable
RUN wget -O Packetshare https://www.packetshare.io/file/linux/1.0.6/armv7/Packetshare \
    && chmod +x Packetshare

# Set the entrypoint.
# Any arguments you pass to "docker run" will be appended to this command.
ENTRYPOINT ["/app/Packetshare"]
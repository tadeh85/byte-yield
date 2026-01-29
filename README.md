<div align="center">

# 🐳 Byte-Yield Cluster
### High-Performance Passive Income Stack for Docker

![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)
![Raspberry Pi](https://img.shields.io/badge/Raspberry%20Pi-C51A4A?style=for-the-badge&logo=Raspberry%20Pi&logoColor=white)
![Status](https://img.shields.io/badge/Status-Stable-success?style=for-the-badge)

<p align="center">
  <a href="#-architecture">Architecture</a> •
  <a href="#-supported-networks">Networks</a> •
  <a href="#-installation">Installation</a> •
  <a href="#-tools--monitoring">Monitoring</a>
</p>

</div>

---

## 📖 Overview

**Byte-Yield** is an enterprise-grade Docker Compose stack designed to monetize unused internet bandwidth and system resources. Unlike scattered scripts or manual setups, Byte-Yield provides a unified, multi-architecture infrastructure that deploys instantly on **Raspberry Pi (ARM64)**, **Linux (x86)**, and **Windows**.

### ✨ Key Features
* **⚡ Multi-Architecture:** Native support for ARM64 and AMD64 with automatic hardware detection.
* **🔒 Security First:** Curated list of networks. **Strictly no MystNodes** (Mysterium) due to [security/legal risks](https://www.reddit.com/r/MysteriumNetwork/comments/1fbg37b/child_porn_distribution_via_mystnodes_confirmed/).
* **🛠 Automated Init:** Includes smart scripts to generate UUIDs and configure environments automatically.
* **📦 Custom Optimized Images:** Includes custom-built, lightweight images for PacketShare and Honeygain Autoclaim where official images fall short.

---

## 📡 Supported Networks

> **Transparency Note:** This project is free and open-source. The links below are referral links, which help support the maintenance of this repository. Using them often grants you a **starting bonus** (e.g., $5 on Honeygain).

| Network Container | Function | Payout Methods |
| :--- | :--- | :--- |
| **[Honeygain](https://tinyurl.com/yh22mked)** | Bandwidth Sharing | PayPal, JMPT (Crypto) |
| **[Pawns.app](https://tinyurl.com/9pmfnyuv)** | Bandwidth & Surveys | PayPal, Bitcoin, Gift Cards |
| **[EarnApp](https://tinyurl.com/4myzvrrd)** | Bandwidth Sharing | PayPal, Amazon Gift Cards |
| **[Traffmonetizer](https://tinyurl.com/4uda9fdr)** | Traffic Monetization | USDT, BTC, Payoneer |
| **[Titan Network](https://tinyurl.com/j79nzm2n)** | Decentralized Cloud (DePIN) | TNT (Crypto) |
| **[Bitping](https://app.bitping.com/dashboard)** | Network Monitoring | Bitcoin (Lightning), DRIP |
| **[Repocket](https://repocket.co/)** | Bandwidth Sharing | PayPal, Wise |
| **[EarnFM](hhttps://tinyurl.com/57hdf9tz)** | Bandwidth Sharing | PayPal, Crypto, Gift Cards |
| **[PacketShare](https://tinyurl.com/nhjmu4u5)** | Bandwidth Sharing | PayPal |

> **⚠️ Service Alert (Jan 29, 2026):** **PacketShare** is currently experiencing significant stability issues and network errors. While the container is included for completeness, you may experience connection failures until the provider resolves their backend issues.
> 
---

## 💾 Architecture

This stack utilizes a directory-based structure to handle different architectures cleanly.

```text
byte-yield/
├── arm/                # ARM64 (Raspberry Pi) configurations
├── x86/                # AMD64 (Standard PC/Server) configurations
├── tools/              # Monitoring & Utilities (Glances, Dozzle)
├── setup/              # Setup scripts
└── compose.yml         # Main entry point
```

**Note**: I utilize a custom Docker image for PacketShare (`tadeh85/packetshare`) to resolve stability issues present in the official image. Source Dockerfiles are included in the repo for those who wish to build locally. [Wiki](https://github.com/tadeh85/byte-yield/wiki/PacketShare-Custom-Image)


### 🚫 A Note on MystNodes (Mysterium)
You will notice **MystNodes is explicitly excluded** from this repository. 
While popular, recent reports have highlighted significant legal and ethical risks regarding the traffic allowed on their network. 
* **Reason:** [Reports of Child Exploitation Material (CSAM) distribution via MystNodes exit nodes.](https://www.reddit.com/r/MysteriumNetwork/comments/1fbg37b/child_porn_distribution_via_mystnodes_confirmed/?share_id=DvsX2fhpSmhlOUCFj79ZU&utm_medium=ios_app&utm_name=ioscss&utm_source=share&utm_term=1)
* **Policy:** For the safety of the host (you), this container is not included.


---

## 🚀 Getting Started

### Prerequisites
* [Docker](https://docs.docker.com/get-docker/) installed.
* [Docker Compose](https://docs.docker.com/compose/install/) installed.

### ⚡ Quick Setup (Optional)
If you are on a fresh Linux / Raspberry Pi install, I have included a helper script to automatically install Docker and move it to `/opt`.

```bash
# Make the script executable and run it
chmod +x ./setup/docker.sh
./setup/docker.sh
```

### 1. Installation

Clone this repository:
```bash
git clone https://github.com/tadeh85/byte-yield.git
cd byte-yield
```

### 2. Configuration

**For ARM**:
1. Copy the example environment file:
    ```bash
    cd arm
    cp .env.example .env
    ```

2. Edit the `.env` file with your specific credentials:
    ```bash
    nano .env
    ```
    _You will need to register for each service separately to get your Tokens/UUIDs._

3. Running the Containers
    ```bash
    docker compose up -d
    ```

**For PC / Server (x86_64) or Windows**:
1. Copy the example environment file:
    ```bash
    cd x86
    cp .env.example .env
    ```

2. Edit the `.env` file with your specific credentials:
    ```bash
    nano .env
    ```
    _You will need to register for each service separately to get your Tokens/UUIDs._

3. Running the Containers
    ```bash
    docker compose up -d
    ```

<u>**Note for Windows Users**</u>
If you are running *Docker Desktop on Windows*, simply use the standard compose.yml in the x86 folder. Ensure your WSL2 backend is running correctly.

---
## 📊 Optional: Tools & Monitoring

I have included a `tools` folder containing a separate Compose file for useful utilities:

* **Honeygain Autoclaim**: Automatically claims the daily "lucky pot" credits.

* **Dozzle**: A real-time log viewer for your containers (view logs in your browser).

* **Glances**: A web-based system monitor to check CPU/RAM usage.

To run these tools:
```bash
cd tools
docker compose up -d
```

_Dozzle will be available at http://localhost:8080 and Glances at http://localhost:61208_

---

## ⚙️ Advanced Configuration
### Wiki

For detailed configuration guides on specific applications, please refer to the [Project Wiki](https://github.com/tadeh85/byte-yield/wiki).

### Building PacketShare Locally

If you prefer not to use the pre-built `tadeh85/packetshare` image, you can build it from source:

```bash
# For x86 systems
docker build -t local/packetshare ./x86/packetshare/

# For ARM systems
docker build -t local/packetshare ./arm/packetshare/
```

_Update your `docker-compose.yml` to use image: `local/packetshare`._

---

## ⚠️ Disclaimer

This software is provided "as is", without warranty of any kind.

* ISP Terms: Ensure your Internet Service Provider (ISP) permits bandwidth sharing.

* Liability: The author is not responsible for any account bans, network usage overages, or ISP disputes resulting from the use of this stack.

<div align="center">

[🐛 Report a Bug](https://www.google.com/search?q=https://github.com/tadeh85/byte-yield/issues) • [⭐ Star this Repo](https://github.com/tadeh85/byte-yield)

</div>
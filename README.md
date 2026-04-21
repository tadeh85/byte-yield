<div align="center">

# 🐳 Byte-Yield Cluster
### High-Performance Passive Income Stack for Docker

![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![Status](https://img.shields.io/badge/Status-Stable-success?style=for-the-badge)
![Tested On](https://img.shields.io/badge/Tested_On-Raspberry_Pi_4-C51A4A?style=for-the-badge&logo=Raspberry%20Pi&logoColor=white)
![Tested On](https://img.shields.io/badge/Tested_On-Linux_(x86)-FCC624?style=for-the-badge&logo=linux&logoColor=black)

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

## 💾 Architecture

This stack utilizes a clean, modular structure to organize services and scripts.

```text
byte-yield/
├── containers/             # Docker Compose files
│   ├── network.yml         # Main stack (Honeygain, Pawns, EarnApp, etc.)
│   ├── extensions.yml      # Browser Node stack (Chromium for Titan, Kaisar, etc.)
│   └── .env.example        # Template for environment variables
├── packetshare/            # Custom Build Contexts
│   ├── arm/                # Dockerfile for Raspberry Pi/ARM
│   └── x86/                # Dockerfile for Standard PC/AMD64
├── setup/                  # Automation Scripts
│   ├── docker.sh           # Installs Docker engine & Compose
│   └── init.sh             # Generates env vars, detects CPU, sets up UUIDs
```

**Note**: I utilize a custom Docker image for PacketShare (`tadeh85/packetshare`) to resolve stability issues present in the official image. Source Dockerfiles are included in the repo for those who wish to build locally. [Wiki](https://github.com/tadeh85/byte-yield/wiki/PacketShare-Custom-Image)

---

## 📡 Supported Networks

> **Transparency Note:** This project is free and open-source. The links below are referral links, which help support the maintenance of this repository. Using them often grants you a **starting bonus** (e.g., $5 on Honeygain).

### 🐳 Main Containers (`network.yml`)

| Network Container | Function | Payout Methods |
| :--- | :--- | :--- |
| **[Honeygain](https://tinyurl.com/yh22mked)** | Bandwidth Sharing | PayPal, JMPT (Crypto) |
| **[Pawns.app](https://tinyurl.com/9pmfnyuv)** | Bandwidth & Surveys | PayPal, Bitcoin, Gift Cards |
| ~~**[EarnApp](https://tinyurl.com/4myzvrrd)**~~ | ~~Bandwidth Sharing~~ | ~~PayPal, Amazon Gift Cards~~ |
| **[Traffmonetizer](https://tinyurl.com/4uda9fdr)** | Traffic Monetization | USDT, BTC, Payoneer |
| **[Bitping](https://app.bitping.com/dashboard)** | Network Monitoring | Bitcoin (Lightning), DRIP |
| **[Repocket](https://repocket.co/)** | Bandwidth Sharing | PayPal, Wise |
| **[EarnFM](https://tinyurl.com/57hdf9tz)** | Bandwidth Sharing | Crypto |
| **[Antgain](https://tinyurl.com/kf65ck4h)** | Bandwidth Sharing | PayPal, Crypto, Gift Cards |
| **[PacketShare](https://tinyurl.com/nhjmu4u5)** ⚠️| Bandwidth Sharing | PayPal |

> **⚠️ Service Alert (Jan 29, 2026):** **PacketShare** is currently experiencing significant stability issues and network errors. While the container is included for completeness, you may experience connection failures until the provider resolves their backend issues.
>

> **⏸️ Temporary Suspension (Apr 5, 2026): EarnApp Linux Version Disabled**
>
> We have temporarily disabled Earnapp Linux connections to our servers. During this time, users with our Linux version installed will be unable to connect and will not see earnings from those devices. We currently do not have an estimated timeline for restoration and will notify you once the connection has been reestablished.
>
> *— Earnapp team. Thank you for your patience.*

### 🚫 A Note on MystNodes (Mysterium)
You will notice **MystNodes is explicitly excluded** from this repository. 
While popular, recent reports have highlighted significant legal and ethical risks regarding the traffic allowed on their network. 
* **Reason:** [Reports of Child Exploitation Material (CSAM) distribution via MystNodes exit nodes.](https://www.reddit.com/r/MysteriumNetwork/comments/1fbg37b/child_porn_distribution_via_mystnodes_confirmed/?share_id=DvsX2fhpSmhlOUCFj79ZU&utm_medium=ios_app&utm_name=ioscss&utm_source=share&utm_term=1)
* **Policy:** For the safety of the host (you), this container is not included.
---

### 🌐 Browser-Based Nodes (`extensions.yml`)

Some newer DePIN networks only run as **Browser Extensions**. To run these in a headless Docker environment (like a VPS or Raspberry Pi), we use a **Chromium** container with a web-accessible GUI.

| Extension | Function | Link |
| :--- | :--- | :--- |
| **[Titan Network](https://tinyurl.com/j79nzm2n)** | Bandwidth/Compute | [Install Extension](https://edge.titannet.io/) |
| ~~[**Kaisar Network**](https://tinyurl.com/2rz5red7)~~ | ~~Decentralized AI Compute~~ | ~~[Install Extension](https://zero.kaisar.io/)~~ |
| [**Bless Network**](https://tinyurl.com/muz5yj3v) | Bandwidth Sharing | [Install Extension](https://bless.network/) |

> **🚨 Security Warning: Kaisar Network Removed**
> Kaisar Network has been removed from this stack due to reported security concerns. According to a [post by the Kaisar Network team](https://x.com/KaisarNetwork/status/2033477460403400781), and comments from the community, at least one user reported losing **2 ETH**. Until this situation is clarified, we strongly advise against running this node.

> **Setup:** These run inside the `chrome` container listed below. You must open the browser GUI (http://your-ip:5800) and install them manually.

---

## 🚀 Installation

1. Prerequisites

If you are on a fresh Linux / Raspberry Pi install, use our helper script to install Docker and prepare the directory:
```bash
chmod +x ./setup/docker.sh
./setup/docker.sh
```

2. Setup & Configuration

Clone the repository and run the initialization script. This script will **detect your CPU architecture (ARM vs x86)** and **generate necessary UUIDs for you**.

```bash
git clone [https://github.com/tadeh85/byte-yield.git](https://github.com/tadeh85/byte-yield.git)
cd byte-yield

# Run the magic setup script
chmod +x ./setup/init.sh
./setup/init.sh
```

3. Edit Credentials

Open the generated environment file and fill in your emails, tokens, and passwords.

```bash
nano .env
```

4. Deploy

To run the **Main Network Stack:**
```bash
docker compose -f containers/network.yml up -d
```

To run the **Browser Extension Stack:**

```bash
docker compose -f containers/extensions.yml up -d
```
_Access the Browser GUI at `http://your-ip:5800` to install extensions._

---
## 📊 Optional: Tools & Monitoring

I have included a `tools` folder containing a separate Compose file for useful utilities:

![dashboard](./images/dashboard.png)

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

[🐛 Report a Bug](https://github.com/tadeh85/byte-yield/issues) • [⭐ Star this Repo](https://github.com/tadeh85/byte-yield)

</div>
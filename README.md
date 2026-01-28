# 💸 Passive Income & Bandwidth Sharing Docker Cluster

> **✅ Status: UPDATED & TESTED as of January 28, 2026**

A complete Docker Compose setup to run multiple passive income and bandwidth sharing applications simultaneously. This setup is designed to be lightweight and compatible with **Raspberry Pi (ARM)**, **Linux (x86)**, and **Windows (Docker Desktop)**.

---

### 🤝 Support & Bonuses
**Transparency Note:** The links in the table below are **referral links**. 
Using them helps support the maintenance of this repository at no extra cost to you. In many cases, using a referral link **gives you a starting bonus** (e.g., $5 starter gift on Honeygain) that you wouldn't get signing up directly. It is a win-win for both of us!

## 📋 Supported Applications

| Application | Description | Payment Methods |
| :--- | :--- | :--- |
| **[Honeygain](https://join.honeygain.com/ALEDM1C292)** | Shares unused internet bandwidth. | PayPal, JMPT (Crypto) |
| **[Pawns.app](https://pawns.app/?r=tadeh)** | Share bandwidth and complete surveys. | PayPal, Bitcoin, Gift Cards |
| **[EarnApp](https://earnapp.com/i/bzhXxJSk)** | Automated bandwidth sharing. | PayPal, Amazon Gift Cards |
| **[Traffmonetizer](https://traffmonetizer.com/?aff=1689105)** | Sells unused traffic to marketing agencies. | USDT, Bitcoin, Payoneer, WebMoney |
| **[Bitping](https://app.bitping.com/dashboard)** | Network monitoring and uptime testing node. | Bitcoin (Lightning Network), DRIP |
| **Repocket** | Share internet connection. | PayPal, Wise |
| **[EarnFM](https://earn.fm/ref/ALEJ2HHU)** | Passive income for internet sharing. | PayPal, Crypto, Gift Cards |
| **[PacketShare](https://www.packetshare.io?code=8CC082B7E277301C)** | Bandwidth sharing network. | PayPal, Honeygain Credits |

### 🚫 A Note on MystNodes (Mysterium)
You will notice **MystNodes is explicitly excluded** from this repository. 
While popular, recent reports have highlighted significant legal and ethical risks regarding the traffic allowed on their network. 
* **Reason:** [Reports of Child Exploitation Material (CSAM) distribution via MystNodes exit nodes.](https://www.reddit.com/r/MysteriumNetwork/comments/1fbg37b/child_porn_distribution_via_mystnodes_confirmed/?share_id=DvsX2fhpSmhlOUCFj79ZU&utm_medium=ios_app&utm_name=ioscss&utm_source=share&utm_term=1)
* **Policy:** For the safety of the host (you), this container is not included.

---

> **NOTE: I wrote a small [wiki](https://github.com/tadeh85/byte-yield/wiki) to help configure the apps.**

---

## 🛠 PacketShare Custom Image
**Why am I using a custom image for PacketShare?**
The official PacketShare Docker image is currently broken/unstable on certain architectures. To ensure stability, I have built a multi-arch image (`tadeh85/packetshare`) that fixes these issues and works on both x86 and ARM. I will try to keep this updated.

**"I don't trust your image, I want to build it myself"**
Totally understandable! I have left the `Dockerfile` inside the source folders. You can build it locally using this command:

```bash
# For x86
docker build -t local/packetshare ./x86/packetshare/

# For ARM
docker build -t local/packetshare ./arm/packetshare/
```

_After building, simply change `image: tadeh85/packetshare:latest` to image: `local/packetshare` in your docker-compose.yml file._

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

## ⚠️ Disclaimer
Running these applications involves sharing your internet bandwidth with third parties.

-  Always check your ISP's Terms of Service.

- Use at your own risk.

- The author is not responsible for any account bans or network issues.
# Wi-Fi Controlled Traffic Light (Pine64 Ox64) 🚦

An embedded IoT project running on a **RISC-V Pine64 Ox64** board. The system hosts a lightweight web server to control RGB LEDs (Traffic Light simulation) remotely via Wi-Fi.

The OS was built from scratch using **Buildroot**, utilizing a custom RootFS overlay for configuration and automation.

## 🛠 Tech Stack
- **Hardware:** Pine64 Ox64 (RISC-V Architecture)
- **OS Build System:** Buildroot
- **Web Server:** BusyBox httpd
- **Connectivity:** Dropbear SSH, wpa_supplicant
- **Languages:** Shell Scripting (Bash), HTML

## 📂 Repository Structure

### `rootfs_overlay/`
This directory contains the custom file system overlay injected into the Buildroot image during compilation.

- **`etc/init.d/S90wifi`**: Custom init script developed to automate Wi-Fi connection on boot using configs from the SD card.
- **`etc/init.d/S50dropbear`**: SSH server configuration for remote debugging.
- **`www/cgi-bin/`**: Backend scripts (red.sh, green.sh) interacting with Linux Sysfs to control GPIOs.
- **`www/html/`**: The frontend web interface for the traffic light controller.

## 🚀 Key Features
1.  **Auto-Connect:** System scans for `wifi.conf` on the SD card partition and connects automatically on boot.
2.  **Web Control:** A lightweight httpd server handles CGI requests to switch LED states in real-time.
3.  **Optimization:** Stripped-down Linux kernel and rootfs to fit the limited constraints of the Ox64 board.

## 🔧 How to Build
1.  Clone Buildroot.
2.  Apply the `configs/ox64_defconfig`.
3.  Point the `BR2_ROOTFS_OVERLAY` variable to the `rootfs_overlay/` folder in this repo.
4.  Run `make`.

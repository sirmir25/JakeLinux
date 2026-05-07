# JakeLinux

Arch-based pentesting distribution. GNOME dark. No bloat. Built on BlackArch.

## What's Included

**Desktop:** GNOME Shell + GDM, dark theme, autologin as `jake`

**Pentesting stack:**
- Network: nmap, masscan, netcat, wireshark, tcpdump, ettercap
- Web: sqlmap, nikto, gobuster, ffuf
- Passwords: hashcat, john, hydra
- Exploitation: metasploit, exploitdb
- Wireless: aircrack-ng, kismet
- RE/binary: radare2, ghidra, binwalk
- AD/post-ex: impacket, responder, crackmapexec
- OSINT: theharvester

## Getting the ISO

Every push to `main` triggers a GitHub Actions build.

1. Go to **Actions** tab
2. Click the latest **Build JakeLinux ISO** run
3. Download `jakelinux-iso` artifact

## Building Locally (on Arch Linux)

```bash
sudo pacman -S archiso
git clone https://github.com/YOUR_USERNAME/JakeLinux.git
cd JakeLinux
sudo mkarchiso -v -w /tmp/jake-work -o /tmp/jake-out .
```

## Flashing to USB

```bash
# Linux
sudo dd if=jakelinux-*.iso of=/dev/sdX bs=4M status=progress oflag=sync

# macOS
diskutil unmountDisk /dev/diskN
sudo dd if=jakelinux-*.iso of=/dev/rdiskN bs=4m
```

Ventoy is also supported — copy the ISO directly to your Ventoy drive.

## First Boot

GDM autologins as `jake`. Open GNOME Terminal and go.

To install to disk: use `archinstall` or follow the [Arch Installation Guide](https://wiki.archlinux.org/title/Installation_guide).

BD-Prochot

A lightweight systemd solution for Intel laptops (such as the ASUS Zenbook UX31A/UX32A) where a faulty sensor or Embedded Controller (EC) latches BD PROCHOT on, locking the CPU to its lowest frequency (~800 MHz) under load.
This single systemd service clears bit 0 of MSR 0x1FC (MSR_POWER_CTL) across all CPU cores both at boot and after waking from suspend/hibernate, while keeping the CPU's own internal thermal protection (PROCHOT#) active.

Prerequisites

Install msr-tools on your distribution:
• Fedora / RHEL:bash
sudo dnf install -y msr-tools
Use code with caution.
• Debian / Ubuntu:bash
sudo apt install -y msr-tools
Use code with caution.
Note: If Secure Boot is enabled, the Linux kernel's lockdown mode may block wrmsr (Operation not permitted). Disable Secure Boot in BIOS/UEFI if needed.

Installation

1. Copy bdprochot.service to /etc/systemd/system/:bash
sudo cp -v bdprochot.service /etc/systemd/system/
Use code with caution.
2. Reload systemd, enable, and start the service:bash
sudo systemctl daemon-reload
sudo systemctl enable --now bdprochot.service
Use code with caution.

Verification

Check that the register (14004d) has been applied across all CPU threads:
bash
sudo rdmsr -a 0x1FC
Use code with caution.

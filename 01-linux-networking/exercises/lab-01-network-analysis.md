# Lab 01 - Linux Networking & Infrastructure Diagnostics

## 1. Objective

The objective of this lab is to investigate a Linux system's network configuration and perform basic infrastructure diagnostics using native Linux tools and Bash scripting.

The lab covers network interfaces, IP addressing, routing, DNS, listening ports, connectivity and firewall configuration.

## 2. Environment

- Operating System: Ubuntu 26.04 LTS
- Kernel: Linux 7.0
- Shell: Bash / Zsh
- Tools: ip, ss, ping, curl, systemctl, nftables, iptables

## 3. Network Interfaces

Command:

    ip -br addr

Findings:

- Wireless interface: UP
- Ethernet interface: DOWN (no physical carrier)
- Loopback interface: UP
- Virtual bridge: virbr0, currently inactive

The virtual bridge is associated with the libvirt virtualization environment.

## 4. IP Addressing and Routing

Commands:

    ip addr
    ip route

Findings:

- Wireless network configured with a private IPv4 /24 subnet.
- Default gateway configured.
- Connected network route correctly installed.
- Virtual network configured for libvirt.

A /24 subnet provides 256 total IPv4 addresses, including network and broadcast addresses.

## 5. DNS Configuration

Command:

    resolvectl status

Findings:

- DNS resolution is managed through systemd-resolved.
- DNS servers are configured on the wireless interface.
- The system uses the local systemd-resolved stub resolver.

## 6. Listening Ports

Command:

    ss -tulpn

Relevant services identified:

| Service | Port | Purpose |
|---|---:|---|
| SSH | TCP 22 | Remote administration |
| XRDP | TCP 3389 | Remote desktop |
| DNS | TCP/UDP 53 | Name resolution |
| CUPS | TCP 631 | Printing service |

Other local and application-specific sockets were also observed.

## 7. Connectivity Tests

### ICMP

Command:

    ping -c 4 1.1.1.1

Result:

- 4 packets transmitted.
- 4 packets received.
- 0% packet loss.

IP connectivity successfully verified.

### HTTPS

Command:

    curl -sS -I --connect-timeout 5 https://aws.amazon.com

Result:

- HTTP/2 200 response.
- HTTPS connectivity successfully verified.

## 8. Firewall Analysis

Commands:

    sudo ufw status verbose
    sudo nft list ruleset
    sudo iptables -S

Findings:

- UFW is installed but inactive.
- The default IPv4 INPUT, OUTPUT and FORWARD policies are ACCEPT.
- Existing nftables/iptables rules are primarily associated with libvirt.
- Libvirt defines dedicated chains for virtual network traffic.
- NAT masquerading is configured for the libvirt virtual subnet.

Security consideration:

The permissive INPUT policy means that the host does not have a general default-deny inbound policy in the inspected IPv4 ruleset.

This does not establish Internet exposure by itself. Router configuration, upstream filtering and other network controls must also be considered.

No firewall rules were modified during this lab.

## 9. Services Analysis

Command:

    systemctl is-enabled ssh xrdp

Findings:

- SSH is enabled at boot.
- XRDP is enabled at boot.
- Both services were previously verified as active and listening.

Security consideration:

Remote administration services should be restricted to trusted networks and protected by appropriate authentication and firewall policies.

## 10. Conclusions

The Linux system has working network connectivity, DNS resolution and HTTPS access.

The diagnostic process identified:

- Active wireless connectivity.
- A configured default gateway.
- Working DNS resolution.
- Active SSH and XRDP listeners.
- A libvirt virtual networking configuration.
- An inactive UFW firewall and permissive default IPv4 policies.

This lab demonstrates practical Linux infrastructure troubleshooting and basic network security assessment.

## 11. Skills Practiced

- Linux system administration
- Network troubleshooting
- TCP/IP fundamentals
- DNS diagnostics
- Routing analysis
- Socket and port inspection
- Firewall inspection
- Bash scripting
- Infrastructure documentation

# Domain Blocker Script

This repository contains a simple Bash script that automates the process of blocking a specific domain by using `iptables`, the Linux firewall. The script takes a domain name as a command-line argument, resolves it to its corresponding IP address, and then applies a firewall rule to block all incoming and outgoing traffic to and from that IP.

## Features

-   **Domain Resolution:** Automatically resolves a domain name to its IP address using `dig`.
-   **Automated Rule Creation:** Creates `iptables` rules to block traffic in both the `INPUT` and `OUTPUT` chains.
-   **Verification & Cleanup Instructions:** Provides clear instructions on how to verify the block and how to remove the rules.

## Prerequisites

-   A Linux environment with Bash.
-   `iptables` installed (usually pre-installed on most Linux distributions).
-   `dig` or `host` for DNS resolution (part of the `dnsutils` package on Debian/Ubuntu or `bind-utils` on Red Hat/CentOS).
-   Root privileges (`sudo`) to modify firewall rules.

## Usage

1.  **Clone the repository:**
    ```bash
    git clone [https://github.com/ziad/domain_block_script.git](https://github.com/ziad/domain_block_script.git)
    cd domain_block_script
    ```

2.  **Make the script executable:**
    ```bash
    chmod +x block_domain.sh
    ```

3.  **Run the script with a domain name:**
    The script must be run with `sudo` to have the necessary permissions to modify the firewall.
    ```bash
    sudo ./block_domain.sh example.com
    ```
    Replace `example.com` with the domain you wish to block.

## Verification

To verify that the rules were successfully applied and the domain is blocked, you can use the following commands:

-   **Check the `iptables` rules:**
    ```bash
    sudo iptables -L -n -v
    ```
    You should see `DROP` rules for the resolved IP address in both the `INPUT` and `OUTPUT` chains.

-   **Ping the domain:**
    ```bash
    ping example.com
    ```
    The `ping` command should fail with a "request timeout" or "100% packet loss," confirming the block is in place.

## Cleanup

To remove the firewall rules and unblock the domain, use the following commands. You will need to know the IP address that was blocked. The script's output provides the exact commands for this purpose.

```bash
sudo iptables -D INPUT -s <IP_ADDRESS> -j DROP
sudo iptables -D OUTPUT -d <IP_ADDRESS> -j DROP
````

*Replace `<IP_ADDRESS>` with the IP that was blocked.*

If you need to flush all `iptables` rules, use the `-F` flag (use with caution):

```bash
sudo iptables -F
```


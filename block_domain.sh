#!/bin/bash

# --- Function to display usage information ---
show_usage() {
  echo "Usage: sudo $0 <domain_name>"
  echo "Example: sudo $0 google.com"
  exit 1
}

# --- Check if the script is run with root privileges ---
if [[ $EUID -ne 0 ]]; then
   echo "This script must be run as root."
   show_usage
fi

# --- Check if a domain name is provided as an argument ---
if [ -z "$1" ]; then
  echo "Error: No domain name provided."
  show_usage
fi

# --- Main logic ---
DOMAIN="$1"

# Resolve the domain name to an IP address using `dig`.
# The output is parsed to extract only the IP address.
echo "Resolving domain: $DOMAIN..."
IP_ADDRESS=$(dig +short "$DOMAIN" | grep '^[0-9]' | head -n 1)

# Check if an IP address was successfully resolved
if [ -z "$IP_ADDRESS" ]; then
  echo "Error: Could not resolve IP address for $DOMAIN."
  exit 1
fi

echo "Domain '$DOMAIN' resolved to IP: $IP_ADDRESS"

# Create iptables rules to block all incoming and outgoing traffic
# to/from the resolved IP address.
echo "Creating iptables rules to block traffic to/from $IP_ADDRESS..."

# Block incoming traffic from the IP address
iptables -A INPUT -s "$IP_ADDRESS" -j DROP

# Block outgoing traffic to the IP address
iptables -A OUTPUT -d "$IP_ADDRESS" -j DROP

# --- Verification ---
# List the iptables rules to show the new rule
echo ""
echo "New iptables rules have been added. Use the following command to verify:"
echo "sudo iptables -L -n -v"

echo ""
echo "To verify the block, try to ping the domain or IP address. It should fail."
echo "You can remove the rules with:"
echo "sudo iptables -D INPUT -s $IP_ADDRESS -j DROP"
echo "sudo iptables -D OUTPUT -d $IP_ADDRESS -j DROP"

echo ""
echo "Script finished successfully."


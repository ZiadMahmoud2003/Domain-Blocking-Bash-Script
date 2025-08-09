# Domain-Blocking-Bash-Script
he purpose of this Bash script,named block_domain.sh,is to automate the process of blocking a specific domain by using iptables,the Linux firewall.The script takes a domain name as a command-line argument,resolves it to its corresponding IP address,and then adds two DROP rules to the firewall to block all traffic to and from that IP.

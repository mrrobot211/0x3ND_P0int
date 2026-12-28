# 0x3ND_P0int

A Basic Bash script that automates a basic system admin Firewall Traffic Control & Perimeter Hardening. It automates some firewalld configurations on RedHat / Debian Based Systems using firewall-cmd utility. It also Simulates this configurations as it is a Linux Web Server.



## Features

- **Check firewalld and remove conflicts**: Check if package is installed and active and removes any other packages to avoid conflicts.
- **Validation**: Validate the task execution.
- **Cross-Distributions**: Added Another file for Debian Based Systems.

## Requirements

- A Linux Based System
- Bash

| Package       | Provides                                   |
|---------------|--------------------------------------------|
| `firewalld`         |     Linux built-in firewall          |


Most of these come preinstalled on Linux-based systems mostly Redhat; 

## Installation

Clone the repository:

```bash
git clone https://codeberg.org/0xSepi0l/0x3ND_P0int
cd 0x3ND_P0int
```


Make the script executable:

```bash
sudo chmod +x endpoint.sh
```

## Usage

```bash
./endpoint.sh
```

The script shows a welcome message, clears the screen, then starts the firewalld execution and configuration. Press enter after the blank screen to restore your session.

Note: For better interaction start it with sudo ./endpoint.sh



## License

Checkout LICENSE.md file

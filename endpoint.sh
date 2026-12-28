#!/bin/bash

Start(){
	echo "Starting Script...."
	sleep 1.5
	echo "Checking firewalld package..."
	sleep 2
	if command -v firewalld > /dev/null; then
		echo "firewalld is installed!"
	elif command -v ufw > /dev/null; then
		echo "Uninstalling ufw to avoid conflicts..."
		sudo dnf purge ufw
		sleep 2
	else
		echo "firewalld not found. Installing..."
		sleep 2
		sudo dnf install firewalld -y > /dev/null
	fi
	echo "Checking Service Status..."
	sleep 2
	if systemctl status firewalld | grep "inactive"; then
		echo "firewalld is not active. Starting and Enabling firewalld..."
		sudo systemctl start firewalld
		sudo systemctl enable firewalld
		sleep 2
	else
		echo "firewalld is up and running!"
		sleep 1
	fi
}
Audit(){
	echo "Displaying all pre-configured Zones..."
	sleep 2
	sudo firewall-cmd --get-zones
	read -p "Enter 1 to Identify the active zones: " in
	if [ "$in" -eq 1  ]; then
		echo "Fetching Info...."
		sleep 2
		sudo firewall-cmd --get-zone-of-interface=wlo1
		sleep 1.5
	else
		echo "Wrong Input! Exiting...."
		exit 2
		sleep 2
	fi
	echo "Listing Active zones for default interface configuration..."
	sudo firewall-cmd --zone=$(sudo firewall-cmd --get-zone-of-interface=wlo1) --list-all
	sleep 2
	read -p "Enter 1 to Continue: " in
	if [ "$in" -eq 1 ]; then
		echo "Redirecting..."
		sleep 2
	else
		echo "Wrong Input! Exiting..."
		sleep 2
		exit 2
	fi
}
Ingress(){
	echo "Starting Initial Configuration...."
	sleep 2
	sudo firewall-cmd --add-service=http
	echo "Allowed Ingress traffic for the http service in FedoraWorkstation Zone..."
	sleep 1
	echo "Verifying..."
	sleep 2
	sudo firewall-cmd --zone=$(sudo firewall-cmd --get-zone-of-interface=wlo1) --list-all
	read -p "Enter 1 to Continue: " in
        if [ "$in" -eq 1 ]; then
                echo "Redirecting..."
                sleep 2
        else
                echo "Wrong Input! Exiting..."
                sleep 2
                exit 2
        fi
}
Port(){
	echo "Starting Inbound Explicit traffic on 8080..."
	sleep 2
	sudo firewall-cmd --zone=FedoraWorkstation --add-port=8080/tcp
	echo "Verifying..."
	sleep 1.5
	sudo firewall-cmd --zone=$(sudo firewall-cmd --get-zone-of-interface=wlo1) --list-all
	read -p "Enter 1 to Continue: " in
	if [ "$in" -eq 1 ]; then
                echo "Redirecting..."
                sleep 2
        else
                echo "Wrong Input! Exiting..."
                sleep 2
                exit 2
        fi

}
Modify(){
	echo "Applying http service remove from default zone..."
	sudo firewall-cmd --zone=FedoraWorkstation --remove-service=http
	sleep 2
	echo "Verifying..."
	sleep 1.5
	sudo firewall-cmd --zone=$(sudo firewall-cmd --get-zone-of-interface=wlo1) --list-all
	read -p "Enter 1 to Continue: " in
        if [ "$in" -eq 1 ]; then
                echo "Redirecting..."
                sleep 2
        else
                echo "Wrong Input! Exiting..."
                sleep 2
                exit 2
        fi

}
Premanent(){
	echo "Applying http Service Premanently..."
	sleep 2
	sudo firewall-cmd --zone=FedoraWorkstation --add-service=http --permanent
	echo "Policy Applied Successfully! Reloading..."
	sleep 1.5
	sudo firewall-cmd --reload
	echo "Verfying http is still active.."
	sudo firewall-cmd --zone=$(sudo firewall-cmd --get-zone-of-interface=wlo1) --list-all
	sleep 1.5
	if sudo firewall-cmd --zone=$(sudo firewall-cmd --get-zone-of-interface=wlo1) --query-service=http >/dev/null; then
		echo "Success!"
	else
		echo "Policy Failed to be applied :( "
		sleep 1
	fi
}
RedHat(){

	echo "RedHat Configuration..."
	sleep 2
	sudo firewall-cmd --zone=FedoraWorkstation --add-service=https
	echo "Configuration Applied. Checking..."
	sleep 2
	sudo firewall-cmd --zone=$(sudo firewall-cmd --get-zone-of-interface=wlo1) --list-all
	echo "All set! Thanks for using 0x3ND_P0int!"
}

Start
clear
Audit
clear
Ingress
clear
Port
clear
Modify
clear
Premanent
clear
RedHat

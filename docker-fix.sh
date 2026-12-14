#!/bin/bash

echo " -----------------Fixing Your issue--------------- "

echo ""


docker_fix() {

	sudo usermod -aG docker jenkins
	sudo systemctl restart jenkins
	sudo -u jenkins docker ps 
}

if ! docker_fix; then 

	echo " Plzz install docker properly"
	exit 1
fi

echo ""

echo " Checking whether docker images is working or not "
echo "" 

docker images


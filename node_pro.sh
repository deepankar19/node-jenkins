#!/bin/bash
# Install packages
sudo apt update
sudo apt install git nodejs npm wine64

# create the needed folders
mkdir ntfy-desktop && cd ntfy-desktop/

# clone repo
git clone https://github.com/aetherinox/ntfy-desktop.git .

# install npm packages
npm install
npm install -g electron-packager

# set wine symlink
sudo ln -s /usr/bin/wine /usr/bin/wine64

# change permissions
sudo chmod +x build.sh

# build ntfy
./build.sh

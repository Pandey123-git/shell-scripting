#!/bin/bash

: << 'COMMENT'
* running sudo apt dist-upgrade do:
  1. Fetches Dependencies : checks if updated packages require new libraries, then it fetches it for them.
  2. Resolve Conflicts : if an updated package conflicts with an older, obsolete package, it deletes it and resolves it.
  3. Upgrade the Kernel : since new linux kernels require new packages then it removes old-one and replaces with required one,
                          with the help of apt-get.
* sudo apt full-upgrade is the modern equivalent to sudo apt dist-upgrade.

* grep -q "pattern" file.txt : this searches for pattern in file and on first match exits with status code 0, this works using -q flag.
* || ( or ) forces any condition to be true, && ( and ) both conditions to be true
COMMENT

release_file=/etc/os-release

if grep -q "Arch" $release_file
then
    # The host is based on Arch, run the pacman update command
    sudo pacman -Syu
fi

# the problem here is that what if instead of ubuntu system its debain, than we need to re-write the same code for debian.
# if grep -q "Ubuntu" $release_file     # for us this works 
if grep -q "Debian" $release_file || grep -q "Ubuntu" $release_file      # solution for problem
then
    # The host is based on debian or ubuntu
    # Run the apt version of the command
    sudo apt update
    sudo apt dist-upgrade
fi



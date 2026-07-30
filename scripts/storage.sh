#!/bin/bash

: << 'COMMENT'
NOTE : file extensions are not required in linux system at all, it only for user not system.

* for official documentation read -> FHS.
* according to the vedio author scripts generally store in /usr/local/bin/ directory.
* sudo mv update.sh /usr/local/bin/update : update.sh moved inside the bin folder with name update only.
* now directly typing 'update' in terminal runs this script, working similar to running commands.

* what if the required /usr/local/bin directory doesnt exists, then we can create one :
  export PATH=/usr/local/bin:$PATH -> this adds /usr/local/bin directory.
COMMENT

package=/etc/os-release

if grep -q "Ubuntu" $package || grep -q "Debian" $package; then
    sudo apt update
    sudo apt dist-upgrade
fi


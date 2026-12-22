#!/bin/bash
#
# Authors:
#   Bogdan Migunov <bogdanmigunov@yandex.ru>
#
# Description:
#   Functions to use in context of apt initial setup.




APT_KEYS_LIST_PATH=$(dirname "$0")"/../data/deb/apt/keys.list"
KEYRINGS_DIR="/etc/apt/keyrings"


function apt_keys_add()
{
    echo "${FUNCNAME}()" | systemd-cat -p debug -t $0
    echo "Adding apt keys from given list..."

    while read -a KEY; do
        echo "Fetching repository signing keys..."

        if [ "${KEY[1]}" = "-" ]; then
            sudo wget --no-check-certificate --content-disposition -P \
                      "${KEYRINGS_DIR}" "${KEY[0]}"
        else
            sudo wget --no-check-certificate --content-disposition \
                      -O "${KEYRINGS_DIR}/${KEY[1]}" \
                      "${KEY[0]}"
        fi
    done <"${APT_KEYS_LIST_PATH}"
}

function system_update()
{
    echo "${FUNCNAME}()" | systemd-cat -p debug -t $0
    echo "Updating system..."

    sudo apt-get update
    if [ $(apt list --upgradeable | wc -l) = 1 ]; then
        echo "System is up to date."
    else
        sudo apt-get -y dist-upgrade
    fi
}

function apt_setup()
{
    echo "${FUNCNAME}()" | systemd-cat -p debug -t $0
    echo "Setting up apt packet manager..."

    sudo apt modernize-sources

    apt_keys_add

    system_update
}

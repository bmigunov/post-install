#!/bin/bash




function configs_install()
{
    echo "${FUNCNAME}()" | systemd-cat -p debug -t $0
    echo "Installing mig-configs..."

    cp --backup=none -rv \
       "${MIG_SRC_DIR}/bmigunov/mig-configs/sparse/home/user/.config" "${HOME}" | \
       systemd-cat -p info -t $0

    sudo cp --backup=none -rv \
            "${MIG_SRC_DIR}/bmigunov/mig-configs/sparse/etc/ly" "/etc" | \
    systemd-cat -p info -t $0

    touch "${XDG_CONFIG_HOME}/dosbox/dosbox.conf"
}

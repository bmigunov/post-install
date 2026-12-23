#!/bin/bash




function configs_install()
{
    echo "${FUNCNAME}()" | systemd-cat -p debug -t $0
    echo "Installing mig-configs..."

    pushd "${MIG_SRC_DIR}/bmigunov/mig-configs"
    git checkout thinkpad

    cp --backup=none -rv "sparse/home/user/.config" "${HOME}" | \
    systemd-cat -p info -t $0
    sudo cp --backup=none -rv "sparse/etc/ly" "/etc" | \
    systemd-cat -p info -t $0

    popd

    touch "${XDG_CONFIG_HOME}/dosbox/dosbox.conf"
}

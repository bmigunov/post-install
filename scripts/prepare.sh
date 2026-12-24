#!/bin/bash




if [ -z "${TARGET_USER}" ]; then
    echo "Please set TARGET_USER variable"
else
    if id "${TARGET_USER}" >/dev/null 2>&1; then
        mkdir -p -v "/home/${TARGET_USER}/.config/bash"
        mkdir -p -v "/home/${TARGET_USER}/.local/share/bash"
        mkdir -p -v "/etc/profile.d"
        mkdir -p -v "/etc/sudoers.d"
        mkdir -p -v "/etc/apt/sources.list.d"

        if [ -d "/storage" ]; then
            mkdir -p -v "/storage/${TARGET_USER}"
            chown -R "${TARGET_USER}":"${TARGET_USER}" "/storage/${TARGET_USER}"
        fi

        mkdir -p -v "/opt/${TARGET_USER}"
        chown -R "${TARGET_USER}":"${TARGET_USER}" "/opt/${TARGET_USER}"

        apt modernize-sources

        wget -O "/home/${TARGET_USER}/.profile" --content-disposition "https://raw.githubusercontent.com/bmigunov/mig-configs/refs/heads/thinkpad/sparse/home/user/.profile"
        wget -O "/home/${TARGET_USER}/.bashrc" --content-disposition "https://raw.githubusercontent.com/bmigunov/mig-configs/refs/heads/thinkpad/sparse/home/user/.bashrc"
        wget -O "/home/${TARGET_USER}/.bash_logout" --content-disposition "https://raw.githubusercontent.com/bmigunov/mig-configs/refs/heads/thinkpad/sparse/home/user/.bash_logout"
        wget -O "/home/${TARGET_USER}/.config/bash" --content-disposition "https://raw.githubusercontent.com/bmigunov/mig-configs/refs/heads/thinkpad/sparse/home/user/.config/bash/bash_aliases"
        wget -O "/home/${TARGET_USER}/.config/dircolors" --content-disposition "https://raw.githubusercontent.com/bmigunov/mig-configs/refs/heads/thinkpad/sparse/home/user/.config/dircolors"
        wget -O "/etc/profile.d/xdg-home-path.sh" --content-disposition "https://raw.githubusercontent.com/bmigunov/mig-configs/refs/heads/thinkpad/sparse/etc/profile.d/xdg-home-path.sh"
        wget -O "/etc/sudoers.d/disable_admin_flag" --content-disposition "https://raw.githubusercontent.com/bmigunov/mig-configs/refs/heads/thinkpad/sparse/etc/sudoers.d/disable_admin_flag"
        wget -O "/etc/sudoers.d/local-path" --content-disposition "https://raw.githubusercontent.com/bmigunov/mig-configs/refs/heads/thinkpad/sparse/etc/sudoers.d/local-path"
        mkdir -p -v "/etc/dracut.conf.d"
        wget -O "/etc/dracut.conf.d/compression.conf" --content-disposition "https://raw.githubusercontent.com/bmigunov/mig-configs/refs/heads/thinkpad/sparse/etc/dracut.conf.d/compression.conf"
        mkdir -pv "/etc/apt/sources.list.d/docker.sources"
        wget -O "/etc/apt/sources.list.d/docker.sources" --content-disposition "https://raw.githubusercontent.com/bmigunov/mig-configs/refs/heads/thinkpad/sparse/etc/apt/sources.list.d/docker.sources"
        wget -O "/etc/apt/sources.list.d/github-cli.sources" --content-disposition "https://raw.githubusercontent.com/bmigunov/mig-configs/refs/heads/thinkpad/sparse/etc/apt/sources.list.d/github-cli.sources"
        wget -O "/etc/apt/sources.list.d/gram.sources" --content-disposition "https://raw.githubusercontent.com/bmigunov/mig-configs/refs/heads/thinkpad/sparse/etc/apt/sources.list.d/gram.sources"

        touch /home/"${TARGET_USER}"/.local/share/bash/history

        sed -i '/Components: /s/$/ contrib non-free/' "/etc/apt/sources.list.d/debian.sources"

        dpkg --add-architecture i386

        apt-get update
        apt-get -y dist-upgrade
        apt-get -y install sudo network-manager neovim ssh git curl gpg dracut lz4
        apt-get -y purge ifupdown
        apt-get -y purge ifupdown2
        apt-get -y purge initramfs-tools
        apt-get -y purge nano
        apt-get -y autoremove
        apt-get clean

        systemctl --system disable systemd-networkd

        usermod -a -G sudo "${TARGET_USER}"

        rm -v /etc/apt/sources.list~ /var/lib/apt/cdroms.list~

        echo '' > /etc/network/interfaces

        chown -R "${TARGET_USER}":"${TARGET_USER}" "/home/${TARGET_USER}"

        while [ true ]; do
            read -p "Would you like to reboot your system? [y/n]: "
            case $REPLY in
            [Yy] )
                echo "Trying to reboot system..."
                systemctl reboot
                break
                ;;
            [Nn] )
                echo "It is recommended to reboot your system."
                exit 0
                ;;
            * )
                echo "Wrong answer"
                ;;
            esac
        done
    else
        echo "User not found"
    fi
fi

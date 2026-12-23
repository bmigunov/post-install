#!/bin/bash
#
# Authors:
#   Bogdan Migunov <bogdanmigunov@yandex.ru>
#
# Description
#   Directories management functions.




function directories_create()
{
    echo "${FUNCNAME}()" | systemd-cat -p debug -t $0
    echo "Creating MIG directories..."

    if [ "${MIG_STORAGE_DIR}" ]; then
        mkdir -p -v "${MIG_STORAGE_DIR}/Audio" "${MIG_STORAGE_DIR}/Documents" \
                    "${MIG_STORAGE_DIR}/Torrents" "${MIG_STORAGE_DIR}/Games" \
                    "${MIG_STORAGE_DIR}/Video" "${MIG_STORAGE_DIR}/Workspace" \
                    "${MIG_STORAGE_DIR}/Pictures"

        ln -s "${MIG_STORAGE_DIR}/Audio" "${MIG_AUDIO_DIR}"
        ln -s "${MIG_STORAGE_DIR}/Documents" "${MIG_DOCS_DIR}"
        ln -s "${MIG_STORAGE_DIR}/Torrents" "${MIG_TORRENTS_DIR}"
        ln -s "${MIG_STORAGE_DIR}/Games" "${MIG_GAMES_DIR}"
        ln -s "${MIG_STORAGE_DIR}/Video" "${MIG_VIDEO_DIR}"
        ln -s "${MIG_STORAGE_DIR}/Workspace" "${MIG_WORKSPACE_DIR}"
        ln -s "${MIG_STORAGE_DIR}/Pictures" "${MIG_PICTURES_DIR}"
    else
        mkdir -p -v "${MIG_AUDIO_DIR}" "${MIG_DOCS_DIR}" "${MIG_TORRENTS_DIR}" \
                    "${MIG_GAMES_DIR}" "${MIG_VIDEO_DIR}" \
                    "${MIG_WORKSPACE_DIR}" "${MIG_PICTURES_DIR}"
    fi

    mkdir -p -v "${MIG_DL_DIR}"

    ln -s "/opt/${CURRENT_USER}" "${HOME}/.local/opt"

    mkdir -p -v "${MIG_MUSIC_DIR}" "${MIG_AUDIO_REC_DIR}" \
                "${MIG_PODCASTS_DIR}" "${MIG_VOICE_MSG_DIR}" \
                "${MIG_SOUNDS_DIR}" "${MIG_JOB_DOCS_DIR}" \
                "${MIG_OBSIDIAN_VAULTS_DIR}" "${MIG_BOOKS_DIR}" \
                "${MIG_TELEGRAM_DL_DIR}" "${MIG_TORRENT_DL_DIR}" \
                "${MIG_MOVIES_TORRENTS_DIR}" "${MIG_SERIES_TORRENTS_DIR}" \
                "${MIG_MUSIC_TORRENTS_DIR}" "${MIG_BOOKS_TORRENTS_DIR}" \
                "${MIG_GAMES_TORRENTS_DIR}" "${MIG_NES_GAMES_DIR}" \
                "${MIG_SEGA_GAMES_DIR}" "${MIG_SNES_GAMES_DIR}" \
                "${MIG_N64_GAMES_DIR}" "${MIG_PS_GAMES_DIR}" \
                "${MIG_PS2_GAMES_DIR}" "${MIG_XBOX_GAMES_DIR}" \
                "${MIG_PS3_GAMES_DIR}" "${MIG_XBOX360_GAMES_DIR}" \
                "${MIG_ZX_SPECTRUM_GAMES_DIR}" "${MIG_DOS_GAMES_DIR}" \
                "${MIG_WIN_GAMES_DIR}" "${MIG_SAVED_VIDEOS_DIR}" \
                "${MIG_PERSONAL_VIDEOS_DIR}" "${MIG_MOVIES_DIR}" \
                "${MIG_SERIES_DIR}" "${MIG_JOB_WORKSPACE_DIR}" \
                "${MIG_GHIDRA_DIR}" "${MIG_ANDROID_STUDIO_SDK_DIR}" \
                "${MIG_ANDROID_STUDIO_PROJECTS_DIR}" "${MIG_SRC_DIR}" \
                "${MIG_VAR_DIR}" "${MIG_LOG_DIR}" "${MIG_IMG_DIR}" \
                "${MIG_BACKUP_DIR}" "${MIG_ARTWORK_DIR}" "${MIG_GIF_DIR}" \
                "${MIG_PHOTOS_DIR}" "${MIG_SAVED_PICTURES_DIR}" \
                "${MIG_SCREENSHOTS_DIR}" "${MIG_WALLPAPERS_DIR}" \
                "${MIG_PIC_ASSETS_DIR}" "${MIG_ARTICLES_DIR}" \
                "${MIG_DATASHEETS_AND_SPECS_DIR}" \
                "${MIG_BILLS_AND_TICKETS_DIR}" "${MIG_OS_TORRENTS_DIR}" \
                "${MIG_TV_TORRENTS_DIR}"

    mkdir -p -v "${XDG_DATA_HOME}/go" "${XDG_DATA_HOME}/android" \
                "${XDG_DATA_HOME}/electrum" "${XDG_DATA_HOME}/less" \
                "${XDG_CONFIG_HOME}/subversion" "${XDG_CONFIG_HOME}/irssi" \
                "${XDG_CONFIG_HOME}/dosbox" "${XDG_CACHE_HOME}/ncmpcpp/lyrics" \
                "${XDG_CONFIG_HOME}/mutt" "${XDG_CACHE_HOME}/mpd/playlists" \
                "${HOME}/.local/bin" "${XDG_DATA_HOME}/keepassxc"
}

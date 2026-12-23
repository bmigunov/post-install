#!/bin/bash
#
# Authors:
#   Bogdan Migunov <bogdanmigunov@yandex.ru>
#
# Description:
#   Set of mime-types-related scripts and variables.




export MIME_TYPE_TAR_GZ="application/gzip"
export MIME_TYPE_TAR_XZ="application/x-xz"
export MIME_TYPE_TAR_BZ2="application/x-bzip2"
export MIME_TYPE_ZIP="application/zip"
export MIME_TYPE_X_PIE_EXEC="application/x-pie-executable"
export MIME_TYPE_X_EXEC="application/x-executable"


function mime_types_setup()
{
    echo "${FUNCNAME}()" | systemd-cat -p debug -t $0
}

#!/bin/bash
#
# Authors:
#   Bogdan Migunov <bogdanmigunov@yandex.ru>
#
# Description:
#   Set of scripts to download bladRF images.




BLADERF_X40_IMAGES_DIR="${MIG_IMG_DIR}/bladerf/x40"

BLADERF_FX3_IMAGE_LATEST_REMOTE=\
"https://www.nuand.com/fx3/bladeRF_fw_latest.img"
BLADERF_X40_FPGA_BITSTREAM_LATEST_REMOTE=\
"https://www.nuand.com/fpga/hostedx40-latest.rbf"


function bladerf_x40_images_download()
{
    echo "${FUNCNAME}()" | systemd-cat -p debug -t $0
    echo "Downloading bladeRF x40 images..."

    wget --content-disposition -P "${BLADERF_X40_IMAGES_DIR}" \
         "${BLADERF_FX3_IMAGE_LATEST_REMOTE}"
    wget --content-disposition -P "${BLADERF_X40_IMAGES_DIR}" \
         "${BLADERF_X40_FPGA_BITSTREAM_LATEST_REMOTE}"
}

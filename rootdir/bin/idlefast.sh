#!/vendor/bin/sh
# SPDX-FileCopyrightText: 2016-2023 Unisoc (Shanghai) Technologies Co., Ltd
# SPDX-License-Identifier: LicenseRef-Unisoc-General-1.0

if [ -w /sys/block/zram0/writeback ]; then
        echo idle_fast > /sys/block/zram0/writeback
fi

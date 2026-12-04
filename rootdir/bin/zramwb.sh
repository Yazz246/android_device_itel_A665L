#!/vendor/bin/sh
# SPDX-FileCopyrightText: 2016-2023 Unisoc (Shanghai) Technologies Co., Ltd
# SPDX-License-Identifier: LicenseRef-Unisoc-General-1.0

while :
do
        uptime_sec=$(awk '{print int($1)}' /proc/uptime 2>/dev/null)
        case "$uptime_sec" in
                ''|*[!0-9]*)
                        sleep 10
                        ;;
                *)
                        if [ "$uptime_sec" -lt 240 ]; then
                                sleep 10
                        else
                                setprop vendor.zram.limit yes
                                sleep 2
                                setprop vendor.zram.writeback idle
                                sleep 2
                                setprop vendor.zram.writeback idle_fast
                                break
                        fi
                        ;;
        esac
done

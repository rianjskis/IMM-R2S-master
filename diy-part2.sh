#!/bin/bash
#
# Copyright (c) 2019-2020 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part2.sh
# Description: OpenWrt DIY script part 2 (After Update feeds)
#

# Modify default IP跟时区
sed -i 's/192.168.1.1/192.168.3.2/g' package/base-files/files/bin/config_generate
sed -i "/set system.@system\[-1\].timezone='UTC'/{
s/set system.@system\[-1\].timezone='UTC'/set system.@system\[-1\].timezone='CST-8'/
a\                set system.@system[-1].zonename='Asia/Shanghai'
}" package/base-files/files/bin/config_generate
# 插件
rm -rf feeds/luci/applications/luci-app-passwall
rm -rf feeds/luci/applications/luci-app-openclash

sed -i '$a /root' package/base-files/files/etc/sysupgrade.conf    # 编译时默认插入root目录,升级时root目录不清空
sed -i '$a /etc/init.d/pwm-fan' package/base-files/files/etc/sysupgrade.conf
# 交换 NanoPi R2S WAN/LAN 接口
FILE="target/linux/rockchip/armv8/base-files/etc/board.d/02_network"

grep -qF "ucidef_set_interfaces_lan_wan 'eth1' 'eth0'" "$FILE" || {
    echo "ERROR: Original WAN/LAN configuration not found!"
    exit 1
}

sed -i "s/ucidef_set_interfaces_lan_wan 'eth1' 'eth0'/ucidef_set_interfaces_lan_wan 'eth0' 'eth1'/" "$FILE"

echo "NanoPi R2S WAN/LAN interfaces swapped successfully!"

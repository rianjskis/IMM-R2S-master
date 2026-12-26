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
sed -i \
-e "s/timezone='UTC'/timezone='CST-8'/" \
-e "s/zonename='UTC'/zonename='Asia\/Shanghai'/" \
package/base-files/files/bin/config_generate

# 拉取 Argon 主题
git clone --depth=1 https://github.com/jerrykuku/luci-theme-argon.git package/luci-theme-argon
sed -i '$a /root' package/base-files/files/etc/sysupgrade.conf    # 编译时默认插入root目录,升级时root目录不清空
sed -i '$a /etc/init.d/pwm-fan' package/base-files/files/etc/sysupgrade.conf
sed -i '$a /etc/init.d/sing-box' package/base-files/files/etc/sysupgrade.conf
sed -i '$a /etc/sing-box' package/base-files/files/etc/sysupgrade.conf
sed -i '$a /usr/bin/sing-box' package/base-files/files/etc/sysupgrade.conf
sed -i '$a /usr/bin/ddns-go' package/base-files/files/etc/sysupgrade.conf
sed -i '$a /etc/init.d/ddns-go' package/base-files/files/etc/sysupgrade.conf
sed -i '$a /etc/ddns-go' package/base-files/files/etc/sysupgrade.conf
sed -i 's/option lang auto/option lang zh_cn/g' feeds/luci/modules/luci-base/root/etc/config/luci   # 设置默认中文
# 交换 NanoPi R2S WAN/LAN 接口
FILE="target/linux/rockchip/armv8/base-files/etc/board.d/02_network"

grep -qF "ucidef_set_interfaces_lan_wan 'eth1' 'eth0'" "$FILE" || {
    echo "ERROR: Original WAN/LAN configuration not found!"
    exit 1
}

sed -i "s/ucidef_set_interfaces_lan_wan 'eth1' 'eth0'/ucidef_set_interfaces_lan_wan 'eth0' 'eth1'/" "$FILE"

echo "NanoPi R2S WAN/LAN interfaces swapped successfully!"

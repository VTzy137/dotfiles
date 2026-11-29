# desc: Stop RAM freezes: earlyoom kills the biggest app early, zram swap, Alt+PrtSc+F emergency kill
# default: on
# check: systemctl is-active -q earlyoom && swapon --show=NAME --noheadings | grep -q zram && [ "$(cat /proc/sys/kernel/sysrq)" = 1 ]
apt_install earlyoom systemd-zram-generator

# earlyoom acts before the system thrashes; systemd-oomd waits 20s of pressure, too late
sudo install -m 644 "$DOTFILES/linux/memory/earlyoom" /etc/default/earlyoom
sudo systemctl enable -q earlyoom
sudo systemctl restart earlyoom
if systemctl list-unit-files systemd-oomd.service > /dev/null 2>&1; then
    sudo systemctl disable -q --now systemd-oomd.socket systemd-oomd.service 2> /dev/null || true
fi
ok "earlyoom on (kills the biggest app when free RAM < 5%)"

sudo install -m 644 "$DOTFILES/linux/memory/zram-generator.conf" /etc/systemd/zram-generator.conf
sudo systemctl daemon-reload
sudo systemctl restart systemd-zram-setup@zram0
ok "zram swap: $(swapon --show=NAME,SIZE --noheadings | grep zram | tr -s ' ')"

sudo install -m 644 "$DOTFILES/linux/memory/90-sysrq.conf" /etc/sysctl.d/90-sysrq.conf
sudo sysctl -q -p /etc/sysctl.d/90-sysrq.conf
ok "Alt+PrtSc+F kills the biggest process if the machine still freezes"

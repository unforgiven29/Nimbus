export DEBIAN_FRONTEND=noninteractive
apt-get install -y --no-install-recommends aqemu
sleep 1
rm /usr/share/applications/aqemu.desktop
cp /installable-apps/aqemu.desktop /usr/share/applications/aqemu.desktop
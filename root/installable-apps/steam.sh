echo "**** install steam ****"
export DEBIAN_FRONTEND=noninteractive
apt-get install -y --no-install-recommends wget
wget -q "https://steamcdn-a.akamaihd.net/client/installer/steam.deb" -O /tmp/steam.deb
apt-get install -y /tmp/steam.deb
rm /tmp/steam.deb

export DEBIAN_FRONTEND=noninteractive
apt-get install -y --no-install-recommends default-jre wget
wget -q https://launcher.mojang.com/download/Minecraft.deb -O /tmp/Minecraft.deb
apt-get install -y /tmp/Minecraft.deb
rm /tmp/Minecraft.deb

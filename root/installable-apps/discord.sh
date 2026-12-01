
apt-get install -y --no-install-recommends libatomic1

wget -q "https://discord.com/api/download?platform=linux&format=deb" -O discord.deb
apt-get install -y ./discord.deb
sleep 1
rm discord.deb
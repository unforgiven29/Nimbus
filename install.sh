#!/usr/bin/env bash
set -euo pipefail

# Change REPO_URL to your own fork if you push this somewhere.
REPO_URL="${REPO_URL:-https://github.com/Blobby-Boi/BlobeVM}"

[ -d BlobeVM ] || git clone "$REPO_URL" BlobeVM
cd BlobeVM
pip install textual
sleep 2
python3 installer.py
# No --no-cache: if the build is interrupted, rerunning resumes from cached layers.
docker build -t blobevm . --progress=plain
cd ..

sudo apt update
sudo apt install -y jq

mkdir -p Save
cp -r BlobeVM/root/config/* Save

json_file="BlobeVM/options.json"
docker rm -f BlobeVM >/dev/null 2>&1 || true
KVM_ARG=""
if jq ".enablekvm" "$json_file" | grep -q true; then
    KVM_ARG="--device=/dev/kvm"
fi
docker run -d --name=BlobeVM -e PUID=1000 -e PGID=1000 $KVM_ARG --security-opt seccomp=unconfined -e TZ=Etc/UTC -e SUBFOLDER=/ -e TITLE=BlobeVM -p 3000:3000 --shm-size="2gb" -v "$(pwd)/Save:/config" --restart unless-stopped blobevm
clear
echo "BLOBEVM WAS INSTALLED SUCCESSFULLY! Check Port Tab"

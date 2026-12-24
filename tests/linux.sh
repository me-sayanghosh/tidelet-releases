#!/bin/bash
# Installs Tidelet on Ubuntu, uses it on a desktop that is not shown, and takes pictures.
set -u
mkdir -p look; bad=0
check() { local what=$1; shift; if "$@" > /dev/null 2>&1; then echo "ok: $what"; else echo "BAD: $what"; bad=1; fi; }
deb="tidelet-$(dpkg --print-architecture).deb"
check checksum sh -c "cd files && grep $deb SHA256SUMS | shasum -a 256 -c -"
sudo apt-get install -yqq "./files/$deb" > /dev/null; check installed which tidelet
tidelet --version; uname -m
export TIDELET_HOME="$PWD/home"; mkdir -p home/config; echo 'welcomed = true' > home/config/settings.toml
# The compositor can only repaint what is behind if there is a real background.
hsetroot -add '#5b7fb0' -add '#e9b48c' -gradient 0
openbox & sleep 1; picom --backend xrender & sleep 1
shot() { import -window root "look/$1.png"; }
xdotool mousemove 60 600
tidelet > look/out.txt 2>&1 & pid=$!
sleep 3; shot 1-rest
xdotool mousemove 640 24; sleep 1; shot 2-hover
xdotool mousemove 60 600; sleep 1; xdotool mousemove 640 24 mousedown 1
for i in $(seq 12); do xdotool mousemove $((640 + 25 * i)) $((24 + 20 * i)); sleep .03; done
xdotool mousemove 1275 300; sleep .1; xdotool mouseup 1; sleep 1; shot 3-right-edge
xdotool mousemove 60 600
check push tidelet push "Tests passed" --detail "142 in 9.4 s" --tone good
sleep 1; shot 4-push
tidelet run --name Seven sh -c 'exit 7'; check "run gives the exit code on" [ $? = 7 ]
tidelet settings; sleep 2; shot 5-settings
ps -o rss=,time= -p $pid
check "it quits" tidelet quit
sleep 1; check "it is gone" sh -c "! kill -0 $pid"
cat home/cache/tidelet.log 2> /dev/null
sudo apt-get remove -yqq tidelet > /dev/null; check "nothing is left after removing it" sh -c '! test -e /usr/bin/tidelet'
exit $bad

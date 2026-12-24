#!/bin/bash
# Installs Tidelet on a Mac, uses it, and takes pictures.
set -u
mkdir -p look; bad=0
check() { local what=$1; shift; if "$@" > /dev/null 2>&1; then echo "ok: $what"; else echo "BAD: $what"; bad=1; fi; }
check checksum sh -c 'cd files && grep Tidelet.dmg SHA256SUMS | shasum -a 256 -c -'
hdiutil attach -nobrowse -quiet -mountpoint /tmp/tidelet files/Tidelet.dmg
cp -R /tmp/tidelet/Tidelet.app /Applications/ && hdiutil detach -quiet /tmp/tidelet
app=/Applications/Tidelet.app
check "the seal is whole" codesign --verify --deep --strict "$app"
t="$app/Contents/MacOS/tidelet"; "$t" --version; uname -m
export TIDELET_HOME="$PWD/home"; mkdir -p home/config; echo 'welcomed = true' > home/config/settings.toml
"$t" > look/out.txt 2>&1 & pid=$!
sleep 4; screencapture -x look/1-rest.png || echo "no pictures here"
check push "$t" push "Tests passed" --detail "142 in 9.4 s" --tone good
sleep 1; screencapture -x look/2-push.png
sleep 6; "$t" open; sleep 1; screencapture -x look/3-open.png
"$t" run --name Seven sh -c 'exit 7'; check "run gives the exit code on" [ $? = 7 ]
"$t" settings; sleep 2; screencapture -x look/4-settings.png
ps -o rss=,time= -p $pid
check "it quits" "$t" quit
sleep 1; check "it is gone" sh -c "! kill -0 $pid"
cat home/cache/tidelet.log 2> /dev/null
exit $bad

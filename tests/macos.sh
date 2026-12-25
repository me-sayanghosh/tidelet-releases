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
export TIDELET_HOME="$PWD/home"; mkdir -p home/config; cat > home/config/settings.toml <<'T'
welcomed = true
[content]
cards = ["music", "ai", "shelf", "clipboard"]
[daily]
clipboard = true
T
# A session of Claude Code, as its list would have it, and one that is long gone.
export CLAUDE_CONFIG_DIR="$PWD/home/claude"; mkdir -p "$CLAUDE_CONFIG_DIR/sessions"; ms=$(date +%s)000
one() { echo "{\"pid\": $1, \"sessionId\": \"$2\", \"cwd\": \"/work/shop\", \"startedAt\": $ms, \"status\": \"busy\", \"statusUpdatedAt\": $ms, \"name\": \"$3\"}" > "$CLAUDE_CONFIG_DIR/sessions/$1.json"; }
one $$ a "Fix the cart"; one 99998 b "Long gone"
swiftc -O -o hands tests/hands.swift
"$t" > look/out.txt 2>&1 & pid=$!
sleep 4; screencapture -x look/1-rest.png || echo "no pictures here"
check push "$t" push "Tests passed" --detail "142 in 9.4 s" --tone good
sleep 1; screencapture -x look/2-push.png
sleep 6; "$t" open; sleep 1; screencapture -x look/3-open.png
"$t" run --name Seven sh -c 'exit 7'; check "run gives the exit code on" [ $? = 7 ]
"$t" settings; sleep 2; screencapture -x look/4-settings.png
# The settings window would lie in the way.
"$t" quit; sleep 1; "$t" >> look/out.txt 2>&1 & pid=$!; sleep 4
"$t" sessions | tee said; check "the open session is listed" grep -q 'working.*Fix the cart' said; check "the dead one is not" sh -c '! grep gone said'
wide=$(osascript -l JavaScript -e 'ObjC.import("AppKit"); $.NSScreen.mainScreen.frame.size.width'); m=$((wide / 2)); echo "screen $wide"
shot() { screencapture -x "look/$1.png"; }
printf first | pbcopy; sleep 2; ./hands slow second; sleep 2; ./hands secret hunter2; sleep 2; printf 'third\nline' | pbcopy; sleep 2
"$t" open clipboard; sleep 1; shot 5-clipboard; ./hands click $m $((${TOP:-0} + 139)); sleep 1
check "the oldest copy comes back, so three were kept and no secret" [ "$(pbpaste)" = first ]
"$t" close; ./hands move 60 700; sleep 1
echo x > "home/given file.txt"; ./hands peer "$PWD/home/given file.txt" "$PWD/drag.log" & peer=$!; sleep 3; shot 6-peer
./hands take 130 460 $m 15 $m 100; sleep 1; shot 7-shelved
"$t" close; ./hands move 60 700; sleep 1; "$t" open shelf; sleep 1; shot 8-shelf
./hands take $((m - 140)) $((${TOP:-0} + 100)) 340 460; sleep 1; shot 9-out; cat drag.log
check "a file dragged onto the island" grep -q 'taken: [1-9]' drag.log
check "and out of it again" grep -q 'got: .*given file.txt' drag.log
check "it is still where it was" test -f "home/given file.txt"
kill $peer; "$t" close; ./hands move 60 700; sleep 2
# Much use in a short time, and what is left of it.
own() { footprint -p $pid 2> /dev/null | sed -n 's/.*Footprint: \([0-9]*\).*/\1/p' | head -1; }
before=$(own); i=0
while [ $((i += 1)) -le 60 ]; do set -- music ai shelf clipboard; shift $((i % 4)); "$t" push "Round $i" --id r --progress $i; "$t" open $1; "$t" close; done
"$t" done r; sleep 5; after=$(own); echo "after 60 rounds: $after MB, was $before"; check "memory does not grow with use" [ "$after" -lt $((before + 12)) ]
spent() { ps -o time= -p $pid | awk -F: '{print $1 * 60 + $2}'; }
a=$(spent); sleep 20; echo "$a $(spent)" | awk '{printf "at rest, with a session at work: %.1f %% of a processor\n", ($2 - $1) * 5}'
ps -o rss=,time= -p $pid
check "it quits" "$t" quit
sleep 1; check "it is gone" sh -c "! kill -0 $pid"
cat home/cache/tidelet.log 2> /dev/null
exit $bad

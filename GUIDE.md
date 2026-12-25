# The Tidelet guide

Tidelet is a small island that floats on your desktop. At rest it is a narrow bar with what there is news of. Point
at it and it opens into a card.

- [Install](#install)
- [First steps](#first-steps)
- [Put it where you want](#put-it-where-you-want)
- [The bar and the cards](#the-bar-and-the-cards)
- [Music](#music)
- [Calls](#calls)
- [AI tools](#ai-tools)
- [Keep awake](#keep-awake)
- [Quiet and sound](#quiet-and-sound)
- [Your day](#your-day)
- [Shelf and clipboard](#shelf-and-clipboard)
- [Your look](#your-look)
- [Keyboard and screen readers](#keyboard-and-screen-readers)
- [From scripts](#from-scripts)
- [Privacy](#privacy)
- [What each system cannot do](#what-each-system-cannot-do)
- [Where its files are](#where-its-files-are)
- [Update and remove](#update-and-remove)
- [When something is off](#when-something-is-off)

## Install

### Windows

Needs 64-bit Windows 10 or 11. Open `Tidelet-setup.exe`. It asks for no administrator and installs for you alone.

The program is not signed, so Windows may say that it protected your PC. Click **More info**, then **Run anyway**.
`Tidelet-windows.zip` holds the same programs without an installer: unpack it anywhere and open `tideletw.exe`.

### macOS

Needs macOS 13 or later, on Apple silicon or Intel. Open `Tidelet.dmg` and drag Tidelet onto Applications.

The app is not notarised by Apple, so macOS stops it the first time. Open **System Settings, Privacy & Security**,
scroll down and click **Open Anyway**.

To use `tidelet` in a terminal, link it once:

```sh
sudo ln -s /Applications/Tidelet.app/Contents/MacOS/tidelet /usr/local/bin/tidelet
```

### Linux

Needs glibc 2.31, which Ubuntu 20.04, Debian 11, Fedora 32 and anything newer have. There are files for Intel or AMD
(`x86_64`, `amd64`) and for ARM (`aarch64`, `arm64`).

| System | Do this |
|---|---|
| Debian, Ubuntu, Mint | `sudo apt install ./tidelet-amd64.deb` |
| Fedora, openSUSE | `sudo dnf install ./tidelet-x86_64.rpm` |
| Any other, or without root | `tar -xzf tidelet-linux-x86_64.tar.gz && ./tidelet-linux-x86_64/install.sh` |

### Check a download

Each release has a file `SHA256SUMS`. With it beside your download:

```sh
shasum -a 256 --ignore-missing -c SHA256SUMS
```

## First steps

| Do this | To |
|---|---|
| Point at the island | Open it. Move away to close it |
| Swipe or scroll sideways, or click a tab | Go to another card |
| Drag the island | Put it somewhere else |
| Click the gear, or right-click the island | Settings and the quick menu |
| Press Ctrl+Alt+T (Control+Option+T on a Mac) | Open or close it from any app |

If you would rather click than point, choose **A click** under **General, The island opens by**.

## Put it where you want

Drag it. Near an edge, a corner or the middle of an edge it snaps there. Hold **Alt** (Option) while you drag, and it
stays exactly where you let go, also in the middle of the screen. On the left or right edge the bar stands upright.

It remembers a place for each screen. In the settings, under **Place**, you can also drag a small picture of it, set the
space to the edge, and lock it.

### On a Mac with a notch

In the middle of the top edge it is one with the camera: black like that, and hidden behind it while nothing goes on.

- **One thing that goes on** is on both sides of the camera: an AI tool and how long it has been at work, a song, a timer,
  a call, a meeting that is near, a build that runs. **Two** have a side each, and what matters less is a small sign.
- **When an AI tool needs you**, that has both sides, whatever else goes on.
- The water runs along the lower edge, below the camera, in the colour of the tool at work.
- **News and questions** unfold below it. What goes on stays in view above them.
- **Point at the notch to open it.** The cards are left of the camera. Right of it are the microphone, while an app uses
  it, keeping awake, quiet for an hour, and the settings. Right-click it for the menu, and drop files on it for the shelf.
- A new song has its name shown for six seconds. The time and the date are left to the menu bar next to it.

Around the camera it is always dark, so a light theme gives only its accent there. Drag it down to have it anywhere else.
With *One with the camera* off, under **Place**, it rests below the menu bar like on any other screen. If you also use a
display without a notch, you can choose there which of them it lives on.

**Hide it** decides when it leaves: over full screen apps, always until it is called, or never. News still shows, and the
shortcut brings it back.

## The bar and the cards

Under **Bar and cards** you choose what each shows, and drag them into order. The bar only shows what there is news
of: music while it plays, a meeting when it is near, your microphone while something uses it.

Cards: music, AI tools, focus timer, to-do, shelf, clipboard, next meeting, pull requests, this computer, and a note.

## Music

Whatever plays on the computer shows up by itself, from an app or a browser. No account is needed. The card has the
cover, a bar to seek in, and the volume of the computer. With several players, click the one you want, or choose a
favourite in the settings.

**Lyrics** are off until you turn them on, as finding them sends the title, the artist, the album and the length to
[lrclib.net](https://lrclib.net). Click a line to jump there.

## Calls

While any app uses your microphone, a small microphone sits on the bar. The open island shows for how long, and a
click mutes it. So does Ctrl+Alt+M, from any app.

This turns off the microphone itself, so the app you call with may still show you as unmuted. When the call ends, it
is turned on again, if it was Tidelet that turned it off. Tidelet never listens: it only asks the system whether
something does.

## AI tools

Claude Code, Codex, Antigravity, GitHub Copilot and Cursor share one card: which sessions there are, and whether each is at work, waiting for
you, or done. What needs you comes first. `tidelet sessions` prints the same, and `--json` is for scripts.

**Connect.** Click **Connect** on the AI card or under **AI tools** in the settings, or run one of these:

```sh
tidelet connect claude
tidelet connect codex
tidelet connect antigravity
tidelet connect copilot
tidelet connect cursor
```

It shows what it would add to the settings of that tool, and does nothing until you agree. A copy of the file is kept
beside it. Sessions that start after that are followed. `tidelet disconnect` with the same name takes it all out again.

| | Claude Code | Codex | Antigravity | Copilot | Cursor |
|---|---|---|---|---|---|
| At work and done | Yes | Yes | Yes | Yes | Yes |
| Waits for you in its own window | Yes | Yes | Only its questions | Yes | It does not say |
| Allow or deny from the island | Yes | Yes | Once you turn it on | Once you turn it on | Deny, once you turn it on |
| Answer its questions | Yes | No | No | No | No |
| Sessions without connecting | Yes, by name | Yes, from its logs | No | No | No |
| Last reply | Yes | Yes | No | No | Yes |
| Limits used | Yes | Yes, from its logs | No | No | No |
| What it does right now | Yes | Yes | Commands, changes of files, MCP tools | Commands and changes of files | Commands, changes of files, MCP tools |
| Always allow | Yes | No, it does not say for sure where a command runs | Yes | Yes | If it says where the command runs |

**Answering.** When a tool asks for permission, it appears in the island. **Nothing is allowed without your
click, except what you always allow.** If you do not answer in time, it asks in its own window as always. What cannot be shown in full, or hides
characters, is never offered here.

**Always allow** on a request for a command keeps it, and it is not asked about again. That holds for that very command,
to the letter, from the same tool and in the same folder. A longer or changed one is asked about as before, and so is
anything that leaves the sandbox. A command such as `npm test` runs what is in your files at that time, so keep only
what you would run yourself without a look. All that is kept is in the settings under **AI tools, Always allowed**, where **Ask again** takes it back.

**Going there.** Click a session, or what it has to tell, and the window it runs in comes to the front. `tidelet go`
does the same for the session that needs you most, and `tidelet go shop` for the one with that in its name: bind it to
a key if you like. It brings the app to the front, with the window you last used of it. If you have several, or several
tabs, picking the right one is up to you. The button beside a session copies its last reply.

**What it does.** While a session works, the card says which command it runs or which file it is at. It is never saved.
To turn it off, use **What each one does**.

- **Claude Code:** without connecting, Tidelet reads the list of open sessions that Claude Code keeps on this computer,
  which has names and folders but nothing of what was said. To turn it off, use **Open sessions**.
- **Codex** runs what others add only once you trust it. After connecting, type `/hooks` in Codex and trust Tidelet.
  **Read its logs** says how much of your limits is used.
- **Antigravity** tells of every command, change of a file and MCP tool before it runs, but not which of them it would
  ask you about. So **Approve its work here** is off at first. Turned on, the island asks about all of them, and
  Antigravity waits for your click. Without an answer it goes on by its own rules, which may mean that it runs.
- **Copilot** on the command line, and in VS Code where it reads the same folder. Tidelet has a file of its own there,
  `~/.copilot/hooks/tidelet.json`, which goes away when you disconnect. It asks Tidelet before it looks at its own rules,
  so **Approve its work here** is off at first too: turned on, the island also asks about what you allowed there for good.
  Leaving the sandbox it always asks about itself.
- **Cursor**, which is called Grok Build since the end of 2026. **Approve its work here** is off at first. Turned on,
  Deny always stops what it is about to do. After Allow it may still ask in its own window, unless it is set to run
  everything. It also runs the hooks of Claude Code. Tidelet tells the two apart.

Each tool has **a colour of its own**, on its spark, its name and its news, and in the water while it works alone. Amber is
always for what waits for you. You can pick other colours under **AI tools**, or do without.

## Keep awake

When a computer falls asleep, the AI tools on it stop. **Keep awake**, at the bottom of the AI card, prevents that while
one of them works, and lets the computer sleep again a minute after the last one is done. It is off until you turn it on.
A small cup on the bar shows that it is held awake.

Under **AI tools** in the settings, and in the menu of the island, you can also choose **Always**. There is more to it:

- **The lid.** Closing the lid of a laptop still sends it to sleep. No app can safely prevent that.
- **The screen** goes dark as usual, and the work goes on. **Keep the screen on** changes that.
- **On battery** it holds until a tenth is left, and then lets the computer sleep. **On battery too** turns this off.
- **A question** that nobody answers holds it for ten minutes, and not all night.
- It only knows of work it can see, so connect the tool first.

If Tidelet closes, your computer sleeps as it always did. Nothing in the settings of your system is changed.

## Quiet and sound

While it is **quiet** the island stays small, and only tells what cannot wait: a question, an AI tool that needs you, a
meeting, a timer or focus round that ends. A moon on the bar shows that it is quiet. Afterwards one line sums up what you
missed, and stays in the open island until you put it away.

- **Quiet hours** are the same each day, and may go over midnight.
- **While you focus** makes it quiet as long as a round of work runs.
- **Quiet for an hour** is in the menu of the island. `tidelet quiet 45m` is any other time, and `tidelet quiet off` ends it.

**Sounds** are off until you turn them on. There is one for when someone waits for you, one for when an AI tool is done, and
one for when it is time. You can hear each in the settings, and turn it off by itself. There are none while it is quiet, nor
while an app uses the microphone, so nobody hears them in a call. On Linux they need `paplay`, `aplay` or `pw-play`, of
which nearly every desktop has one.

## Your day

- **Focus timer.** Rounds of work and rest, with lengths you choose. It can pause your music in breaks.
- **Timers and a stopwatch**, from the card or with `tidelet timer 25m Tea`.
- **To-do.** A short list for today. Tasks can come back every day.
- **Note.** One page that is always at hand.
- **Next meeting.** Paste the private iCal address of your calendar under **Your day**. It shows up some minutes
  before, with a **Join** button if the invitation has a link.
- **Pull requests.** Yours on GitHub, with their checks. It asks through GitHub's own `gh` tool, so Tidelet never sees
  your sign-in.

## Shelf and clipboard

**Shelf.** Drag files onto the island and it keeps them at hand. Drag them out again wherever you need them. It
remembers where they are and never moves or copies them.

**Clipboard.** Off until you turn it on. It then keeps the last 40 texts you copied, in memory only. What a password
manager marks as secret is skipped. Click one to copy it again.

## Your look

It comes as **Graphite**: black glass, with white as its only accent, so that colour is left to what it shows, such as
amber for what waits and green for what is done. Under **Look** there are eleven other themes, among them **Ink**, which
was the usual one before 1.2, and your own colours for body, accent and outline. The shape of the corners, the size of
everything and how solid it is can be changed too. On a Mac the desktop shines through, blurred; Windows and Linux show
the same glass nearly solid, as they have no such blur for an island. The accent can follow the cover of what plays. Behind the open card it
can snow, rain, or have fireflies; that is off until you pick one, and rests while you are on battery.

The settings open on **Home**. It shows the island as it is right now and says what goes on, with what one changes most
right below.

**The tide.** While AI tools work, water rises in the resting island: a little for one session, more for two or three. When
one needs you it stands high and turns amber. A green wave runs through when a session is done, and once all are, the
water ebbs away. Drag the island, and it swings. The switch is **Water in the resting island**, under **Look**. With
**Movement** set to Less, or less motion asked for in your system, the water still shows how much is going on, but does
not move.

`tidelet look > mine.toml` saves a look, and `tidelet look mine.toml` wears one. Such a file has colours, sizes
and switches only, so one from a stranger can do no harm.

## Keyboard and screen readers

Open it with the shortcut, then use the arrow keys or Tab, and Enter or Space. Escape closes it. Ctrl (Command on a
Mac) with the left or right arrow goes to another card.

VoiceOver, Narrator, NVDA and Orca can read the island and the settings. It follows the system's reduced motion and
high contrast, and **Size of everything** goes up to 160 %.

## From scripts

`tidelet help` has the whole list.

```sh
tidelet run npm test                                 # says how it went, with the same output and exit code
tidelet push "Backup done" --detail "4.2 GB" --tone good
tidelet push Uploading --id up --progress 40         # the same id again changes it
tidelet ask "Deploy to production?" && ./deploy.sh   # waits for your click
tidelet ask "Which one?" --option Blue --option Green
tidelet timer 10m Pasta
tidelet shelve report.pdf
tidelet quiet 1h                                     # or off; alone it says how it is
tidelet awake ai                                     # or always, or off; alone it says how it is
```

`ask` ends with 0 for yes or an answer, 1 for no, and 3 for no answer, so a script never goes on by itself.

## Privacy

Tidelet has no account, no analytics and no ads. It never sends anything about you anywhere. These use the network,
and only once you turn them on:

| What | Asks | Sends |
|---|---|---|
| Lyrics | lrclib.net | Title, artist, album and length of the song |
| Next meeting | The calendar address you gave | Nothing else |
| Pull requests | GitHub, through your own `gh` | What `gh` sends |
| Update check | GitHub, once a day | Nothing but the version of Tidelet |

Covers of songs may be loaded from the address the player gives. Copied texts, replies of AI tools and questions stay
in memory and are never saved.

**Keep it out of screenshots**, under **Place**, leaves the island out when you share your screen. Linux has no such
thing.

## What each system cannot do

- **Windows:** see-through themes stay clear, as Windows cannot blur behind a window like this.
- **macOS:** no app may read the notifications of other apps.
- **Linux on Wayland:** no app may take shortcuts by itself. Bind `tidelet open` to a key in the settings of your
  desktop. On GNOME the island runs through XWayland. A click on a session can only bring windows to the front that run
  through XWayland too.
- **Linux on X11** without a compositor: no shadow and no see-through look.

## Where its files are

| | Settings | What can be thrown away |
|---|---|---|
| Windows | `%APPDATA%\Tidelet` | `%LOCALAPPDATA%\Tidelet` |
| macOS | `~/Library/Application Support/Tidelet` | `~/Library/Caches/Tidelet` |
| Linux | `~/.config/tidelet` | `~/.cache/tidelet` |

`settings.toml` is plain text. Saving it changes the island at once.

## Update and remove

To update, install the newer version over the old one. Your settings stay. **Look for updates once a day**, under **General**,
can tell you when there is one. It never installs anything by itself.

To remove it, first run `tidelet leave`, or turn off **Open Tidelet when I sign in** and disconnect your AI tools
in the settings. The uninstallers for Windows and for the Linux tarball do this for you. Then:

- **Windows:** Settings, Apps, Tidelet, Uninstall.
- **macOS:** drag Tidelet from Applications to the Trash.
- **Linux:** `sudo apt remove tidelet`, `sudo dnf remove tidelet`, or `~/.local/share/doc/tidelet/uninstall.sh`.

Your settings stay in the folders above until you delete them.

## When something is off

- **It is gone.** Press the shortcut, or open Tidelet once more: the one that runs shows itself. It hides over full
  screen apps.
- **A shortcut does nothing.** Another app may have it. **Shortcuts** in the settings says so, and lets you pick
  other keys.
- **Music does not show up on Linux.** The player needs to support MPRIS, as nearly all do. In a container such as
  Flatpak it may need permission.
- **A question of an AI tool does not show up.** Only sessions that start after connecting can be answered here. Codex
  also needs you to trust Tidelet under `/hooks`.
- **The computer fell asleep anyway.** Look for the cup on the bar while the tool works. The lid, a nearly empty battery
  and rules of a workplace come first.
- **Anything else.** The file `tidelet.log` among what can be thrown away says what went wrong. It has no titles and
  no texts of yours. Please open an issue at
  [tidelet-releases](https://github.com/me-sayanghosh/tidelet-releases/issues).

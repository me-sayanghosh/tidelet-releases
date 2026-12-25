# The Tidelet guide

Tidelet is a small island that floats on your desktop. At rest it is a narrow bar with what there is news of. Point
at it and it opens into a card.

- [Install](#install)
- [First steps](#first-steps)
- [Put it where you want](#put-it-where-you-want)
- [The bar and the cards](#the-bar-and-the-cards)
- [Music](#music)
- [Calls](#calls)
- [Claude Code and Codex](#claude-code-and-codex)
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

It remembers a place for each screen. On a Mac with a notch it can lie around the camera. In the settings, under
**Place**, you can also drag a small picture of it, set the space to the edge, and lock it.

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

## Claude Code and Codex

**Your open sessions.** The AI card lists every session of Claude Code that is open, in a terminal or in its app, with
its name and what it does: at work, waiting for you, or done. What needs you comes first. Nothing has to be set up.
Tidelet reads the list that Claude Code keeps on this computer, which has names and folders but nothing of what was
said. `tidelet sessions` prints the same, and `--json` is for scripts. To turn it off, use **Open sessions** under
**AI tools** in the settings.

**Answering and limits.** Click **Connect** on the AI card, or run `tidelet connect claude`. It shows what it would add to
`~/.claude/settings.json`, and does nothing until you agree. A copy of the file is kept beside it. After that, new
sessions also show their last reply and how much of your limits is used.

When Claude Code asks for permission or has a question, it appears in the island. **Nothing is ever allowed without
your click.** If you do not answer in time, it asks in its own window as always. What cannot be shown in full, or
hides characters, is never offered here.

`tidelet disconnect claude` takes it all out again.

**Codex** can be followed too, by reading the logs it keeps on your computer. Turn it on under **AI tools**.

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

Under **Look** there are eleven themes, and your own colours for body, accent and outline. The shape of the corners,
the size of everything and how solid it is can be changed too. The accent can follow the cover of what plays. Behind
the open card it can snow, rain, or have fireflies; that rests while you are on battery.

`tidelet look > mine.toml` saves a look, and `tidelet look mine.toml` wears one. Such a file has colours and sizes
only, so one from a stranger can do no harm.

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
  desktop. On GNOME the island runs through XWayland.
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

To remove it, first run `tidelet leave`, or turn off **Open Tidelet when I sign in** and disconnect Claude Code in the
settings. The uninstallers for Windows and for the Linux tarball do this for you. Then:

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
- **A question of Claude Code does not show up.** Only sessions that start after connecting can be answered here.
- **Anything else.** The file `tidelet.log` among what can be thrown away says what went wrong. It has no titles and
  no texts of yours. Please open an issue at
  [tidelet-releases](https://github.com/me-sayanghosh/tidelet-releases/issues).

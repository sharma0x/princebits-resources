# Termux setup script: Ubuntu + Monofur font on Android

Turns Termux into a laptop-like terminal: updates Termux, installs the Monofur Nerd Font, installs Ubuntu
with `proot-distro` (no root needed), and adds `sudo`, `curl`, `wget`, `git` and `nano` inside Ubuntu.
After that you can install AI coding agents like OpenCode or Claude Code just like on a laptop.

## How to run it

1. Install Termux from [F-Droid](https://f-droid.org/packages/com.termux/) or [GitHub](https://github.com/termux/termux-app/releases) (the Play Store build is outdated).
2. Open Termux and paste this one line:

```sh
curl -fsSL https://raw.githubusercontent.com/sharma0x/princebits-resources/main/termux-ubuntu/setup-ubuntu-monofur.sh -o ~/setup-ubuntu-monofur.sh && bash ~/setup-ubuntu-monofur.sh
```

If `curl` is missing, run `pkg install -y curl` first.

It takes a few minutes. When it finishes you land inside Ubuntu. Next time, enter Ubuntu with:

```sh
proot-distro login ubuntu
```

The full script is in [setup-ubuntu-monofur.sh](setup-ubuntu-monofur.sh); read it before running it.

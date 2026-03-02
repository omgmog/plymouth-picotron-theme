# Picotron Plymouth Theme

Animated boot splash themed after the Picotron fantasy workstation. Uses frames
from the Picotron 3D screensaver by Soupster — https://www.lexaloffle.com/bbs/?pid=167389

## Install

```bash
git clone <repo-url>
cd picotron-plymouth-theme && ./install.sh
```

Then add the following to `/etc/default/grub` and run `sudo update-grub`:

```
GRUB_TIMEOUT=0
GRUB_TIMEOUT_STYLE=hidden
GRUB_CMDLINE_LINUX_DEFAULT="quiet splash"
```

# Git configuration

Dotter deploys `config` to `~/.config/git/config`. Git reads it automatically;
no include in `~/.gitconfig` is needed. The Linux OS include additionally
deploys `linux.conf` as part of the `git` package, with the libsecret credential helper. The shared config's
relative include is ignored when that file is absent on other platforms,
including Termux, which uses the shared Git configuration without libsecret.

`~/.gitconfig` is an ordinary, unversioned file for local settings and tools
that run `git config --global`. The post-deploy hook creates it if missing.
Keep this file: if it is absent and the XDG config exists, Git writes global
settings directly to the XDG config instead. Values in `~/.gitconfig` take
precedence over the XDG defaults; this arrangement protects the repository
from automatic edits, while still allowing local overrides.

When migrating an older deployment, Dotter removes its old `~/.gitconfig`
symlink before the hook creates the local file. Preserve any existing local
settings if that file has already been replaced by a tool.

Dotter uses `.dotter/post_deploy.sh` on Unix and `.dotter/post_deploy.bat`
on Windows. The shell hook forwards to the batch template on Windows for
Dotter 0.13.4 compatibility; 0.13.5 and newer discover the batch file directly.
Both hooks are disabled when the `git` package is not selected.

Inspect the resulting sources with:

```sh
git config --show-origin --list
```

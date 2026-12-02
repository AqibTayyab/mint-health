<div align="center">

<img src="assets/banner.svg" alt="mint-health: "Is my laptop OK?" in one command." width="100%">

**A read-only health report plus a safe cleanup that never touches your files.**

![license: MIT](https://img.shields.io/badge/license-MIT-3fb950?style=flat-square) ![platform: Linux Mint 22](https://img.shields.io/badge/platform-Linux%20Mint%2022-87cf3e?style=flat-square&logo=linuxmint&logoColor=white) ![python: 3, no dependencies](https://img.shields.io/badge/python-3,%20no%20dependencies-3776ab?style=flat-square&logo=python&logoColor=white) ![cleanup: dry run first](https://img.shields.io/badge/cleanup-dry%20run%20first-orange?style=flat-square)

[Install](#install) · [License](#license) · [Issues](https://github.com/AqibTayyab/mint-health/issues)

</div>

---

## ✨ Highlights

- 🩺 **One report:** disk, memory, CPU temperature, battery, failed services, pending updates, reboot-needed, Timeshift snapshots
- 🚩 **Flags problems** (disk 85% full, low memory, hot CPU) instead of just printing numbers
- 🧼 **Safe cleanup:** `mint-health clean` shows the plan and changes nothing; `--yes` does it
- 🛡️ **Never touches `/home`**, never installs or upgrades, never removes Timeshift snapshots

<details open>
<summary><b>Sample output (real dry run on a fresh Ubuntu 24.04 sandbox)</b></summary>

```console
$ mint-health clean
Cleanup plan (dry run: nothing will be changed)
  apt autoremove     0 package(s)
  apt clean          0 B of cached downloads
  system logs        0B in the file system. (will keep the newest 200M)
  flatpak unused     flatpak not installed, skipped

To do it:  mint-health clean --yes
```

</details>

---

One command that answers "is my laptop OK?" and can free disk space without touching
your files.

## Install

```bash
git clone https://github.com/AqibTayyab/mint-health.git
cd mint-health
./install.sh
```

This copies `mint-health` to `~/.local/bin`. If the command isn't found afterwards, log
out and back in so `~/.local/bin` is on your PATH, or run `~/.local/bin/mint-health`.
Remove it with `./uninstall.sh`.

## Use

```bash
mint-health              # same as: mint-health status
mint-health status       # read-only report
mint-health clean        # shows what a cleanup WOULD do; changes nothing
mint-health clean --yes  # does it (asks for your sudo password)
mint-health help
```

### What `status` shows (read-only)

| Section | Details |
|---|---|
| System | OS, kernel, uptime |
| Storage | used/free space on `/` (and `/home` if separate); flags 85% full or more |
| Memory | available RAM and swap use; flags when less than 10% is available |
| Hardware | CPU temperature (flags 85 C or more) and battery level/status, when the laptop reports them |
| Software | failed systemd services, number of pending updates, "reboot needed", Timeshift snapshot count and latest |

Notes:
- "Pending updates" is counted from the last `apt update`; refresh in Update Manager for a
  current number. This tool never installs updates.
- Timeshift's snapshot folder is root-only, so unless you run `sudo mint-health status`
  it may say it needs sudo to list them.

### What `clean` does (and only this)

1. `apt-get autoremove`: packages nothing depends on any more
2. `apt-get clean`: downloaded `.deb` files in `/var/cache/apt/archives`
3. `journalctl --vacuum-size=200M`: trims old system logs, keeping the newest 200 MB
4. `flatpak uninstall --unused`: only if Flatpak is installed

It never touches files in `/home`, never installs or upgrades anything, and never removes
Timeshift snapshots. **Always run `mint-health clean` (the dry run) first** and read the
plan. Before you run it for real, look at the package names listed under "apt autoremove":
if you see something you still want, don't run it, and install it from Software Manager
(or `apt-mark manual <package>`) first so autoremove keeps it.

To change the log size kept, edit `JOURNAL_KEEP` at the top of the script
(then run `./install.sh` again).

## Status

Tested on Ubuntu 24.04 (Mint 22's base) in a sandbox with no battery or temperature sensors,
so those lines are untested on real laptop hardware; both `status` and the `clean` code path ran
without errors there. Try `mint-health` and `mint-health clean` (dry run) first.

## License

MIT. See [LICENSE](LICENSE).

---

---

---

<div align="center">

<sub>Made by [Muhammad Aqib Tayyab](https://github.com/AqibTayyab) · Something behave differently on your laptop? [Open an issue](https://github.com/AqibTayyab/mint-health/issues) · ⭐ A star helps other Mint users find it</sub>

</div>

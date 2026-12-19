# linux-setup

Linux system provisioner — sets up a fresh machine and bootstraps [dotfiles](https://github.com/mirai-toto/dotfiles).

This repo installs shared tools and configures the host. The dotfiles repo owns user configuration.

This repo sets up:

- 🐧 **Distro dependencies** — build tools and locale per distro
- 🍺 **Shared tools** — Homebrew (`Brewfile`), Cargo (`CargoPackages`), Commitlint's npm config, Flutter, and tool plugins
- 🐚 **dotfiles** — clones and runs `dotfiles/install.sh`
- 🛠️ **Host configuration** — default login shell and the WSL environment fix
- 🪟 **Windows Terminal** — auto-configured when running under WSL

---

## 🚀 Usage

### First install

```bash
git clone https://github.com/mirai-toto/linux-setup.git ~/linux-setup
cd ~/linux-setup
./install.sh
```

`install.sh` does the following:

1. Detects the distro and installs build dependencies
2. Configures locale (`en_US.UTF-8`)
3. Initializes Homebrew, installs the Brewfile and Cargo packages, and sets up Commitlint and Flutter
4. Clones [dotfiles](https://github.com/mirai-toto/dotfiles) next to this repository if needed and applies its user configuration
5. Installs shared OpenCode plugins and TPM, then sets Homebrew's Zsh as the default login shell
6. Runs [browser-tools](https://github.com/mirai-toto/browser-tools) for OpenCode and Claude Code: Playwright on Linux, plus Windows Chrome on WSL
7. **(WSL only)** Removes the static `PATH` override from `/etc/environment` if present and configures Windows Terminal via [wt-settings](https://github.com/mirai-toto/wt-settings)

The `setup/` directory contains the individual provisioning steps. `install.sh` runs them in dependency order; distro-specific prerequisites live in `distro/`.

Homebrew is loaded for the installer process. The dotfiles configure it for future Zsh sessions.

Use the current checkouts of both repositories when upgrading an existing machine. For configuration-only changes, run `dotfiles/apply.sh`.

After install, restart your terminal or run `exec zsh`.

To use Windows Chrome tabs, install the Playwright Chrome extension and approve access when you first connect; Chrome does not need to be open during setup (see [browser-tools](https://github.com/mirai-toto/browser-tools#windows-chrome-existing-tabs-and-logins)).

---

## 🐧 Supported distros

| Distro | Script |
| ------ | ------ |
| Debian / Ubuntu | `distro/debian/setup.sh` |
| Fedora / RHEL | `distro/fedora/setup.sh` |

Distro detection reads `/etc/os-release`. If your distro is not recognized, distro-specific steps are skipped with a warning and the rest of the install continues.

---

## 🐳 Test in a container

Each distro has its own Dockerfile for isolated testing:

```bash
./test-install.sh          # defaults to debian
./test-install.sh debian
./test-install.sh fedora
```

This builds the image for the target distro and drops you into an interactive shell after `install.sh` completes.

---

## 🪟 Windows Terminal

Auto-configured during install when running under WSL, via [wt-settings](https://github.com/mirai-toto/wt-settings). Color scheme files live in `themes/`.

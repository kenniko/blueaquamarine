# Blue Aqua Marine

![Windows 11](https://img.shields.io/badge/OS-Windows%2011-2563eb?style=for-the-badge&logo=windows11&logoColor=white&labelColor=4b5563)
![komorebi](https://img.shields.io/badge/WM-komorebi-1d4ed8?style=for-the-badge&labelColor=4b5563&color=1d4ed8)
![PowerShell](https://img.shields.io/badge/Shell-PowerShell%207-2563eb?style=for-the-badge&logo=powershell&logoColor=white&labelColor=374151)

Personal configuration for **Windows 11 (Blue Aqua Marine)** managed using `dotfiles.ps1`.

---

## Preview

| Homescreen (komorebi + YASB) |
| :---: |
| ![Homescreen](screenshots/desktop.png) |
| Terminal (fastfetch + cmatrix) |
| ![Terminal](screenshots/terminal.png) |
| Editor Neovim (NvChad) |
| ![Neovim](screenshots/nvim.png) |
| Music (Spicetify) |
| ![Spotify](screenshots/spotify.png) |

---

## Main Components

| Component | Description | Location |
| :--- | :--- | :--- |
| **Window Manager** | komorebi + whkd | `komorebi/` & `whkd/` |
| **Status Bar** | YASB | `yasb/` |
| **System Fetch** | fastfetch (Blue Aqua Marine) | `fastfetch/` |
| **Terminal & Shell** | Windows Terminal + PowerShell 7 (Blue Aqua Marine) | `terminal/` & `powershell/` |
| **Editor** | Neovim (NvChad) | `nvim/` |
| **Keybindings** | AutoHotkey | `autohotkey/` |
| **Apps & Music** | Spicetify (TUI Blue) + Vencord (Ultramarine) | `spicetify/` & `discord/` |
| **Context Menu** | Nilesoft Shell | `nilesoft-shell/` & `link-nilesoft.ps1` |

---

## Keybindings

Main shortcuts are handled via AutoHotkey v2 (`app-keybinds.ahk`), alongside `whkdrc` for `komorebi` / `whkd`:

| Shortcut | Action |
| :--- | :--- |
| `Win + /` | Keybind cheat sheet popup |
| `Win + T` / `W` / `Shift + W` / `C` / `E` | Terminal / Chrome / Chrome Incognito / Code / Explorer |
| `Win + D` / `Win + M` | Scratchpad Discord / Spotify (80% centered) |
| `Win + B` | Toggle YASB bar |
| `Win + 1`..`9` (`Win + Alt + 1`..`9`) | Focus workspace (`Move window to workspace`) |
| `Win + Q` / `F` / `V` | Close / Monocle / Float window |
| `Win + Arrow` | Focus window (`+Shift` move, `+Alt` resize) |
| `Win + .` / `,` (`+Shift`) | Cycle monitor (`Move window to monitor`) |
| `Win + Shift + R` | Retile komorebi |

---

## Prerequisites

Before running `dotfiles.ps1 restore`, make sure the required tools are installed (via `winget` or `scoop`):

- **Core:** [Windows Terminal](https://github.com/microsoft/terminal), [PowerShell 7](https://github.com/PowerShell/PowerShell), [Git](https://git-scm.com/), and a Nerd Font (`JetBrainsMono Nerd Font`)
- **Desktop & Tiling:** [komorebi](https://github.com/LGUG2Z/komorebi), [whkd](https://github.com/LGUG2Z/whkd), [YASB](https://github.com/amnweb/yasb), and [AutoHotkey v2](https://www.autohotkey.com/)
- **CLI & Editor:** [fastfetch](https://github.com/fastfetch-cli/fastfetch) and [Neovim](https://neovim.io/) ([NvChad](https://nvchad.com/))
- **Optional App Themes:** [Spicetify](https://spicetify.app/), [Vencord](https://vencord.dev/), and [Nilesoft Shell](https://nilesoft.org/)

---

## Installation

Clone the repository to `~\aquamarine` and run `dotfiles.ps1` in PowerShell:

```powershell
git clone https://github.com/kenniko/blueaquamarine.git "$HOME\aquamarine"
cd "$HOME\aquamarine"
powershell -ExecutionPolicy Bypass -File .\dotfiles.ps1 restore
```

Afterward, open **Spotify** and **Discord** once to sign in, then re-apply configs if needed:

```powershell
cd "$HOME\aquamarine"
powershell -ExecutionPolicy Bypass -File .\dotfiles.ps1 restore
```

To install and link **Nilesoft Shell** (`shell.nss` and `imports`) directly from PowerShell (run as Administrator):

```powershell
.\link-nilesoft.ps1
```

---

## Credits

- **Inspiration & Layout:** Inspired by [Caelestia Hyprland](https://github.com/caelestia-dots/caelestia)
- **Theme:** Dark-blue & pastel sky palette (`#11161c`, `#95cdf7`, `#c9e6ff`)
- **Ecosystem:** [fastfetch](https://github.com/fastfetch-cli/fastfetch), [komorebi](https://github.com/LGUG2Z/komorebi), [whkd](https://github.com/LGUG2Z/whkd), [YASB](https://github.com/amnweb/yasb), [Windows Terminal](https://github.com/microsoft/terminal), [PowerShell](https://github.com/PowerShell/PowerShell), [AutoHotkey](https://www.autohotkey.com/), [Spicetify](https://spicetify.app/), [Vencord](https://vencord.dev/), and [Neovim](https://neovim.io/) ([NvChad](https://nvchad.com/))
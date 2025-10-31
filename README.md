# reference-repos

A curated collection of reference repositories for development, configuration, and infrastructure learning. This repository uses git submodules to track and organize various open-source projects and personal forks in one convenient location.

## Purpose

- **Centralized References**: Keep all reference repositories in one place for easy access
- **Learning & Inspiration**: Study different approaches to system configuration, infrastructure, and tooling
- **Quick Access**: Jump between projects without managing separate clone locations
- **Custom Documentation**: Personal notes and documentation for each repository

## Directory Structure

```
reference-repos/
├── docs/                               # Custom documentation for each reference repo
├── scripts/                            # Helper scripts (update-refs.sh)
├── repos/                              # All reference repositories (git submodules)
│   ├── anthropics-claude-code/
│   ├── linkarzu-dotfiles-latest/
│   ├── nikhilmaddirala-skarabox/
│   └── ...                             # (17 submodules total - see catalog)
├── .gitignore
├── .gitmodules
└── README.md
```

**Naming Convention**: Submodules follow the pattern `author-project` (e.g., `linkarzu-dotfiles-latest`, `mitchellh-nixos-config`) to clearly identify the source and avoid naming conflicts.

## Repository Catalog

| Repository | Category | Description | URL | Added |
|------------|----------|-------------|-----|-------|
| **anthropics-claude-code** | AI/Dev Tools | Official Anthropic Claude Code CLI tool | [anthropics/claude-code](https://github.com/anthropics/claude-code) | 2024-10 |
| **anthropics-skills** | AI/Dev Tools | Anthropic Skills library for extending Claude capabilities | [anthropics/skills](https://github.com/anthropics/skills) | 2024-10 |
| **disler-claude-code-hooks-mastery** | AI/Dev Tools | Tutorial and examples for mastering Claude Code hooks | [disler/claude-code-hooks-mastery](https://github.com/disler/claude-code-hooks-mastery) | 2024-10 |
| **dusk-obsidian-vault** | Knowledge Mgmt | Obsidian vault with PARA system implementation | [DuskWasHere/dusk-obsidian-vault](https://github.com/DuskWasHere/dusk-obsidian-vault) | 2024-10 |
| **dustinlyons-nixos-config** | NixOS | Dustin Lyons' NixOS configuration | [dustinlyons/nixos-config](https://github.com/dustinlyons/nixos-config) | 2024-10 |
| **HyprSpace** | System Config | Enhanced fork of AeroSpace window manager with dwindle layout | [BarutSRB/HyprSpace](https://github.com/BarutSRB/HyprSpace) | 2024-10 |
| **ibizaman-selfhostblocks** | Self-Hosting | Modular self-hosting building blocks for NixOS | [ibizaman/selfhostblocks](https://github.com/ibizaman/selfhostblocks) | 2024-10 |
| **LazyVim-starter** | System Config | Starter template for LazyVim configuration | [LazyVim/starter](https://github.com/LazyVim/starter) | 2024-10 |
| **linkarzu-dotfiles-latest** | System Config | Comprehensive dotfiles including neovim, tmux, yabai, sketchybar | [linkarzu/dotfiles-latest](https://github.com/linkarzu/dotfiles-latest) | 2024-10 |
| **m3tam3re-nixos-config** | NixOS | m3tam3re's NixOS configuration | [m3tam3re/nixos-config](https://code.m3ta.dev/m3tam3re/nixos-config) | 2024-10 |
| **Misterio77-nix-starter-configs** | NixOS | Nix starter configurations and templates | [Misterio77/nix-starter-configs](https://github.com/Misterio77/nix-starter-configs) | 2024-10 |
| **mitchellh-nixos-config** | NixOS | Mitchell Hashimoto's NixOS configuration | [mitchellh/nixos-config](https://github.com/mitchellh/nixos-config) | 2024-10 |
| **nikhilmaddirala-dragon-test-project** | Personal | Personal test/learning project | [nikhilmaddirala/dragon-test-project](https://github.com/nikhilmaddirala/dragon-test-project) | 2024-10 |
| **nikhilmaddirala-selfhostblocks-test** | Self-Hosting | Personal fork/test of selfhostblocks | [nikhilmaddirala/selfhostblocks-test](https://github.com/nikhilmaddirala/selfhostblocks-test) | 2024-10 |
| **nikhilmaddirala-skarabox** | Personal | Personal fork of skarabox NixOS installation tool | [nikhilmaddirala/skarabox](https://github.com/nikhilmaddirala/skarabox) | 2024-10 |
| **nix-community-nixos-anywhere** | NixOS | Install NixOS anywhere via SSH | [nix-community/nixos-anywhere](https://github.com/nix-community/nixos-anywhere) | 2024-10 |
| **nix-community-nixos-anywhere-examples** | NixOS | Examples for nixos-anywhere | [nix-community/nixos-anywhere-examples](https://github.com/nix-community/nixos-anywhere-examples) | 2024-10 |

## Usage

### Getting Started

**Setting up submodules:**
```bash
# Start clean - remove any existing repos and submodule config
rm -rf repos/
rm -f .gitmodules
git rm --cached repos/* 2>/dev/null || true
mkdir repos

# Add each repo as a submodule (examples shown - see catalog for all URLs)
git submodule add https://github.com/anthropics/claude-code.git repos/anthropics-claude-code
git submodule add https://github.com/anthropics/skills.git repos/anthropics-skills
git submodule add https://github.com/linkarzu/dotfiles-latest.git repos/linkarzu-dotfiles-latest
# ... repeat for all 17 repos from catalog above

# Commit
git add . && git commit -m "Add reference repositories as submodules"
```

**Cloning fresh:**
```bash
git clone --recursive https://github.com/nikhilmaddirala/reference-repos.git
```

### Daily Operations

```bash
# Update all references
scripts/update-refs.sh

# Add new reference
git submodule add <url> repos/<author-project-name>

# Remove reference
git submodule deinit repos/<repo-name> && git rm repos/<repo-name>

# Add personal notes
touch docs/<repo-name>.md
```

---

*Maintained actively. Submodules tracked at specific commits. Last update: **October 2024***

# Fresh machine install

What to install on a new machine, in order.
Anything a tool brings with it (cargo with rustup, npm with Node, Mason servers with LazyVim) is deliberately not listed.

## 1. System packages

The apt packages in `apt-packages.txt` include some from third-party repos.
Add those repos first, following each vendor's official instructions:

| Package | Repo |
| --- | --- |
| `docker-ce` and plugins | Docker apt repo |
| `code` | Microsoft VS Code apt repo |
| `brave-browser` | Brave apt repo |
| `cmux-browser-stable` | cmux apt repo |

```bash
sudo apt install $(grep -v -E '^(docker|containerd|code$|brave|cmux)' apt-packages.txt)
```

## 2. Toolchains

| Tool | How | Notes |
| --- | --- | --- |
| Rust | rustup | Then `xargs -n1 cargo install < cargo-crates.txt` |
| Node | nvm, then `nvm install --lts` | Then `corepack enable pnpm` |
| Go | tarball into `~/.local/go` | |
| uv | official install script | Lands in `~/.local/bin` |
| Neovim | release tarball into `/opt/nvim-linux-x86_64` | Stay below 0.12 until the `rustaceanvim` pin in `lua/plugins/lsp.lua` is lifted |
| Claude Code | official install script | |

## 3. Standalone binaries into `~/.local/bin`

`gh`, `lazygit`, `ngrok`, `ipile`, `postman-agent`.
Install them from their release pages.

## 4. Fonts

JetBrainsMono Nerd Font into `~/.local/share/fonts`, then `fc-cache -f`.

## 5. Link the dotfiles

Run the link loop from the README, setup step 2.
That also restores the personal scripts in `~/.local/bin` and the systemd unit.

```bash
systemctl --user daemon-reload
systemctl --user enable --now debridgers-postgres.service
```

The unit expects Postgres 16 extracted under `~/.local/opt/postgresql` and a data dir at `~/.local/share/debridgers/postgres`.

## 6. Editors

```bash
xargs -n1 code --install-extension < vscode-extensions.txt
nvim --headless "+Lazy! sync" +qa
```

Mason installs its servers the first time Neovim opens a matching file.

## 7. Claude Code profiles

Start `claude` once so the Cloudflare marketplace is fetched, then:

```bash
./link-claude-profiles.sh 1 2 3 4
```

## Keeping the lists current

Run `./dump-manifests.sh` after installing or removing a crate, VS Code extension or apt package.

# dotfiles

Personal dotfiles for setting up a macOS development environment with as few required third-party dependencies as practical.

## iTerm2

This repo manages iTerm2 profiles with Dynamic Profiles instead of syncing iTerm2's full preferences plist. Dynamic Profiles are easier to review in Git and avoid noisy machine-specific app settings.

Install the managed profiles:

```sh
./install.sh
```

Then open iTerm2 and select the managed profile under:

```text
iTerm2 > Settings > Profiles
```

The installer links files from `iterm2/profiles/` into:

```text
~/Library/Application Support/iTerm2/DynamicProfiles
```

To replace the starter profile with your current iTerm2 profile:

1. Open `iTerm2 > Settings > Profiles`.
2. Select the profile you want to keep.
3. Use `Other Actions > Save Profile as JSON`.
4. Save it into `iterm2/profiles/`.
5. Change the exported profile's `Guid` to a new `uuidgen` value if it matches an existing regular iTerm2 profile.
6. Run `./install.sh` again.

## Zsh setup

Shell plugins and prompt tools are documented but not installed automatically. This keeps the repo usable on locked-down machines where Homebrew, GitHub access, or background downloads may be blocked.

See `zsh/README.md` for optional Starship, `zsh-autosuggestions`, and `zsh-syntax-highlighting` setup. Oh My Zsh is not required.

## Deployment of dotfiles

1. **Install dependencies:**
   Make sure `stow` is installed on your system.

2. **Deploy symlinks:**
   ```bash
   stow -t ~ home
   stow -t ~/.config config
   (PLEASE DO NOT RUN THE SETUP SCRIPT, IT IS MEANT FOR ME AND ME ALONE AND ITS VIBECODED, IT MAY FUCK YOUR SYSTEM UP)
   ```

## Repository Structure

```text
~/dotfiles/
├── home/              # Symlinked to /home/USER
├── config/            # Symlinked to ~/.config
├── configuration.nix  # Archived NixOS configuration
├── flake.nix
└── flake.lock
```

## Removing/Adding Symlinks

* **Add a new config:** Place the folder inside `~/dotfiles/config/<app>` and run:
  ```bash
  cd ~/dotfiles && stow -R -t ~/.config cfg
  ```
* **Remove symlinks:**
  ```bash
  stow -D -t ~ home && stow -D -t ~/.config cfg
  ```


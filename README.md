# dotfiles

`chezmoi` manages the directory and file symlinks declared in
[`chezmoi_template/`](chezmoi_template/). Configuration are located in [`config/`](config/).
[`config_custom/`](config_custom/) is used for other configuration that isn't meant to be linked
directly.

## Setup

Install [chezmoi](https://www.chezmoi.io/install/) and [Git LFS](https://git-lfs.com/).

On Windows, you should enable
[Developer Mode](https://www.chezmoi.io/user-guide/machines/windows/#create-symlinks)
before applying dotfiles so chezmoi can create symlinks.

### New machine

```sh
git lfs install
mkdir -p "$HOME/Projects"
chezmoi init wetfloo/dotfiles --ssh --apply --git-lfs --source "$HOME/Projects/dotfiles"
```

For a server, assuming that:

- ssh keys aren't available and aren't forwarded
- Pictures are irrelevant
- Latest chezmoi version can't be installed from the package manager

You can do the following:

```sh
mkdir -p "$HOME/Projects"
sh -c "$(curl -fsLS https://get.chezmoi.io/lb)" -- init wetfloo/dotfiles --apply --git-lfs=false --source "$HOME/Projects/dotfiles"
```

## Usage

Edit the existing configuration directories
or their deployed symlinks, then commit normally.
Run `chezmoi apply` after changing link definitions. On other machines,
`chezmoi update` pulls and applies committed changes.

Add wallpapers to `pictures/wallpapers/` and profile pictures to `pictures/profiles/`.
Use `git add`, `git commit`, and `git push` as usual.
The [`.gitattributes`](.gitattributes) rules cover every file under `pictures/`
and the older, pre-migration `wallpapers/` directory.
Run `git lfs ls-files` to see which files use LFS.

### Example

For a new app, to link `app` file into `~/.config/`,
add a `symlink_app.tmpl` file under [`chezmoi_template/private_dot_config/`](chezmoi_template/)
with the following contents:

```gotemplate
{{ joinPath .chezmoi.workingTree "config" "app" }}
```

If needed, add any OS-specific destinations and select them in
[`.chezmoiignore`](chezmoi_template/.chezmoiignore).

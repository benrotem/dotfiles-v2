# Dotfiles (v2)

My dotfiles and configurations on [Arch Linux](https://archlinux.org/),
in the form of a [symlink](https://wiki.debian.org/SymLink) farm.
Evolves from the deprecated [version 1](https://github.com/benrotem/dotfiles-v1).

![](./docs/desktop-rice.png)

## Setup

On an Arch Linux installation with [git](https://git-scm.com/) installed,
clone this repository:

```bash
git clone https://github.com/benrotem/dotfiles-v2.git
```

To automate dotfiles setup procedure, execute the script:

```bash
./dotfiles-v2/setup.sh
```

as a user with [sudo](https://wiki.debian.org/sudo) privileges, not root.
For each software it will install dependencies,
create symbolic links to the expected filepath and perform any extra setup.

> [!WARNING]
> Any existing config files will be overwritten, without backup.

Once setup is complete, reboot.

> [!NOTE]
> Moving this repository to a different path will result in dangling symlinks.
> Rerun `setup.sh` to generate new ones.

## Contributing

Before contributing to this repository, run:

```bash
git config core.hooksPath .githooks
git config merge.ff false
```

to enable the pre-commit hook and disable fast-forward merges by default, respectively.

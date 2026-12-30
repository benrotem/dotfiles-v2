# dotfiles-v2
My dotfiles and configurations on Arch Linux, in the form of a symlink farm.
To automate dotfiles setup procedure, execute the script:

```bash
./setup.sh
```

as a _sudo user_, not root.

For each software it will install dependencies,
create symbolic links to the expected filepath and perform any extra setup.

> [!NOTE]
> Moving this repository to a different path will result in dangling symlinks.
> Rerun `setup.sh` to generate new ones.

> [!NOTE]
> Before contributing to this repository, run:
>
> ```bash
> git config core.hooksPath .githooks
> git config merge.ff false
> ```
>
> to enable the pre-commit hook and disable fast-forward merges by default, respectively.

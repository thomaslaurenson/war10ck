# Changelog

## 0.25.0 - 2026-12-09

### Added

- Add cash to the gpipe registry

### Removed

- Remove thumb from the gpipe registry

## 0.24.0 - 2026-12-08

### Added

- Search the bash history of every open session with fzf on Ctrl+R

### Changed

- Keep bash history in ~/.war10ck/bash_history with no size limit, copying ~/.bash_history over on first install
- Limit the up arrow to commands from the current session
- Leave commands that start with a space out of bash history

### Fixed

- Stop every new shell cutting bash history down to about 1000 commands

## 0.23.0 - 2026-11-25

### Added

- Add separate GitHub and Bitbucket git identities, refusing to commit when neither or both apply
- Add a claude-desktop module installing the Claude desktop app, with kvm access for Cowork

### Changed

- Keep shared git settings in ~/.war10ck/git and include them from ~/.gitconfig, which install no longer overwrites
- Rename the claude module to claude-cli, with clean removing its old files
- Float wow.exe windows in i3

### Updated

- Bump Go to 1.27.4, goreleaser to 2.20.2 and govulncheck to 1.10.0
- Bump uv to 0.13.9

## 0.22.1 - 2026-11-05

### Changed

- Stop git guessing a name and email when none is configured

### Fixed

- Report a module as changed in status when only a file it deploys has changed

## 0.22.0 - 2026-11-05

### Added

- Add git functions checking public repositories for description length, website match and topics

## 0.21.0 - 2026-10-28

### Added

- Add thumb to the gpipe registry
- Lock the screen before suspend in the i3 module
- Add i3 key bindings to close, pause, recall and act on notifications

### Changed

- Restyle dunst notifications to match polybar, with colour icons and larger screenshot previews
- Refresh the polybar Claude usage modules every minute while Claude Code is in use

## 0.20.1 - 2026-10-23

### Updated

- Bump Go to 1.27.3, goreleaser to 2.18.3 and govulncheck to 1.9.0
- Bump uv to 0.13.5
- Bump filen to 0.2.9

## 0.20.0 - 2026-10-14

### Added

- Add an emsdk module installing the Emscripten SDK 4.0.10, with emcc on PATH

## 0.19.0 - 2026-10-08

### Added

- Add an aseprite module building Aseprite 1.3.18.6 from source, with the aseprite MCP server registered in Claude Code
- Add an ldtk module installing LDtk 1.5.3, with the ldtk-mcp server built from source and registered in Claude Code

## 0.18.0 - 2026-10-02

### Fixed

- Fix forged manifest lines bypassing checksum verification, including during tab completion
- Fix files deployed by modules skipping checksum verification against the manifest
- Fix fnm letting a cloned repository's version file point node at its own binaries

## 0.17.2 - 2026-10-02

### Added

- Add w_git_disable_discussions_for_user, turning discussions off across a GitHub owner's repositories

### Changed

- List the affected repositories and confirm before disabling wikis or projects, rejecting an empty owner

### Fixed

- Fix non-ASCII output, silent failures and the 100 repository cap when disabling wikis or projects

## 0.17.1 - 2026-10-02

### Updated

- Bump Go to 1.27.1, goreleaser to 2.18.2 and govulncheck to 1.8.0
- Bump uv to 0.12.21
- Bump filen to 0.2.8

## 0.17.0 - 2026-09-23

### Added

- Add a base module installing the tools other modules assume: build-essential, make, curl, ca-certificates, gnupg, jq and unzip
- Add a cpp module installing cmake, g++ and the clang 18 toolchain (clang, clang-format, clang-tidy)
- Add base to the desktop and server profiles

## 0.16.1 - 2026-09-23

### Changed

- Print the BY column in status without a leading v, so rows from older builds line up

## 0.16.0 - 2026-09-23

### Added

- Add a filen module installing the Rust Filen CLI, with fuse3 for mounting
- Restrict filen to environment-variable authentication, blocking its saved-credential and prompt fallbacks
- Add per to the pass-env module, a shorthand for pass env run with tab completion
- Add w_deploy_remote_dir, deploying every file the manifest names under a remote directory
- Add filenget to the gpipe registry

### Changed

- Drive the gpipe registry from the manifest, so a new tool file needs no edit to install.sh
- Drop -v from the ssh alias, so a normal connection is quiet again

## 0.15.0 - 2026-09-16

### Added

- Report unmerged branch counts in w_git_repository_properties, with --branches to name them
- Give w_git_repository_properties --help, --no-fetch and --debug modes

### Changed

- Hand wired interfaces to NetworkManager alongside wireless, leaving Docker bridges and veth pairs unmanaged
- Take ifupdown out of the boot path, stripping every non-loopback stanza from /etc/network/interfaces
- Move the GitHub shell helpers into the git module, renaming them to the w_git prefix
- Require a directory argument for w_git_repository_properties
- Print the git helpers' errors on stderr and mark their prompts as questions

### Fixed

- Stop the minute-long boot stall from DHCP on a wired port with no cable
- Correct ahead, behind, dirty and detached HEAD reporting in w_git_repository_properties
- Report every repository under a relative target, and skip a repository's own subdirectories
- Keep background fetches off the terminal, and name a missing origin apart from a failed fetch
- Point the chrome_proxy alias at a SOCKS5 proxy rather than an HTTP one

### Removed

- Drop w_git_bump_submodules, w_git_verbs_commit and w_gh_clone_user_repositories

## 0.14.0 - 2026-09-10

### Changed

- Print the version without a leading v in the version command and status table
- Use the standard output markers for debug messages and installer errors
- Draw the rofi cheatsheet and polybar indicators with ASCII characters only

## 0.13.0 - 2026-09-10

### Added

- Add a network module handing wireless to NetworkManager, with w_wifi for joining networks
- Give headless logins an ssh-agent so a key passphrase is entered once per session

## 0.12.0 - 2026-09-04

### Added

- Add a clap module for running claude against a separate configuration root per profile

## 0.11.0 - 2026-09-02

### Added

- Add a claude module installing the Claude Code CLI and putting ~/.local/bin on PATH
- Add an fnm module installing Node 22, 24 and 26, with 24 as the default
- Put the default Node on PATH directly, so it is there for non-interactive shells too
- Catalogue the nvm install for clean, including the lines it appended to ~/.bashrc

### Removed

- Remove the nvm module, replaced by fnm

## 0.10.2 - 2026-08-22

### Fixed

- Fix apply stopping after install when a module was last recorded by an older release

## 0.10.1 - 2026-08-21

### Added

- Show in status whether each applied module still matches the release in use

## 0.10.0 - 2026-08-21

### Added

- Add a status subcommand backed by a registry of modules war10ck has applied

### Fixed

- Lint every deployed shell file, not just module lifecycle scripts
- Quote shell expansions in the bash helper functions
- Return rather than exit the shell when the transmission VPN check fails

## 0.9.0 - 2026-08-21

### Added

- Add a clean subcommand that reports and removes artefacts left by older versions

### Changed

- Move module environment files to env.d, leaving bashrc.d entirely for your own scripts

### Fixed

- Stop war10ck subcommands shadowing commands like install in interactive shells
- Remove the ghidra environment file when uninstalling the module

## 0.8.3 - 2026-08-21

### Changed

- Install and update gpipe tools by applying the gpipe module
- Remove the installed tools as well as the registry when uninstalling gpipe

### Removed

- Remove the gpipe subcommand

## 0.8.2 - 2026-08-21

### Added

- Add smount to the gpipe registry and install sshfs with the ssh module

### Removed

- Remove the sshfs shell functions, now provided by smount

## 0.8.1 - 2026-08-21

### Added

- Install govulncheck as part of the golang module

### Fixed

- Clean up temporary downloads when a golang install fails partway

### Updated

- Bump Go to 1.27.0 and goreleaser to 2.17.1

## 0.8.0 - 2026-08-16

### Added

- Add a gpipe subcommand to show and update gpipe-installed tools
- Add gpipe, mdbook, mermaid, and pass-env modules
- Add a Claude session and weekly usage indicator to Polybar

## 0.7.1 - 2026-07-17

### Added

- Add a command launcher to rofi

## 0.7.0 - 2026-07-16

### Added

- Tests for war10ck library functionality using bats

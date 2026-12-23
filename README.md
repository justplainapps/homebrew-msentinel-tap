# msentinel

Homebrew tap for **msentinel**, a command line tool for macOS that checks your Plex libraries for missing TV episodes.

msentinel connects to one or more Plex Media Servers, merges their TV libraries, compares them with [TMDb](https://www.themoviedb.org/), and lists the aired episodes you don't have. You can browse the results in the terminal and ignore shows, seasons or single episodes.

## Install

```bash
brew install <releaseuser>/msentinel-tap/msentinel
```

Or tap first:

```bash
brew tap <releaseuser>/msentinel-tap
brew install msentinel
```

Update and remove:

```bash
brew upgrade msentinel
brew uninstall msentinel
```

## Requirements

- macOS 26 (Tahoe) or later
- Apple silicon (arm64)
- A Plex account and access to at least one Plex Media Server
- Your own free TMDb API key (for `missing`, `browse` and `ignore add`)

## Quick start

Do the TMDb key setup below first (once), then:

```bash
msentinel login                 # approve the CLI in your browser
msentinel libraries             # list your servers and libraries
msentinel fetch                 # fetch and merge shows from enabled TV libraries
msentinel missing               # list aired episodes missing from your collection
msentinel browse                # browse missing episodes, mark what to ignore
```

Run `msentinel --help` or `msentinel <command> --help` for all options and examples.

## Set up your TMDb API key (once)

`missing`, `browse` and `ignore add` compare your collection with TMDb, which needs a free API key of your own. `login`, `libraries` and `fetch` work without it.

**1. Get a key**

1. Create a free account at [themoviedb.org](https://www.themoviedb.org/signup) and confirm your email address.
2. Open [Settings > API](https://www.themoviedb.org/settings/api) and request an API key. Choose the personal / non-commercial use option and fill in the short form.
3. Copy the **API Key** (v3). The **API Read Access Token** (v4) works too. Use one of them, not both.

**2. Store it in msentinel**

```bash
msentinel tmdb set
```

Paste the key when asked (nothing is shown while you paste) and press Return. msentinel checks the key with TMDb first and stores it in your macOS login Keychain only if TMDb accepts it. Expected exit codes: `0` stored, `2` the key is not usable, `3` TMDb rejected it, `5` TMDb is not reachable.

Other ways to enter it:

```bash
pbpaste | msentinel tmdb set    # key is in the clipboard
```

Avoid `msentinel tmdb set --key <value>`: it ends up in your shell history.

**3. Check that it works**

```bash
msentinel tmdb status --check
```

This shows where the key comes from (masked) and asks TMDb whether it works.

**Other things you can do**

- Remove the key from the Keychain: `msentinel tmdb remove`
- For scripts, set the environment variable `TMDB_API_KEY`. If it is set, it is used instead of the stored key.
- Your key stays on your Mac. It is sent only to TMDb.

**If something goes wrong**

| Problem | What to do |
|---|---|
| `tmdb set` says TMDb rejected the key (exit 3) | Copy the key again without spaces or line breaks. Make sure the key is activated in your TMDb account. |
| `missing` says there is no key | Run `msentinel tmdb set`. |
| TMDb is not reachable (exit 5) | Check your internet connection and try again. |
| The Keychain asks for permission | Choose **Always Allow**. |

## Commands

| Command | What it does |
|---|---|
| `login`, `logout`, `whoami` | Manage your Plex account login |
| `servers` | Manage stored Plex servers |
| `libraries` | List libraries, enable or disable them |
| `fetch` | Fetch shows and episodes and merge them |
| `missing` | List aired episodes missing from the collection |
| `browse` | Browse missing episodes in the terminal and ignore items |
| `ignore` | Add, remove, list, export, import or clear ignore rules |
| `selection` | Export, import and validate selection files |
| `tmdb` | Store your own TMDb API key |
| `version` | Print the version and JSON schema versions |

Output can be written as JSON for scripts (`--format json`).

## Attribution

<img src="tmdb-logo.svg" alt="TMDB logo" width="120">

This product uses the TMDB API but is not endorsed or certified by TMDB.

`msentinel version` shows the same notice.

## Privacy

- msentinel talks to your Plex servers, plex.tv and TMDb. It sends nothing to the author.
- Tokens and API keys are stored in your macOS login Keychain.

## Notes

- The binary is signed with a Developer ID certificate and notarized by Apple.
- This project is not affiliated with or endorsed by Plex, Inc. or TMDB.

## License

The files in this repository (formula, README) are released under the MIT License, see `LICENSE`.

The `msentinel` binary is free to use. Copyright © 2026 Christian Zimmermann. All rights reserved. Redistribution and modification of the binary are not permitted.

## Issues

Questions and bug reports: open an issue in this repository.

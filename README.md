# Huahaiy Brew

This repository hosts all the homebrew forumlae I release to the public.

## Available Formulae

* [datalevin](https://github.com/datalevin/datalevin): a simple, fast and versatile Datalog database.

## How do I install these formulae?
`brew install huahaiy/brew/<formula>`

Or `brew tap huahaiy/brew` and then `brew install <formula>`.

## Updating Datalevin

Run `./update-datalevin` after the latest GitHub release publishes
`dtlv-<version>-linux-amd64.zip` and `dtlv-<version>-macos-aarch64.zip`.
The script downloads the archives and regenerates `Formula/datalevin.rb` with
their SHA-256 checksums. It stops if either download fails.

The checked-in 1.2.10 formula retains that release's original asset names and
checksums until a release using the new naming scheme is available.

## Documentation
`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).

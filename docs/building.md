# Build Jugular

You need a Mac with Apple silicon and Xcode's command line tools.

1. Install Blood 0.0.23:

	```sh
	curl -fsSLO https://github.com/anomalyco/blood/raw/v0.0.23/tools/install/install.sh
	sh install.sh --version 0.0.23
	```

2. Build Jugular, copy it to Applications, and open it:

	```sh
	./build.sh install
	```

## Test a change

Run `blood check src` and `blood test`. Without `src`, `blood check` also reports errors in Blood's own `objc` package.

The app inside `build/Jugular.app/Contents/MacOS/jugular` has commands for testing:

- `--list` prints the open windows without their titles.
- `--bench` measures each step.
- `--snap FILE.png style=list` draws the panel with any settings.

## Make a release

You need a Developer ID certificate, `uv`, and a login for Apple's notary service.

1. Save the login: `xcrun notarytool store-credentials jugular`. To use another saved login, set `NOTARY_PROFILE`.
2. Change `version` in `package.blood`.
3. Run `./build.sh release`.

`build/release` then contains the disk image, its Homebrew cask, and `Jugular.zip`. Attach the disk image and the zip to a draft release on GitHub, with the tag `v` and the version, and then publish it. Installed copies update themselves from that zip. They accept only the Developer ID in `SIGNER` in `src/updates.blood`.

## Report a security problem

Report it [privately on GitHub](https://github.com/dibas-np/jugular/security/advisories/new), not in a public issue.

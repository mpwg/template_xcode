fastlane documentation
----

# Installation

Make sure you have the latest version of the Xcode command line tools installed:

```sh
xcode-select --install
```

For _fastlane_ installation instructions, see [Installing _fastlane_](https://docs.fastlane.tools/#installing-fastlane)

# Available Actions

## iOS

### ios tests

```sh
[bundle exec] fastlane ios tests
```

Run local tests

### ios verify_release

```sh
[bundle exec] fastlane ios verify_release
```

Check release prerequisites

### ios beta

```sh
[bundle exec] fastlane ios beta
```

Upload a TestFlight build

### ios release

```sh
[bundle exec] fastlane ios release
```

Upload an App Store build

### ios validate_screenshot_seed

```sh
[bundle exec] fastlane ios validate_screenshot_seed
```

Run the screenshot smoke test

----

This README.md is auto-generated and will be re-generated every time [_fastlane_](https://fastlane.tools) is run.

More information about _fastlane_ can be found on [fastlane.tools](https://fastlane.tools).

The documentation of _fastlane_ can be found on [docs.fastlane.tools](https://docs.fastlane.tools).

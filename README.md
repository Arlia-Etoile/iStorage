# iStorage

English | [简体中文](README.zh-CN.md)

A tweak that adds storage management to Settings > General > iPhone Storage, for jailbroken iPhones and iPads and for [iDroid](https://github.com/tiann/iDroid) (iOS running on an Android phone). It goes with [iFile](https://github.com/Arlia-Etoile/iFile), which is needed to open system folders from here.

**Tested on iDroid with iOS 27.2.1, on a Pixel 8. Not yet tried on an iPhone or iPad.** Names inside iOS differ between versions, so a feature may be missing on others.

## Features

- Offload, Storage and Uninstall in one card on each app's page.
- A storage page for each app with its sizes, Clear Data and Clear Cache. Touch and hold Clear Cache to choose more folders.
- Where the app and System Data keep their files: tap to open the folder in Files, touch and hold to copy the path.
- System Data: what it is made of, and a button that clears old logs, crash reports, caches and temporary files.
- Apple Intelligence: where its models are kept, and a way to delete them.


<!-- demo -->
## Feature by feature

Tested on iDroid with iOS 27.2.1 (Pixel 8). Not yet tried on an iPhone or iPad. Everything below as one document: [iStorage.pdf](docs/iStorage.pdf).

### App page

Offload, Storage and Uninstall in one card, and below it every folder the app uses with its size.

<img src="docs/app-page.gif" width="260" alt="App page">

### Clear Data and Clear Cache

Per app, with sizes. Both ask first and delete for good.

<img src="docs/clear.gif" width="260" alt="Clear Data and Clear Cache">

### Open a folder in Files

Tap a location to open it in Files (needs iFile). Touch and hold to copy the path.

<img src="docs/locations.gif" width="260" alt="Open a folder in Files">

### System Data

See what it is made of, and clear old logs, crash reports, caches and temporary files.

<img src="docs/system-data.gif" width="260" alt="System Data">

<!-- /demo -->

## Before you use it

- **Clear Data deletes the app's documents, settings and app groups for good.** Passwords in the keychain stay. If you also clear groups shared with other apps, those apps are closed and lose that data too.
- **Clear Cache deletes for good.** The app is closed, and its `tmp`, `Library/Caches` and `Library/Logs` are emptied completely. In folders of those names the app made elsewhere, databases and files changed in the last hour stay.
- If Apple's page lacks something the tweak needs, the page is left as it is.


## Install

Get the package from [Releases](https://github.com/Arlia-Etoile/iStorage/releases), or build it, install it with a package manager (Sileo, Zebra) and restart SpringBoard.

| Jailbreak | Package |
|---|---|
| rootless (Dopamine, palera1n rootless, iDroid) | `istorage_VERSION_rootless.deb` |
| roothide | `istorage_VERSION_roothide.deb` |
| rootful (palera1n rootful) | `istorage_VERSION_rootful.deb` |

It needs iOS 15 or later and ElleKit or another tweak loader. The libraries hold both arm64 and arm64e.

## Build

Linux or WSL, Python 3 and the Android NDK (29.0.14206865 was used); no Apple SDK is needed.

```sh
ANDROID_NDK_HOME=/path/to/ndk ./build.sh        # libraries only
ANDROID_NDK_HOME=/path/to/ndk ./build.sh deb    # and the three packages
```

The clean-up rules are tested in iFile's repository (`tests/test_clean.c`); `cleanlist.h` is the same in both.

`include/` holds the few declarations the build needs. They are not Apple's headers.

## License

Copyright (C) 2026 Arlia-Etoile. [PolyForm Noncommercial License 1.0.0](LICENSE):

- **Free** for personal and any other noncommercial use. You may change it and pass it on under the same terms; keep `LICENSE` and `NOTICE` with it.
- **Commercial use needs a paid license.** [Open an issue](https://github.com/Arlia-Etoile/iStorage/issues) to ask for one.

The source is public, but this is not an open source license. Versions released before 30 December 2026 stay under GPL-3.0-or-later.

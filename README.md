# KillControl

Kill every app with one swipe, for iOS 15 and later.

<p>
  <img src="Screenshots/switcher.png" width="240" alt="A lock badge on a protected app in the app switcher">
  <img src="Screenshots/alert.png" width="240" alt="KillControl asking before it kills all apps">
  <img src="Screenshots/settings.png" width="240" alt="KillControl's Behaviour settings">
</p>

## Features

- **Swipe down to kill all.** Swipe down on any card in the app switcher. KillControl can ask first.
- **Kill after lock.** Kill all apps, or only the ones you choose, when the device locks. You can limit it to the lock button, or add a grace period that unlocking cancels.
- **Rules.** When you open one app, kill others or open them in the background.
- **Whitelist.** Protect apps from being killed, in settings or by holding a card with one or two fingers. The app that's playing can be protected too. Protected apps have a badge in the app switcher, and swiping up on them can be blocked.

Settings from version 1 are kept.

## Dependencies

- [Comet](https://github.com/ginsudev/Comet) 2.0.1 or later
- GSCore 2.0.4 or later
- PreferenceLoader

## Building

You'll need [Theos](https://theos.dev), a recent Xcode, the iOS 26.5 SDK in `$THEOS/sdks`, `ldid` and [Shook](https://github.com/ginsudev/Shook), with Comet and GSCore in `$THEOS/lib`.

```bash
make package              # Rootful
make package ROOTLESS=1   # Rootless
```

`./release.sh` builds both for release.

## License

MIT. See [LICENSE](LICENSE).

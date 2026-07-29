# Watch Notetaker

Native Apple Watch notetaker frontend prototype. Mock recording and transcription only — no backend, networking, or real audio capture.

## Design source of truth

Figma section **Watch UI v2 · Minimal 2** (`34:216`):

https://www.figma.com/design/DLXWaqjTgR4gQgapkSQCxw/Apple-Watch-IRL-Notetaker-%E2%80%94-Watch-UI-v1?node-id=34-216

Screens: Record → Recording → Always On → Transcribing → Saved → Today → People.

## Open the project

```bash
open WatchNotetaker.xcodeproj
```

Regenerate from XcodeGen if needed:

```bash
xcodegen generate
```

## Run in the Watch simulator

1. Install a watchOS Simulator runtime in Xcode if prompted (Xcode → Settings → Platforms).
2. Select the `WatchNotetakerWatchApp` scheme.
3. Choose an Apple Watch simulator destination.
4. Press Run.

CLI (Watch app target only — works without a live simulator destination):

```bash
xcodebuild -project WatchNotetaker.xcodeproj \
  -target WatchNotetakerWatchApp \
  -sdk watchos \
  -configuration Debug \
  CODE_SIGNING_ALLOWED=NO \
  build
```

## Install on a physical Apple Watch

1. Open the project in Xcode.
2. Select your Team under Signing & Capabilities for the iOS and Watch targets (do not commit a team ID).
3. Pair the Watch, then run `WatchNotetakerWatchApp` on the paired device.

The Watch app is configured to run independently of the iPhone companion.

## What is mocked

- Microphone recording (no permission prompt, no AVFoundation capture)
- Transcription progress
- Conversation, Today, and People data

## Preview states

Open `WatchNotetaker/PreviewSupport/PreviewCatalog.swift` (and feature views) in the Xcode canvas for idle, recording, Always On, transcribing, completed, Today, People, and error states.

## Future integration points

- Replace `DemoRecordingController` conforming to `RecordingControlling`
- Keep `NotetakerDemoStore` state machine; swap mock timing for real recorder events
- Phone-side transcription can later live in the iOS target shell

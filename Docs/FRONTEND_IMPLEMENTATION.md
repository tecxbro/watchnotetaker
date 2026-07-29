# Frontend Implementation Notes

## Design source

Figma: [Watch UI v2 · Minimal 2](https://www.figma.com/design/DLXWaqjTgR4gQgapkSQCxw/Apple-Watch-IRL-Notetaker-%E2%80%94-Watch-UI-v1?node-id=34-216) (node `34:216`).

## Implemented screens

- Idle / Record (mic control only)
- Starting transition into recording
- Recording (timer, meeting label, pause, finish/waveform)
- Paused (same layout, resume + calm waveform)
- Always On (`isLuminanceReduced`)
- Transcribing (“Transcribing” / “You can leave the app”)
- Saved / completed conversation
- Today metrics (memories, follow-ups, people)
- People list (Celine, Alex, Unknown)
- Permission denied, recording failure, save failure
- Empty Today / empty People

## State transitions

`idle → starting → recording ⇄ paused → transcribing → completed → idle`

Failure states recover to `idle` via Try again / Done.

## Design tokens

Centralized in `WatchNotetaker/DesignSystem/`, extracted from Figma:

| Token | Value |
| --- | --- |
| Ink | `#15150f` |
| Cream | `#f8f2e2` |
| Sage / recording | `#b8c867` |
| Always On moss | `#252d20` |
| Beige / transcribing | `#e9dfc3` |
| Dark card | `#242620` |
| Follow-up accent | `#b8c867` |
| People accent | `#d7a66a` |
| Secondary text | `#6d6a60` |

Typography: SF system default; serif for timer and large editorial stats only.

## Accessibility

- Labels/hints/values on primary controls
- Reduce Motion (shorter transitions, static waveform)
- Always On reduced luminance layout
- Dynamic Type preview coverage

## Known visual differences from Figma

- Liquid Glass uses native SwiftUI `glassEffect` where available; exact material varies by GPU.
- Waveform is animated from Figma bar proportions, not a traced vector export.
- Status pill clock uses the live device/simulator clock.
- Asset catalog AppIcon is present on disk but excluded from the CLI build target when watchOS Simulator runtimes are unavailable (`actool` requires them). Open in Xcode with a Watch simulator runtime installed to compile icons normally.
- Store uses `ObservableObject` (PRD-allowed) so CLI builds work when Swift macro plugins are blocked by the agent sandbox.

## Future backend insertion points

- `RecordingControlling` / `DemoRecordingController`
- Store transition hooks in `NotetakerDemoStore`
- iOS companion target remains a placeholder

## Build and test commands used

```bash
xcodebuild -list -project WatchNotetaker.xcodeproj

xcodebuild -project WatchNotetaker.xcodeproj \
  -target WatchNotetakerWatchApp \
  -sdk watchos26.5 \
  -configuration Debug \
  CODE_SIGNING_ALLOWED=NO \
  ONLY_ACTIVE_ARCH=YES \
  ARCHS=arm64 \
  build
```

Unit tests require an available watchOS Simulator destination:

```bash
xcodebuild -project WatchNotetaker.xcodeproj \
  -scheme WatchNotetakerWatchApp \
  -destination 'platform=watchOS Simulator,name=<installed Watch>' \
  test
```

## Final build result

**BUILD SUCCEEDED** for `WatchNotetakerWatchApp` against `watchos26.5` (device SDK) on 2026-07-29.

# Watch Notetaker — Agent Rules

Non-negotiable rules for this repository.

## Product

- Native Apple Watch notetaker frontend prototype only.
- No transcription backend, networking, database, accounts, or real audio recording.
- Figma/screenshot design is the visual source of truth. Do not redesign screens.
- Opening screen: recording control only — no titles, instructions, or settings.

## Stack

- Swift + SwiftUI, watchOS 26+, Apple system fonts and SF Symbols only.
- No third-party packages, custom fonts, Inter, emoji icons, or web views.
- Liquid Glass via native SwiftUI APIs (`glassEffect`, `.glass` button styles) where designed.
- Serif system font only for timers and large editorial statistics.

## Architecture

- Keep a small `@MainActor` observable demo store and `NotetakerState` enum.
- No Clean Architecture, DI containers, coordinators, or networking layers.
- Mock recording/transcription timing; leave thin `RecordingControlling` seam for later.

## Navigation

- Idle: Digital Crown vertical scroll — Record → Today → People.
- While recording/paused/transcribing: prioritize recording experience; avoid accidental navigation away.

## Accessibility

- Labels, hints, values on interactive controls.
- Respect Reduce Motion, Always On (`isLuminanceReduced`), Dynamic Type, contrast, Reduce Transparency.

## Forbidden

- Onboarding, login, subscriptions, settings in main flow, LLM/API-key screens.
- Real AVFoundation recording, Speech, WatchConnectivity, analytics, CloudKit.
- Visible debug menus in production UI.
- Copying Granola branding.

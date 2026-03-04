# Universal Inbox

Capture anything, AI routes it to the right place.

## What is this?

Universal Inbox separates the act of capturing thoughts from organizing them. Dump anything into a single "scratch note" inbox, then batch-process with AI that classifies and routes each item to user-defined bins.

**Not another note app** — it's a capture + routing layer that works WITH your existing tools.

## Core Concept

```
Write anything → Close app → AI parses & classifies → Items disappear into bins
```

- **Capture**: < 5 seconds to dump thoughts and close
- **Process**: Automatic on close/idle — no button to press
- **Route**: AI categorizes based on YOUR defined bins, items fade away as they're routed
- **Next open**: Clean slate

## Platforms

- iOS (iPhone + iPad)
- macOS

## Project Structure

```
UniversalInbox/
├── Sources/
│   ├── UniversalInboxApp.swift    # App entry point, scene lifecycle
│   ├── AppState.swift             # Observable state, persistence, Keychain
│   ├── Models/
│   │   └── Models.swift           # Item, Bin, ItemStatus
│   ├── Views/
│   │   ├── ContentView.swift      # Root tab view
│   │   ├── CaptureView.swift      # Quick-capture text input
│   │   ├── BinsView.swift         # Inbox items + bin list
│   │   └── SettingsView.swift     # AI config (API key)
│   └── Services/
│       └── CloudKitManager.swift  # iCloud sync layer
└── Tests/
    ├── UniversalInboxTests/       # Unit tests (models, app state)
    └── UniversalInboxUITests/     # UI tests (capture, bins, launch)
```

## Tech Stack

- **UI:** SwiftUI (native iOS/macOS)
- **State:** `@Observable` (Observation framework)
- **Sync:** CloudKit (private database)
- **AI:** OpenAI API (GPT-4o-mini) — key stored in Keychain
- **Accessibility:** VoiceOver labels and hints throughout

## Status

**Paused** — Core capture/routing flow is functional. Maintenance only.

## Building

Open `UniversalInbox/UniversalInbox.xcodeproj` in Xcode. Schemes:

- `UniversalInbox_iOS` — iPhone/iPad
- `UniversalInbox_macOS` — Mac

Requires Xcode 16+ and an iCloud-enabled provisioning profile for CloudKit sync.

## License

TBD

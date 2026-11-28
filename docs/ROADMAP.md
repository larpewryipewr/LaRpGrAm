# LARPgram roadmap

## Phase 0 — UI prototype

- [x] Flutter app shell and sample chat list
- [x] Demo conversation with local message composition
- [x] Material You / Material 3 / Material 3 Expressive palette selector
- [x] Animated chat companion preview
- [x] Client-local wallpaper toggle
- [ ] Persist preferences on each device

## Phase 1 — Telegram connectivity

- [ ] Define a `MessagingRepository` interface and isolate UI from transport details
- [ ] Integrate TDLib behind a platform adapter
- [ ] Implement sign-in, verification-code flow, and session lifecycle
- [ ] Load real dialogs and message history
- [ ] Send and receive text and media
- [ ] Handle network errors, reconnection, and offline state

## Phase 2 — Personalization

- [ ] Add pet selection, animation states, and accessibility controls
- [ ] Add wallpaper gallery and subtle motion options
- [ ] Store wallpaper and pet preferences locally per account/device
- [ ] Ensure local decorations are never transmitted as chat content

## Phase 3 — Platform delivery

- [ ] Android packaging and signing setup
- [ ] iOS packaging and signing setup
- [ ] Windows installer
- [ ] Fedora package/distribution guidance
- [ ] Arch Linux package/distribution guidance
- [ ] CI builds and release artifacts per platform

## Product principles

- A user's wallpaper and pet are local presentation preferences.
- No credentials or Telegram session data belong in Git.
- The prototype must clearly distinguish sample content from live messages.
- Platform support is not complete until builds and smoke tests run on the target OS.

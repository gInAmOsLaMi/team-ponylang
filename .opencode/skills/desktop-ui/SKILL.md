---
name: Desktop UI
description: Design professional desktop workflows for Pony applications using a verified native toolkit binding, C FFI boundary, embedded WebView, or browser-based interface. Load for desktop UI architecture, lifecycle, accessibility, packaging, and real-platform testing.
compatibility: Pony, C FFI, Windows, Linux, GNOME, Wayland, X11, OpenCode V2
---

# Desktop UI

Choose the interface architecture from the application's workflow, accessibility needs, and release targets. This bundle does not verify a Pony desktop toolkit binding. Do not claim support for a toolkit or desktop from a successful build on one machine.

Read `references/frameworks.md` for architecture choices, `references/platforms.md` for the platform acceptance matrix, and `references/testing.md` for verification. Check current toolkit versions, Pony binding availability, native dependencies, and migration guides before installation.

## Workflow

1. **Define the desktop contract.** Name the windows, primary workflows, background work, tray/menu requirements, file access, offline behavior, update model, accessibility needs, and supported operating systems.
2. **Select the architecture.** Use a browser interface with a Pony backend when an embedded native shell is unnecessary. Use a native toolkit or embedded WebView only after a focused spike verifies the Pony binding or C FFI boundary, event loop, callbacks, resource ownership, and packaging.
3. **Resolve the design.** Run one bounded EGM review and one resolve. Record window/navigation states, UI-thread ownership, actor communication, worker cancellation, event payloads, FFI ownership, native dependencies, packaging, and focused platform tests.
4. **Build the UX system.** Use consistent typography, spacing, icons, focus, keyboard shortcuts, themes, error/empty/loading states, and scaling. Apply `web-ui-ux` and `icon-svg-design` to browser-based interfaces.
5. **Keep the UI responsive.** Run blocking work outside the UI thread and deliver typed result events through the toolkit's documented event model. Define shutdown so actors finish, FFI resources close, and the UI exits in order. Do not share unsynchronized mutable state with widgets.
6. **Secure the boundary.** Validate IPC, FFI inputs, file paths, and remote content. Disable development remote debugging in production, avoid unnecessary localhost listeners, and keep credentials out of front-end code and logs.
7. **Package per platform.** Supply application metadata, icons, desktop entries or Windows resources, and appropriate signing/installers. Do not treat an unsigned development binary as a trusted production release.
8. **Verify on real targets.** Test behavior, accessibility, lifecycle, packaging, and concurrent lifecycle paths on each claimed OS/display combination. Record unsupported combinations instead of claiming universal desktop compatibility.

## Non-negotiables

- Every window and action has a keyboard path, visible focus, accessible label, and usable error state.
- HiDPI, text scaling, long text, dark/light themes, and reduced animation are deliberate and tested.
- UI calls happen only through the toolkit's documented UI-thread/event model.
- Startup, close, cancel, reopen, and shutdown-after-error are tested, not assumed.
- Browser and UI tests do not replace real Windows, GNOME/Wayland, and X11 smoke tests when those targets are claimed.
- A browser page is not described as an embedded native shell, and an unverified Pony binding is not presented as a working toolkit.
- New behavior has focused tests and counterfactual failures before the clean full suite is accepted.

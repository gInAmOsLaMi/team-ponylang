# Desktop architecture choices

This bundle does not verify a Pony desktop toolkit binding. Confirm the current upstream project, license, maintenance state, native prerequisites, and Pony interoperability before choosing an architecture.

## Browser interface with a Pony backend

Use a browser or installable web application when the workflow does not require native window integration. A verified Pony HTTP library serves the interface and API. Apply `web-ui-ux`, `google-material-ui`, and `icon-svg-design` to the front end.

This approach reuses browser accessibility and testing tools. It does not by itself provide native menus, tray integration, an embedded WebView, or offline installation. Do not describe a browser page as a native desktop shell.

## Native toolkit through a verified Pony binding or C FFI

Use a native toolkit when native widgets, operating-system integration, or offline desktop behavior is a primary requirement. A spike must verify:

- toolkit initialization and shutdown on the intended thread;
- event callbacks into Pony without invalid reference-capability or ownership assumptions;
- Pony object lifetimes while native code retains pointers;
- native resource destruction and error propagation;
- text input, accessibility, scaling, clipboard, dialogs, and window lifecycle;
- native library discovery, linking, and packaging on every claimed target.

Read the Pony C FFI and FFI resource-lifecycle references in `pony-ref` before implementing the boundary. A successful function call is not evidence that callback lifetimes or shutdown are correct.

## Embedded WebView through a verified binding

Use an embedded WebView only when web UI reuse and a native application shell are both required. Verify the WebView's Pony binding or C API, UI-thread rules, navigation restrictions, IPC validation, remote debugging controls, cookie/storage behavior, and platform packaging. Apply the web security controls as well as the native lifecycle checks.

## Default selection

- **Browser workflow without native shell requirements:** Pony HTTP backend plus the smallest suitable front end.
- **Native operating-system integration:** a verified native binding or a focused C FFI spike before committing to implementation.
- **Web UI inside a native shell:** a verified WebView binding with separate native and browser security tests.
- **No verified binding or FFI evidence:** record desktop support as unresolved rather than substituting a toolkit for another language.

The default is a starting hypothesis, not a substitute for an architecture decision and a small platform spike.

# Sidebar Status Highlight for Tern

Theme-aware full-row status highlights and activity-based tab ordering for [Tern](https://github.com/stencil-hq/tern) **Side Tabs**.

## What it does

- **Full-row status washes** driven by Tern's native `data-st` states and active theme tokens (`--t1`, `--live`, `--warn`, `--bad`, `--ok`) — no hardcoded colors, automatically adapts to dark, light, and custom themes:
  - **Active tab**: Tern's native selection card with a firmer edge and bold title (never covered by status washes).
  - **Waiting** (`--warn`): amber wash + outline when an agent needs input or approval.
  - **Failed** (`--bad`): red wash + outline on failed agent turns.
  - **Working** (`--live`): animated sweep synced with Tern's title shimmer (plain running commands like editors or servers stay unmarked).
  - **Done** (`--ok`): subtle 7% wash for unread finished turns — noticeable at a glance without overpowering the active or working tabs.
  - Priority in split tabs: `active > waiting > failed > working > done`.
- **Activity-based tab ordering**: moves a tab to position 1 of its session when an agent starts working, asks a question (`waiting_input`), or finishes (`done` / `failed`). Focusing a tab never reorders it.

## Requirements

- **Tern 1.0.6+** (uses native `data-st="done"` and `--live` theme token).
- **Side Tabs** enabled (`Settings › Appearance › Interface style › Tabs → Side` or `Ctrl+Shift+\` / `⇧⌘S`) for the CSS highlights.

## Install

Install on the machine displaying Tern windows (window plugin half only):

```sh
tern plugin install github.com/erikfrish/tern-sidebar-status
```

Update to the latest version:

```sh
tern plugin install github.com/erikfrish/tern-sidebar-status --force
```

Remove:

```sh
tern plugin remove sidebar-status
```

> **Note:** Automatic tab reordering overrides manual tab order inside a session. If you connect to remote hosts, install this plugin on the local machine showing the windows.

## License

MIT

# Changelog

Releases of the gilitos92/tinycast fork. Each one names the
[abue-ammar/tinycast](https://github.com/abue-ammar/tinycast) version it is based on; upstream's own
changes are in its [releases](https://github.com/abue-ammar/tinycast/releases).

## [1.13.1] - 2026-12-09

Based on upstream v0.12.11.

### Changed

- **Respect Stage Manager** now keeps the strip of recent apps free whenever Stage Manager is on, on
  every display. Before, it did so only while the strip showed, so a window placed with one app open,
  with the strip slid away or with recent apps set to hide could end up under the strip later.

## [1.13.0] - 2026-12-05

Based on upstream v0.12.11.

### Added

- Window Management can leave Stage Manager's strip of recent apps free. With **Respect Stage
  Manager** on (the default), window commands, custom sizes, window layouts and rooms keep a 190-point
  strip free on the side where Stage Manager shows it, while it shows. Center stays centered on the
  whole screen unless the window would cover the strip. The width is adjustable in **Settings →
  Window Management** and in `settings.json`.

## [1.12.1] - 2026-11-09

Based on upstream v0.12.11.

### Changed

- The install steps no longer ask you to open Tinycast with Open Anyway or Terminal, because
  releases are now notarized. A copy still on 1.10.0 or older can't update by itself; install the
  latest DMG by hand.

## [1.12.0] - 2026-11-09

Based on upstream v0.12.11.

### Changed

- Tinycast is signed with a Developer ID and notarized by Apple, so a downloaded copy opens without
  a warning. After this update, macOS asks again for Accessibility and the other permissions
  Tinycast uses, because the app's signer changed.

## [1.11.0] - 2026-11-09

Based on upstream v0.12.11.

### Added

- Upstream's changes up to v0.12.11: chat presets that start an AI Chat from saved instructions, a
  model and tools; a reasoning effort picker for the OpenAI, Anthropic and Gemini APIs; calculator
  dates, time zones, split bills, interest, rounding and unit fractions; currency pairs without a
  connector; move-to-edge window commands and moving fullscreen windows between displays; bilingual
  dictionary entries; and OpenCode using the MCP servers set up in Tinycast.
- Clipboard History records copies that carry only HTML or only RTF.

### Changed

- An available update shows as a pill in the palette instead of a window, and installs when
  Tinycast quits. The Changelog menu item opens this fork's changelog.
- Exchange rates come from tinycast.dev instead of Raycast's private servers, once a day.
- The compact launcher's shadow uses upstream's native shadow instead of the fork's own redraw.
- This is the last self-signed release. From 1.12.0, releases are signed with a Developer ID and
  notarized by Apple, so a downloaded copy opens without a warning. Updating to 1.12.0 makes macOS
  ask again for Accessibility and the other permissions Tinycast uses.

### Fixed

- A text area no longer crashes Tinycast while SwiftUI measures it.
- The floating Notes window drags by its title bar again.
- Settings, AI Chat and command output menus show in a fullscreen Space.
- Toggle System Appearance names the appearance it switched to.
- Raycast extension forms keep fields that set `storeValue`, and `spawn` honours its `stdio` file
  descriptors.

## [1.10.0] - 2026-11-03

Based on upstream v0.12.6-beta.130.

### Added

- Type a command's whole alias, then press Space, to run it, as in Raycast. For example, `sn`
  Space opens Search Snippets if `sn` is its alias. Commands with inputs still jump into them.

### Fixed

- An alias is saved without spaces at its start or end, including from a backup. Before, a stray
  space could stop typing the alias from putting its entry first.

## [1.9.0] - 2026-11-03

Based on upstream v0.12.6-beta.130.

### Added

- Type the start of an alias, then press Space, to jump into its command's inputs, as in Raycast.
  It works only for a command that has inputs and an alias. Everywhere else, Space types a space.

## [1.8.1] - 2026-11-03

Based on upstream v0.12.6-beta.130.

### Fixed

- A `raycast://` link from a web page or another app asks before it runs an extension command, as
  built-in links do. Always Allow remembers the command with that exact input. An extension that
  opens another extension's link asks too, since the link may come from its data, such as a feed.
- A link's consent question shows exactly what will run, in a scrolling box with one row per
  parameter and hidden characters, line breaks and space runs spelled out. Run Once and Always
  Allow wait until you scroll to the end. Before, input past 160 characters was hidden, so a page
  could slip in an argument you never saw.
- An extension link that sets the same field twice is refused, and one passes on only the arguments
  its command declares.
- Adding snippets or quicklinks from a link shows every field of each one, not just its name.
- Your own quicklinks to extension links still run without asking.

## [1.8.0] - 2026-11-03

Based on upstream v0.12.6-beta.130.

### Added

- Upstream's changes since v0.12.3-beta.127: `tinycast://` deeplinks for every built-in command, with
  Copy Deeplink (⇧⌘C) and a prompt before an outside link runs a built-in command with input or one
  that acts outside Tinycast; an Expand thinking setting
  in Settings → AI; folders in the Search Files scope picker; and a direct way to configure an
  extension whose required preferences are missing.
- Raycast extensions get AES-GCM encryption, network interfaces, the user and group IDs, file owners
  and `SharedArrayBuffer`.

### Changed

- The compact bar uses native glass with no extra overlay, and its keyboard selection matches
  Spotlight.

### Fixed

- Upstream's audit fixes: Codex, Claude title generation, clipboard images, quicklink import, updates,
  translation and the camera panel no longer misbehave when cancelled or closed mid-task.
- OpenAI tool calls through MCP servers work again.
- A command's prompt shows while it waits for input, even without a line ending.
- An input method keeps the arrow keys, Return and Escape while composing text.
- Extension sign-in finishes cleanly when its task is cancelled.
- An unavailable Apple Intelligence is no longer described as downloading; it links to its settings.

## [1.7.2] - 2026-10-29

Based on upstream v0.12.3-beta.127.

### Fixed

- The compact launcher has a shadow again, so it stays visible over light windows at the clearest
  Liquid Glass setting.

## [1.7.1] - 2026-10-28

Based on upstream v0.12.3-beta.127.

### Removed

- The one-time cleanup of the retired Show favorites in compact mode setting, which ran in 1.7.0.

## [1.7.0] - 2026-10-28

Based on upstream v0.12.3-beta.127.

### Added

- Upstream's changes since v0.12.2-beta.125: a Spotlight-style compact bar with configurable shortcut
  buttons and keyboard navigation, file and folder favorites in the launcher, and an opt-in Notes menu
  bar item in Settings → Notes.

### Changed

- Compact is the window mode for anyone who never chose one; a saved Expanded choice is kept. The
  compact bar no longer shows favorites.
- The Hyper Key listens on its own thread, so a busy app no longer delays typing, and recovers more
  reliably when two copies of Tinycast run.

### Fixed

- Upstream's new test harnesses no longer leave a preferences file in `~/Library/Preferences` per run.

## [1.6.0] - 2026-10-27

Based on upstream v0.12.2-beta.125.

### Added

- AI emoji search, as in Raycast: in the emoji picker, type a word and press Tab to find emoji by
  meaning with Apple Intelligence. A search no emoji name or keyword matches asks it on its own.
  It runs only while AI is on in Settings → AI.

## [1.5.0] - 2026-10-27

Based on upstream v0.12.2-beta.125.

### Added

- `⌘[` and `⌘]` go back and forward, as in Raycast: in Notes through the notes opened this session,
  and in Quick AI through the saved chats. Both appear in the ⌘K actions while there is somewhere to
  go.

## [1.4.0] - 2026-10-23

Based on upstream v0.12.2-beta.125.

### Added

- Upstream's changes since v0.11.22-beta.121, among them native localization in eight languages,
  editing Clipboard History text entries in place (⌘E), custom request headers for AI connections,
  optional Dictation sounds and a Show animations setting.

### Changed

- Extension OAuth sign-in uses upstream's own `state` fix, which replaces the fork's.
- The fork's own text is translated into upstream's eight languages: emoji renaming, menu item pins,
  Clipboard History's Quick Look and the Notes action panel.

### Fixed

- `Scripts/update-from-upstream.sh` drops a `.github/` file that upstream newly added instead of
  stopping on it.
- The test harnesses no longer leave an empty preferences file in `~/Library/Preferences` on every
  run.

## [1.3.0] - 2026-10-19

Based on upstream v0.11.22-beta.121.

### Added

- The emoji picker can rename an emoji or symbol. Rename Emoji… (⌘E, or in the Actions menu) sets a
  name of your own, shown in the footer and searched beside the original name. Reset Name, or an empty
  name, brings the original back. Names travel with the configuration backup.

### Fixed

- Typing right after closing a dialog over the palette goes to the search field again, instead of
  nowhere.
- While a Japanese or Chinese input method is composing in a dialog, Return and Escape go to the input
  method instead of confirming or cancelling the dialog.

## [1.2.1] - 2026-10-17

Based on upstream v0.11.22-beta.121.

### Fixed

- Opening Quick Look in Clipboard History with ⌘Y no longer closes the palette and the preview with
  it.

## [1.2.0] - 2026-10-17

Based on upstream v0.11.22-beta.121.

### Added

- Clipboard History has Quick Look. Press ⌘Y, or pick Quick Look in the Actions menu, to see the
  selected entry in the system Quick Look panel. The arrow keys move through the history while it
  stays open, and ⌘Y or Escape closes it.

## [1.1.3] - 2026-10-17

Based on upstream v0.11.22-beta.121.

### Fixed

- Snippets from the palette or a hotkey, keyword expansion, and dictation no longer end a Finder
  rename. Before, the rename finished early and the text was saved as a `.textClipping` file.

## [1.1.2] - 2026-10-17

Based on upstream v0.11.22-beta.121.

### Fixed

- Pasting from Clipboard History or the emoji picker while renaming a file in Finder puts the text in
  the name. Before, Finder finished the rename early and saved the paste as a `.textClipping` file.

## [1.1.1] - 2026-10-16

Based on upstream v0.11.22-beta.121.

### Added

- Releases are published on GitHub with a DMG to download, and the README explains how to install
  and open it. Installed copies update themselves from those releases.

## [1.1.0] - 2026-10-16

Based on upstream v0.11.22-beta.121.

### Added

- Notes has Raycast's action panel: ⌘K opens a searchable list of everything the note window can
  do, each with its shortcut.
- ⌃X moves the open note to Trash, or the selected note in the note list, after a confirmation.

### Changed

- Link in Notes moved from ⌘K to ⌘L, matching Raycast.

## [1.0.2] - 2026-10-15

Based on upstream v0.11.22-beta.121.

### Fixed

- Signing in to an extension through Raycast's OAuth web redirect (the GitHub extension, for one)
  no longer ends on an "Application error" page; the sign-in returns to Tinycast.

## [1.0.1] - 2026-10-15

Based on upstream v0.11.22-beta.121.

### Added

- A notice at the top of the README that this is a modified fork, as AGPL-3.0 section 5(a) asks.

## [1.0.0] - 2026-10-15

Based on upstream v0.11.22-beta.121.

### Fixed

- Pasting from Clipboard History, the emoji picker or File Search lands in the app the palette was
  opened over; before, keyboard focus stayed on the closed palette and nothing was pasted.
- A paste from a palette opened over a Tinycast note goes into the note.

### Added

- Emoji search ranks whole words in an emoji's name above keyword-only matches, drops scattered-letter
  matches once a real word matches (`kiss` → 😘, no flags), and puts emoji you picked before first,
  last used first.
- The emoji picker's footer shows the selected emoji's name.
- Search Menu Bar Items can pin items per app: `⌘.` pins or unpins, `⌥⌘↑/↓` reorders, and pins lead
  the list in a Pinned section.
- `Scripts/install-local.sh` builds and installs the fork; `Scripts/update-from-upstream.sh` merges
  upstream, tests, installs and pushes.

### Changed

- The in-app updater reads this fork's releases, so an upstream release never replaces this build.

### Removed

- Upstream's GitHub workflows, issue and pull request templates, funding link and CodeRabbit config.

# How To Build Keyboard First Desktop Apps

HarmonyOS PC codelab: a notes workspace (search, list, editor) that works fully from the keyboard, with shortcuts, a focus group for the list, a visible focus box and focus restored after the list changes. Notes live in memory only. Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | HarmonyOS PC, `deviceTypes: ["2in1"]` |
| Language | ArkTS with ArkUI, Stage model |
| SDK | HarmonyOS 6.1.1(24), target and compatible (`build-profile.json5`) |
| Kits | ArkUI (`FocusController`, `ColorMetrics`, `LengthMetrics`), Input Kit (`KeyCode`), Basic Services Kit |
| Permissions | None |
| Tested on | HUAWEI MateBook Pro S and other HarmonyOS PC (2in1) devices |

## Layout

| Path | Role |
|---|---|
| `entry/src/main/ets/pages/Index.ets` | The whole screen: search row, notes list, editor, shortcuts and focus handling |
| `entry/src/main/ets/model/Note.ets` | `Note` class and `SAMPLE_NOTES` |
| `entry/src/main/ets/common/Logger.ets` | `hilog` wrapper |

## Keyboard map

| Key | Action |
|---|---|
| Tab / arrows | Move between panes / inside the notes list |
| Ctrl+N | New note, focus on the title |
| Ctrl+F | Focus on search |
| Ctrl+S | Save title and body into the selected note |
| Delete | Remove the focused note, focus the next one |
| Esc | Clear the search and focus the selected note |

## How focus works

- Ctrl shortcuts and Esc are `.keyboardShortcut` calls on the buttons; Delete is handled in `onNoteKey` (`KEYCODE_FORWARD_DEL`), so it works only when a note row has focus.
- Row ids are `note-<id>`; the list is one Tab stop through `focusScopeId('notesGroup', true)`.
- When a change rebuilds the list, set `pendingFocus` first: `onNoteAppear` and `onNoteFocus` move focus to that row. A direct `requestFocus` can fail because the row does not exist yet.
- Focusing a note selects it and loads it into the editor, replacing unsaved edits.

## Build and run

1. Open the repository root in DevEco Studio 6.1 or later; the first sync runs `ohpm install`.
2. Signing: `signingConfigs` in `build-profile.json5` is empty on purpose. Use File > Project Structure > Signing Configs > Automatically generate signature.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default` with the DevEco command line tools.
4. Run on a HarmonyOS PC or the 2in1 emulator with a hardware keyboard.

## Conventions

- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- The first line of `README.md` is the catalog index note; keep it first. README titles use "How To ..." with every word capitalized.
- Give every focusable component an `accessibilityText`, and show the shortcut in the button label.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`).
- License: MIT, `Copyright (c) <year> Explore-In-HMOS`.

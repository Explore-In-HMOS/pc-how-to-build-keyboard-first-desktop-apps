> **Note:** To access all shared projects, get information about environment setup, and view other guides, please visit [Explore-In-HMOS Index](https://github.com/Explore-In-HMOS/hmos-index).
>
> **Catalog:** See this project with related samples on the [catalog website](https://explore-in-hmos.github.io/projects/pc-how-to-build-keyboard-first-desktop-apps/), or [browse all samples](https://explore-in-hmos.github.io/). New here? Read the [introduction article](https://medium.com/huawei-developers/600-open-source-samples-for-building-harmonyos-apps-24bbb370caf6).

# How To Build Keyboard First Desktop Apps

This HarmonyOS PC sample demonstrates a notes workspace that is fully usable from the keyboard, built with ArkTS and ArkUI. Tab moves between the search bar, the notes list and the editor, arrow keys move inside the list, Ctrl+N, Ctrl+F, Ctrl+S and Esc are bound with keyboard shortcuts, Delete removes the focused note, and focus is put back on the right note after the list changes.

# Preview

<div>
  <img src="screenshots/1.png" width="24%" />
  <img src="screenshots/2.png" width="24%" />
  <img src="screenshots/3.png" width="24%" />
  <img src="screenshots/4.png" width="24%" />
</div>

# Use Cases

- Treat the notes list as one Tab stop and move inside it with the arrow keys
- Draw a visible focus box on the focused note
- Create, find and save notes with Ctrl+N, Ctrl+F and Ctrl+S shown on the buttons
- Delete the focused note with the Delete key and keep focus on the next note
- Clear the search with Esc and return focus to the selected note
- Give every focusable component an accessibility text

# Technology

## Stack

- **Languages**: ArkTS, ArkUI
- **Frameworks**: HarmonyOS Stage Model
- **Tools**: DevEco Studio, Hvigor
- **Libraries**:
    - `@kit.ArkUI`
    - `@kit.AbilityKit`
    - `@kit.InputKit`
    - `@kit.BasicServicesKit`
    - `@kit.CoreFileKit`
    - `@kit.PerformanceAnalysisKit`

## Required Permissions

- None

# Directory Structure

```
entry/
|   src/
|       main/
│   module.json5
│
├───ets
│   ├───common
│   │       Logger.ets
│   │
│   ├───entryability
│   │       EntryAbility.ets
│   │
│   ├───entrybackupability
│   │       EntryBackupAbility.ets
│   │
│   ├───model
│   │       Note.ets
│   │
│   └───pages
│           Index.ets

```

# Constraints and Restrictions

## Supported Device

- HUAWEI MateBook Pro S (HarmonyOS PC, 2in1)
- HarmonyOS PC (2in1) devices

# License

**How To Build Keyboard First Desktop Apps** is distributed under the terms of the MIT License.
See the [LICENSE](./LICENSE) for more information.

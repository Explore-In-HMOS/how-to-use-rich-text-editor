# How To Use Rich Text Editor

HarmonyOS smart watch codelab, a round-screen "Quick Note" editor on one scrollable page. Writing mode shows a `RichEditor` with bold, italic and underline toggles and six text colors (all through `setTypingStyle`), plus Get Selection / Set Selection buttons. Drawing mode swaps in a `Canvas` with a color and brush size picker, finger drawing as dots, Clear Canvas and an "Add Path" button that strokes a fixed `Path2D` curve. Below both, an `XComponent` surface with a Start Analyzer button (`startImageAnalyzer`) and a Secure toggle. Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | Smart wearable (HarmonyOS watch), `deviceTypes: ["wearable"]` |
| Language | ArkTS with ArkUI, Stage model, single page (`QuickNoteEditor`) |
| SDK | Target HarmonyOS 6.0.1(21), compatible 5.1.0(18) (`build-profile.json5`) |
| Kits | ArkUI (`promptAction`, `RichEditor`, `Canvas`, `XComponent`) |
| Permissions | None |
| Third-party packages | None |
| Tested on | Huawei Watch 5 |

## Layout

| Path | Role |
|---|---|
| `entry/src/main/ets/pages/Index.ets` | The whole app: header (mode toggle, title, save), writing or drawing panel, embedded surface panel |
| `entry/src/main/module.json5` | Module config, wearable only |
| `screenshots/` | README previews |

## What is real and what is a stub

| Feature | State in code |
|---|---|
| Bold / italic / underline / text color | Real, `RichEditorController.setTypingStyle` (affects text typed after the toggle) |
| Get / Set Selection | Real, `getSelection()` and `setSelection(0, 5)` |
| Drawing | Real; each touch point is a filled circle stored in `drawingPoints` and redrawn on clear |
| Save (floppy icon) | Toast only; the note is not stored anywhere |
| Cut | `onCut` shows a toast; no clipboard code |
| Secure toggle | Flips `isSecureMode` and shows a toast; nothing else reads it |
| Start Analyzer | Calls `startImageAnalyzer` on an empty `XComponent` surface |

- The canvas background is filled for 280 x 200 while the `Canvas` is 220 high; redraw areas use fixed sizes, not the measured size.
- Layout is round-screen oriented: a full-size `Circle` background and a `Scroll` with side padding.

## Build and run

1. Open the repository root in DevEco Studio 6.0 or later (API 21 target; README: 5.1.0.842).
2. Signing: `signingConfigs` in `build-profile.json5` is empty on purpose. Use File > Project Structure > Signing Configs > Automatically generate signature, or a manual profile with the watch UDID.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default`.
4. Run on a watch or the emulator. Device setup: [Run on a Smart Wearable](https://github.com/Explore-In-HMOS/hmos-index/blob/main/docs/GETTING_STARTED.md#5-run-on-a-smart-wearable).

## Conventions

- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- The first line of `README.md` is the catalog index note; keep it first. README titles use "How To ..." with every word capitalized.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`).
- License: MIT, `Copyright (c) 2025 Explore-In-HMOS`.

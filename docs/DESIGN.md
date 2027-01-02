# Design

How the interface looks and which parts to build it from. The colors and sizes are in [tailwind.config.js](../frontend/tailwind.config.js) and [globals.css](../frontend/src/app/globals.css).

## Principles

- **Layers differ by lightness.** The window, a card, a selected item: each is lighter than what is behind it, with a thin light border. No shadows on cards, no gradients, no colored panels. The one exception is the [light](#light) of a meeting that is recorded or processed.
- **The window is translucent on macOS.** It takes its tint from the wallpaper. Never put an opaque full-size background on a page. Windows and Linux get an opaque window.
- **Color has a meaning.** Blue is a switch, a selected choice or the main button. Red is recording or deleting. Speakers have their own colors. Everything else is white with some opacity. Only the [mark](#logo) of the app is copper.
- **Weight and brightness show what matters**, not size. Most text is 13 px.
- **Dialogs and settings open over the dimmed window.** The page behind keeps its state.
- **Text must be readable.** At least 4.5:1. `ink-faint` is only for decoration and disabled things.

There is a dark and a light theme, and the choice to follow the system ([theme.ts](../frontend/src/lib/theme.ts)). Every color that depends on the theme is a variable in [globals.css](../frontend/src/app/globals.css): a new one needs a value in both. In the light theme cards are white, and what is chosen is darker than its card. The windows over other programs are always dark.

## Colors

| Token | Use |
| --- | --- |
| `bg-sidebar`, `bg-surface` | The two parts of the window. Set once, in the layout |
| `bg-card` + `border-line` | Cards |
| `bg-control` + `border-line` | Fields of choice inside a card: selects, segmented controls |
| `bg-[var(--field)]` + `border-line-strong` | Text fields |
| `bg-hover` | A row under the pointer |
| `bg-raised` | The selected item, secondary and round buttons |
| `bg-popover`, `bg-modal` | Menus and dialogs. Opaque |
| `text-ink`, `text-ink-muted`, `text-ink-faint` | Main text, secondary text, decoration |
| `brand`, `danger`, `ok`, `warn` | `DEFAULT` is a fill under white text, `-ink` is text or an icon, `-soft` is a background. `brand-bright` for switches and progress |
| `keycap` with `shadow-keycap` | Keys of a shortcut |

Do not use the palette of Tailwind (`gray-600`, `blue-50`, `white`). `text-white` is right only on a filled button.

## Text

`text-2xs` 10, `text-xs` 11, `text-ctl` 12, `text-sm` and `text-base` 13, `text-lg` 15, `text-xl` 20, `text-2xl` 26 px. Titles of pages and dialogs are `text-sm`/`text-lg font-semibold`, titles of groups `text-sm font-medium`. Use `tabular-nums` for times. Sentence case, no capitals, no emoji as icons.

The interface is not selectable. Add `selectable` to what people said or wrote: transcripts, summaries, answers, paths, errors.

## Building blocks

| Component | Use |
| --- | --- |
| [PageHeader](../frontend/src/components/ui/page-header.tsx) | Top 50 px of every page: title, back button, round buttons on the right. Moves the window |
| [SettingsGroup, SettingsRow, SettingsBlock](../frontend/src/components/ui/settings-group.tsx) | A titled card with rows: label and description on the left, one control on the right. `footer` is small text below the card. The same file has `SettingsLoading` and `SettingsError` |
| [Button](../frontend/src/components/ui/button.tsx) | `default` one main action, `secondary` next to it and in lists of models, `outline` inside a settings row, `ghost`, `destructive`, `glass` for round buttons in a header, with a text only if they open a part of the page |
| [Tabs](../frontend/src/components/ui/tabs.tsx) | A segmented control: two to four short choices. The background of the chosen one slides to the next |
| [ModeTabs, ModePicker](../frontend/src/components/Dictation/ModeTabs.tsx) | Tabs for what the user has made, with any number of them: one line that scrolls sideways, then a button for a new one, and a list of all with a search. The setup of the chosen one is below, not on a second page |
| [Select](../frontend/src/components/ui/select.tsx), [Switch](../frontend/src/components/ui/switch.tsx), [Input](../frontend/src/components/ui/input.tsx), [Textarea](../frontend/src/components/ui/textarea.tsx) | Controls, 28 px high. Beside the round buttons of a header a select looks like them: `rounded-full`, `bg-raised`, `shadow-glass` and no border, see [RecordingHeader.tsx](../frontend/src/app/_components/RecordingHeader.tsx) |
| [StepSlider](../frontend/src/components/ui/step-slider.tsx) | A few choices that go from less to more, with the name of the chosen one beside it |
| [Messages](../frontend/src/components/Messages.tsx) | What `toast` of sonner shows, at the top in the middle. One line if possible: what happened, such as “Could not open the link”, without a point at the end and without the text of an error. Below it, in small letters, why and what to do. At most one button, for what one would do next. Only the icon has a color, and what only tells something has no icon |
| [Dialog](../frontend/src/components/ui/dialog.tsx), [ConfirmationModal](../frontend/src/components/ConfirmationModel/confirmation-modal.tsx) | Instead of `alert`, `confirm` and hand-made overlays |
| [ModelList, ModelRow, ModelStar](../frontend/src/components/ModelList.tsx) | Models to download, choose and delete, with speed and accuracy. The star puts one first in the lists of the modes. All lists together are in [ModelLibrary](../frontend/src/components/ModelLibrary.tsx) |
| [ShortcutRow](../frontend/src/components/Settings/ShortcutRow.tsx) | A settings row with a field that takes a keyboard shortcut and shows it as keycaps |
| [SearchSelect](../frontend/src/components/SearchSelect.tsx), [ApiKeyInput](../frontend/src/components/ApiKeyInput.tsx) | A select with search for long lists, a field for a secret |
| [JobProgress, JobError](../frontend/src/components/shared/JobState.tsx) | A long job inside a dialog |
| [SoundBar](../frontend/src/components/shared/SoundBar.tsx) with [usePlayer](../frontend/src/hooks/usePlayer.ts) | The player for meetings and dictations: play, a wave of thin upright lines, the time. `box` is as wide as its card, `pill` floats over a page. The hook makes sure that only one sound is heard |
| [PlayButton](../frontend/src/components/People/SamplePlayer.tsx) with `useSamplePlayer` | A short sound in a row of a list, without a wave: play and stop. Nothing is played while something is recorded or a dictation listens |
| [IconTile](../frontend/src/components/ui/icon-tile.tsx) | A colored square with an icon in menus and lists |
| [ProgramIcon](../frontend/src/components/Dictation/ProgramIcon.tsx), [MeetingProgram](../frontend/src/components/Meetings/MeetingProgram.tsx) | The icon of an installed program, or a plain window in the same size, also while it loads. Of a dictation or a meeting it stands with the name before the time, or below the text where the time has a column of its own, and a long name gives way |
| [SpeakerAvatars](../frontend/src/components/SpeakerAvatars.tsx) | Circles with first letters |
| [TaskRow](../frontend/src/components/Tasks/TaskRow.tsx), [TaskList, KeepsFocus](../frontend/src/components/Tasks/TaskList.tsx) with [useTicked](../frontend/src/components/Tasks/taskActions.ts) | A task is the same in every list, and is changed in its place. `TaskList` is a card with rows. One `KeepsFocus` is around all lists of a page: if a row goes or moves to another list, the focus goes with it, or to the row in its place. With the hook a task that is ticked off stays where it is, so that a wrong click can be taken back. `isShort` is for a place where the tasks are not the only thing: one line without the menu, with the name and a short day at the right |
| [time.ts](../frontend/src/lib/time.ts) | Durations, days and groups by day |

## Summary

A [summary](MEETINGS.md#the-summary) is read at a glance: on the first screen of a panel that is 480 px wide are the sentence, the tasks and most of the facts. Its text is a document of BlockNote, and its look is in [globals.css](../frontend/src/app/globals.css).

- **The first paragraph** has 15 px, and everything else 13 px in lines of 20 px. Headings are small titles like those of groups: 11 px, `text-ink-muted`.
- **The time of a fact** stands at the right edge, 11 px and `text-ink-muted`, in the line where the fact begins.
- **The tasks** are a card with at most five rows of one line. They stand over a place that the editor leaves for them, and not inside of it. So its styles do not reach them, and nothing that one does with them can change the text. They follow the first paragraph. In an e-mail they stand above everything.
- **Nothing that is only shown may get into the document.** What a summary has besides its text is drawn by [summaryParts.ts](../frontend/src/components/AISummary/summaryParts.ts). To look at a summary never makes it a changed one.
- **The buttons over selected text** have to fit into the panel, so there are none for the alignment and the colors. Markdown has neither. They go with Escape and with a click elsewhere.
- **Nothing stands beside a block**, and nothing in it is dragged to another place. Only a table has its handles, for the menus of its rows and columns. Tauri takes every drop in the window, for files that are imported, so the page never gets one.
- **Tables** come only from older versions and from templates that ask for them. They have 12 px, thin lines between the rows and none between the columns, and scroll in their own box if they do not fit.

## Notes

[Notes](MEETINGS.md#your-notes) are a page to write on, without a frame, also while something is recorded. They share their look with a summary, and the file with it.

- **Every line has 13 px**, also the first one, and all headings are the small ones.
- **The time of a line** stands at the right edge, as in a summary. Where it leads nowhere, it is plain text: while something is recorded, and if the transcript has no times.
- **The time is no text.** It is an attribute of its line, so it goes wherever the line goes in these notes, and is not in the way while one writes. [noteLines.ts](../frontend/src/components/Notes/noteLines.ts) gives it to the line and draws it, and [notesText.ts](../frontend/src/lib/notesText.ts) writes it at the end of the line when the notes are saved.
- **Nothing opens over the text.** There is no menu, no handle and no button over selected text. A mark at the beginning of a line does everything.
- **Notes are as high as the room that they have.** A click anywhere below the text goes to its end. To open them does not take the focus.
- **Who gets them** stands in small letters below the placeholder, and later behind the `Info` button beside the title.
- **The editor rests while nobody types.** The page of a recording is drawn again every second, so [NotesField.tsx](../frontend/src/app/_components/NotesField.tsx) gives the editor only what stays the same.

## Light

A light at the lower edge of the window belongs to one thing only: a meeting that is recorded or processed. Do not use it for a download, a dictation or an empty page. It has no setting, and Claude has no color of its own in it.

It is made of two streams, blue for the user and green for the others, in both themes. [meetingLight.ts](../frontend/src/lib/meetingLight.ts) has its numbers, [MeetingLight.tsx](../frontend/src/components/MeetingLight/MeetingLight.tsx) draws it with WebGL, and [architecture.md](architecture.md#the-light-over-a-meeting) says who decides what it shows.

| Mood | When | Height of a stream, in parts of the window | Pictures a second |
| --- | --- | --- | --- |
| `voice` | Home shows a recording that is not paused | From 1.2% in silence to 4% with the loudest voice, each side by its own voice | 24 |
| `strip` | Something is done with a meeting, and there is no veil | 3.5 to 5.5% | 24 |
| `write` | The text of a new meeting is written: small ripples | From 13 to 43%, by how much is done, and it breathes a little | 60 |
| `voices` | The speakers are looked for: the streams speak in turn | The same | 60 |
| `summary` | The summary is written: the streams flow together | The same | 60 |
| `rise`, then `fade` | Everything is ready. It fills the window in 1.35 seconds and goes out | All of it | 60 |
| `off` | Everything else | | None |

- **It holds nothing up and hides nothing.** The result waits only for the rise. An error, a question and what leaves the computer have their words above the light, with their buttons.
- **The page is hidden, not covered.** While a new meeting is processed, a veil stands in place of its page: what is done in 24 px, the names of recognized people, and **Show the text**. A background for it would make the window opaque.
- **There is a veil only if somebody waits**: after a recording that they have seen stop, and after a click on **Summary** in a meeting that has none. Whatever else is written or looked for has the strip. Another summary in place of an old one has no veil, because the old one can still be read.
- **What floats over the light is opaque**, because the light can be behind it. The buttons are pills with `bg-popover`, `border-line-strong` and `shadow-float`, also under the pointer. The names are pills with 17% of the color of their speaker in `--floating`.
- **It costs little.** A recording takes hours, so the canvas of `voice` and `strip` covers only the lower 30% of the window: with each picture the window is put together anew where the canvas is. Nothing is drawn while the window cannot be seen.
- **It can stand still.** With reduced motion it only changes its height when more is done. Without WebGL it is a plain gradient that stands still too.

The wave in the header of a recording has the colors of the first two speakers, blue and green too, and does not move in silence.

## Settings

The sections and their order are in [sections.ts](../frontend/src/components/Settings/sections.ts). The first five are for everybody, **Meetings** has what only recordings and their texts need, and **Advanced** is for the rest. A new setting goes where people would look for it, and into one section only:

- All keys are in **Shortcuts**, except those of a mode, which are in the mode.
- A section that needs macOS as a whole is not in the list on other systems.
- A setting that needs another one says so in its description. If that one is in another section, the description names the place.

Texts and documents write a place as `Settings > Sound > Microphones`. A [test](../frontend/tests/components/settings-sections.test.tsx) looks for each of them, and has the list of all rows.

## Logo

The pictures are in [scripts/logo](../scripts/logo), and [make-icons.swift](../scripts/logo/make-icons.swift) makes all icons of the app out of them. [Mark.tsx](../frontend/src/components/Mark.tsx) has the mark for the interface:

- `Mark` next to text, without lines. It is drawn on a grid of 14: only 14 or 28 px.
- `LargeMark` from 64 px, engraved. It has one picture for dark and one for light grounds.

The icon of the app has three pictures of the mark: with many lines from 512 px, with fewer at 128 and 256 px, and without lines up to 64 px, where lines would only be a blur. In [tauri.conf.json](../frontend/src-tauri/tauri.conf.json) the small icon is the first one, because Linux takes that for its tray.

In the menu bar the mark is a template picture, so that macOS gives it its color. The [dot](../frontend/src-tauri/recording-window/MenuBar.swift) in its upper right corner tells what the app does.

The mark is copper: `#e8935a` on dark and `#8c4217` on light grounds, which is `text-logo`. The icon has the ground `#14100e`. Do not use this color for anything else, and do not use the mark as a decoration.

## Sizes

| Part | Size |
| --- | --- |
| Sidebar | 200 px, items 35 px high, radius 12. Hidden while Home shows a recording and while a veil is there. The page below the veil keeps its place |
| Header | 50 px. On macOS the window buttons are over the sidebar. Without it the header leaves 84 px for them |
| Recording | Two halves with a line between them: title and notes, and the live text. The title has 20 px, and neither it nor the notes have a frame |
| Card | radius `rounded-card` (18), padding 16; rows at least 46 px high, a line between them |
| List of cards | 8 px between cards |
| Column of text or cards | at most 720 px wide, centered |
| Dictations | an open one has the color of raised things and is 6 px wider on both sides than the closed ones. Its text stays where it is |
| Player | 46 px high. A wave has a line every 3 px: 1 px wide and up to 18 px high in a card, 2 and 26 px in the floating one, which is 16 px above the lower edge |
| Buttons, selects, fields | 28 px high, radius 8 |
| Dialog | radius 16, padding 20 |
| Smallest window | 860 x 560 |

## States

Every list and page needs its own empty, loading and error state: one short sentence about what is there or what went wrong, and the action that helps. Loading is a small spinner (`Loader2` with `animate-spin`) with text. Disabled controls are 40% opaque. Focus is a 2 px blue ring, only for the keyboard. Long titles are cut with `truncate` and shown whole in `title`. The operating system setting to reduce motion is respected. Messages (`toast`) appear below the header, and in a meeting below its toolbar. Do not repeat in a message what the page shows itself: a changed setting, a finished summary, or what the veil over a meeting has told.

**Summary** in a meeting has no empty state. Its button writes the first summary itself, and the tooltip says who gets the transcript for that.

What floats over the lower end of a page covers nothing: the page says in the variable `--player` how much room it needs, and what scrolls there ends above it.

Animations are short (150 ms, 200 ms where a height changes) and only show what changed. Pages do not fade in, but another section of the settings or another mode does. Only the [light](#light) takes longer: its words change in 600 ms, and a finished meeting comes out of it in 900 ms. What closes keeps its content until it is closed. With reduced motion [globals.css](../frontend/src/app/globals.css) stops everything in CSS; code that moves something itself asks `isMotionReduced` first. So the light stands still, the words of a recording do not sink into it, and a finished meeting is there without the rise. What moves without an end, like the dot of a recording, does it in a few steps a second: macOS draws the whole window anew for each picture.

<div align="center">
    <picture>
        <source media="(prefers-color-scheme: dark)" srcset="frontend/public/logo-dark.svg" />
        <img src="frontend/public/logo-light.svg" width="128" height="128" alt="" />
    </picture>
    <h1>Tandem</h1>
    <p>Records meetings, writes down what was said and summarizes it. On a Mac it also writes what you dictate into any program.</p>
</div>

<p align="center">
    <img src="docs/images/home.png" width="750" alt="The start page of Tandem in the dark theme" />
</p>

Tandem is a desktop app. It turns speech into text on your computer, unless you choose a company for that. It is open source and needs no account.

## What it does

**Meetings.** Tandem records your microphone and the sound of the computer, so it does not matter in which program a call is held. It also records a talk in one room. The text appears while people speak. Your notes stand beside it, and the summary takes them into account.

<p align="center">
    <img src="docs/images/recording.png" width="750" alt="Tandem while it records a meeting: notes on the left, the text on the right, and a line of light at the lower edge" />
</p>

After the stop a light rises while Tandem finishes the text and, if you like, tells the voices apart and writes a summary. The finished meeting comes out of it, with the recording, the transcript, your notes and the summary.

<p align="center">
    <img src="docs/images/light.png" width="750" alt="The light in Tandem after a recording, while it writes the summary, with the names of the people it has recognized" />
</p>

<p align="center">
    <img src="docs/images/meeting.png" width="750" alt="The page of a finished meeting in Tandem" />
</p>

**People.** Give a speaker a name, and this person gets [a page](docs/SPEAKERS.md#people) with everything that they have said in your meetings. If you let Tandem remember a [voice](docs/SPEAKERS.md#voices), it recognizes this person in later meetings. The voices stay on your computer. Ask people first: a voice tells who somebody is.

<p align="center">
    <img src="docs/images/people.png" width="750" alt="The page of a person in Tandem, with what they have said in several meetings" />
</p>

**Tasks.** After a summary Tandem lists what was agreed in the meeting: [who does what until when](docs/TASKS.md), with a link to the place where it was said. What is wrong is corrected or removed with a click, and stays so. On a Mac a task goes into Reminders if you want that.

<p align="center">
    <img src="docs/images/tasks.png" width="750" alt="The page Tasks in Tandem, with what is due today and in the next days" />
</p>

**Dictation** (macOS). Press Option+Space in any program, speak, and press it again: the text appears where the cursor is. [Modes](docs/DICTATION.md#modes) decide what happens to it. One writes down what you say, others make a message, a mail or a note of it with a language model. A mode can belong to a program or a site.

<p align="center">
    <img src="docs/images/modes.png" width="750" alt="The page for the modes of dictation in Tandem" />
</p>

There is more, some of it [only on a Mac](#what-works-where):

- [Speakers](docs/SPEAKERS.md): who said what, for every new recording if you like, and how exact that is.
- [Calls and calendar](docs/CALLS.md): Tandem can offer to record when a call starts, and remind you of the next meeting.
- [Recording window](docs/RECORDING_WINDOW.md): a small window over all programs that shows and controls a recording or a dictation.
- [Meetings later](docs/MEETINGS.md): continue one, import sounds, videos and transcripts, write the text again with another model, share it as a Markdown file.
- [Summaries](docs/MEETINGS.md#templates-of-summaries) with your own templates. They come from a built-in model or Ollama on your computer, from [your Claude Code](docs/CLAUDE_SUMMARIES.md), or with your key from Anthropic, OpenAI, Google (Gemini), xAI (Grok), Groq, OpenRouter or a server that is compatible with OpenAI.
- [Claude](docs/CLAUDE_CONNECTION.md) can read your meetings and tasks if you allow it, and you can [discuss one](docs/CLAUDE_SUMMARIES.md#discuss-a-meeting-in-the-claude-app) in the Claude app.
- [Coding agents](docs/AGENTS_BY_VOICE.md): answer Claude Code, Codex and others by voice while you work in another program.
- [Vocabulary](docs/DICTATION.md#vocabulary): names and terms that have to be spelled right, and texts that are written instead of a word.
- [Command line](docs/DICTATION.md#command-line), with [commands for Raycast, Alfred and Shortcuts](scripts/launchers/README.md).

## What works where

| | macOS 14.2 or later | Windows | Linux |
| --- | --- | --- | --- |
| Recording the microphone and the sound of the computer | yes | yes | yes, with PulseAudio or `pipewire-pulse` |
| Live transcript, speakers, people, notes, summaries, tasks | yes | yes | yes |
| Import, continuing a meeting, saving it as Markdown | yes | yes | yes |
| Claude reads meetings | yes | yes | yes |
| Dictation, modes and vocabulary | yes | no | no |
| Recording window, offers to record calls, calendar | yes | no | no |
| Coding agents by voice, command line | yes | no | no |
| Sharing menu, tasks in Reminders, discussing a meeting in the Claude app | yes | no | no |
| Keys of companies | in the keychain | as plain text in the database | as plain text in the database |

Tandem is developed and tested on a Mac with Apple silicon. The columns for Windows and Linux say what the code is made for. **Nobody has tested the current state there.**

## Models for speech

These run on your computer. The first setup downloads Parakeet version 3, and the others can be downloaded in **Settings > Models**.

| Engine | Languages | Download | License of the models |
| --- | --- | --- | --- |
| Parakeet | 25 European languages, or only English with version 2 | 670 MB | CC BY 4.0 |
| Whisper | 99 | 31 MB to 3 GB, 12 models | MIT |
| [TinyASR](docs/TINYASR.md) | more than 70, in 38 models for one language or a few | 29 to 38 MB for each | GPL 3.0 or later |
| [Cohere Transcribe 2](docs/COHERE.md) | 14, without Russian | 546 MB, or 2.3 GB for the large model | Apache 2.0 |

With a key of yours, Deepgram, ElevenLabs, OpenAI or Groq can write a dictation or a finished meeting instead. The live transcript of a meeting always comes from your computer.

## What stays on your computer

Recordings, transcripts, dictations and settings are files on your computer. Tandem collects no usage data and has no server of its own. It downloads the models from Hugging Face, and asks GitHub once a day for a new version if you allow that. Anything else is sent only if you choose a service for it: a company for speech gets the sound, and one for texts gets the transcript of a meeting with your notes, once for the summary and once for the tasks, or what you have dictated and what the mode may see, such as the text around the cursor. If you let Claude read your meetings, what it reads goes to Anthropic. The [privacy policy](PRIVACY_POLICY.md) has the details.

## Install

### macOS

The download is for Macs with Apple silicon and macOS 14.2 or later.

1. Download the disk image, whose name ends with `.dmg`, from the [latest release](https://github.com/Gaivoronsky/tandem/releases/latest).
2. Open it, and drag Tandem into the folder Applications.
3. Open Tandem there, and [allow its first start](#the-first-start).

It is also possible to [build Tandem from the source code](docs/BUILDING.md#macos). Do you have meetings in the original [Meetily](https://github.com/Zackriya-Solutions/meetily), or in a Tandem that you have built before? Tandem does not see them by itself, but it can [go on with a copy](docs/MEETINGS.md#meetings-of-another-app).

#### The first start

**Apple has not checked this app.** That needs a paid membership, which Tandem does not have. So macOS cannot tell who has made the app or whether it is harmful, and it refuses the first start. Apple [advises against](https://support.apple.com/guide/mac-help/open-a-mac-app-from-an-unknown-developer-mh40616/mac) opening such apps. If you trust this repository, you can allow it:

1. Open Tandem once. macOS says that it cannot check the app. Choose **Done** there, not **Move to Trash**.
2. Choose **Apple menu > System Settings**, then **Privacy & Security**, and scroll down to **Security**.
3. Select **Open Anyway**. The button is there for about an hour after you have tried to open the app.
4. macOS warns once more. Confirm that you want to open Tandem, and enter the password with which you log in to your Mac.

At the first start macOS asks for these permissions, each after a click in the setup:

| Permission | What it is for |
| --- | --- |
| Microphone | Your voice in meetings and dictations |
| System audio | The other people in a call. Dictation works without it, unless a mode also takes the sound of the Mac |
| Accessibility | Putting the dictated text where the cursor is, and keys that work alone, such as Right Command. Without it the text is copied |

#### Updates

Since version 0.8 Tandem can [look for a new version](docs/UPDATES.md) once a day, if you allow it, and replace itself after a click. It asks for that on Home, and **Settings > Application > Look for a new version once a day** changes it. An update is installed only if it is signed by the makers of Tandem.

An older version has to be replaced by hand: quit Tandem and put the new one into Applications in place of the old one. Your meetings and settings stay. That also works later if you like it better. GitHub can tell you about new versions then: choose **Watch > Custom > Releases** at the top of [this page](https://github.com/Gaivoronsky/tandem).

An older Tandem cannot open the meetings any more after an update, so copy the [folder with all data](docs/MEETINGS.md#folder-with-all-data) first if you may want to go back. Without the membership macOS takes every version for another app. So it asks for the permissions again, and once whether Tandem may use its API keys in the keychain. After an update by hand it can refuse the first start again.

### Windows and Linux

There is no download for these. You build Tandem from the source code, see [Building on Windows](docs/BUILDING.md#windows) and [Building on Linux](docs/building_in_linux.md).

## Documents

The first eleven are also in the help of the app.

| Document | What is in it |
| --- | --- |
| [Dictation](docs/DICTATION.md) | Keys, modes, models, vocabulary, history, command line |
| [Meetings](docs/MEETINGS.md) | Folders, the text of a recording, notes, templates, continuing, importing, sharing |
| [Speakers](docs/SPEAKERS.md) | Who said what, how exact that is, and the people of all meetings |
| [Tasks](docs/TASKS.md) | What is found in a meeting, how to correct it, Reminders, what is sent |
| [Calls and calendar](docs/CALLS.md) | Offers to record, reminders |
| [Recording window](docs/RECORDING_WINDOW.md) | Its styles, its keys and its notices |
| [Coding agents by voice](docs/AGENTS_BY_VOICE.md) | Which agents, what they can ask, and the rules |
| [Claude in Tandem](docs/CLAUDE_SUMMARIES.md) | Summaries with Claude Code, a meeting in the Claude app |
| [Meetings and dictations in Claude](docs/CLAUDE_CONNECTION.md) | What Claude can read and change |
| [Updates](docs/UPDATES.md) | Looking for a new version, what an update does, what to allow again |
| [Privacy policy](PRIVACY_POLICY.md) | What is sent, to whom and when |
| [TinyASR](docs/TINYASR.md), [Cohere Transcribe](docs/COHERE.md) | Two of the engines: languages, accuracy, license |
| [Building](docs/BUILDING.md), [Linux](docs/building_in_linux.md), [graphics cards](docs/GPU_ACCELERATION.md) | From the source code to the app |
| [Architecture](docs/architecture.md), [Design](docs/DESIGN.md) | How the code works, and how the interface looks |

## Contributing

Tell about bugs and wishes in the [issues](https://github.com/Gaivoronsky/tandem/issues). Before you change code, read [CONTRIBUTING.md](CONTRIBUTING.md). Coding agents also follow [AGENTS.md](AGENTS.md).

## License

The source code is under the [MIT License](LICENSE.md). It has the copyright notice of Zackriya Solutions, who made a large part of it, and this notice has to stay in every copy.

A **built app**, also the one to download, is another matter. It contains [TinyASR](docs/TINYASR.md#license), which is under the GPL 3.0 or later. You can use such an app as you like. If you give it to somebody else, you have to do that under the GPL: with its license, and with the complete source code of what you have built. The files in this repository stay under the MIT License. An app also has [FFmpeg](https://github.com/Gaivoronsky/tandem/releases/tag/ffmpeg-1) in it, on a Mac under the LGPL and on Windows and Linux under the GPL. The licenses of all others whose work is in the download are in the app, in `Contents/Resources/licenses`.

## Where it comes from, and thanks

Tandem grew out of [Meetily](https://github.com/Zackriya-Solutions/meetily), the open-source meeting assistant of [Zackriya Solutions](https://www.zackriya.com), and is a project of its own now. Its makers do not support Tandem, so please do not ask them about it.

Thank you to

- all the makers of Meetily, and to [Jeremi Joslin](https://github.com/jeremi), [Vishnu P S](https://github.com/p-s-vishnu) and [Mohammed Safvan](https://github.com/mohammedsafvan) for importing and retranscribing
- NVIDIA for Parakeet, and [istupakov](https://huggingface.co/istupakov/parakeet-tdt-0.6b-v3-onnx) for its ONNX version
- Cohere for [Cohere Transcribe](docs/COHERE.md), and [onnx-community](https://huggingface.co/onnx-community/cohere-transcribe-2.0-nano-ONNX) for its ONNX version
- the makers of [TinyASR](https://github.com/dkaraush/tinyasr)
- [Whisper.cpp](https://github.com/ggerganov/whisper.cpp), [Screenpipe](https://github.com/mediar-ai/screenpipe) and [transcribe-rs](https://crates.io/crates/transcribe-rs), from which some of the code is
- [FFmpeg](https://ffmpeg.org), which reads and writes the recordings

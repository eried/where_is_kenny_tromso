# Sound files

Soundboard clips (MP3) used by the Sounds tab. The list, labels and icons come from `assets/config/sounds.json`; every file listed there must exist here.

The proximity beep is **not** a file: it is generated in code (`lib/services/audio_service.dart`), one short tone per pitch, so there is no `beep.mp3`.

`woohoo.mp3` is also played by the "You found Kenny!" celebration.

## Adding a sound

1. Put the MP3 in this folder (keep it short and small).
2. Add an entry to `assets/config/sounds.json` (`id`, `file`, `label`, `icon`).
3. Rebuild. Soundboard labels are intentionally not translated.

Source: https://www.myinstants.com/en/search/?name=kenny. Check the licence of anything you add.

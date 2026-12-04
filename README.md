# Band 9 Poems / 初中古诗词

**English** | [简体中文](README.zh-CN.md)

A Xiaomi Vela quick app for reviewing classical Chinese poems from the
middle-school curriculum on a smartwatch. It bundles 133 poems from grades 7–9,
each with its author, annotations and a modern Chinese translation.

> This is an unofficial community project. It is not affiliated with Xiaomi,
> Dreamqiu, JIFENG or any textbook publisher.

## Features

- 133 poems organised into six volumes: 7A, 7B, 8A, 8B, 9A and 9B.
- Poem view with author, line-by-line layout and a live clock.
- Annotation and translation pages for each poem.
- Swipe navigation and a watch-friendly 336px design width.
- Fully offline: all content is embedded in the app.
- Vela quick-app pages built with the `aiot` toolkit.

## Compatibility

| Item | Value |
| --- | --- |
| Platform | Xiaomi Vela quick app (`deviceType: watch`) |
| Design width | 336px |
| Package | `com.Dreamqiu.poem.middle.JIFENG` |
| Version | 1.0.6 |
| Target device | Vela smartwatches, developed with Xiaomi Smart Band 9 in mind |

Because Vela devices differ in screen shape and system version, test on your
own device before installing a release build.

## Requirements

- Node.js and npm (the manifest declares Node.js >= 8.10; a current LTS release
  is recommended).
- The Vela SDK / emulator and `aiot-toolkit`.
- On Linux: a working X11 or Xvfb setup, Qt xcb libraries and a CJK font such as
  Noto Sans CJK.

## Development

```bash
npm install
npm run start
```

`npm run start` runs `scripts/aiot-start-watch.sh`, which prepares a Linux Qt
environment before launching the emulator. It:

- sets `QT_QPA_PLATFORM=xcb`, disables xcb GL integration and uses software GL;
- injects the Vela emulator's Qt library and plugin paths;
- locates a CJK font and checks common font directories;
- verifies that `libqxcb.so` has no missing shared libraries;
- starts the app inside `Xvfb` by default to avoid host desktop conflicts.

Useful environment variables:

| Variable | Description |
| --- | --- |
| `AIOT_USE_XVFB=0` | Use the host display instead of Xvfb |
| `AIOT_DEBUG_QT=1` | Enable Qt plugin diagnostics |
| `VELA_EMULATOR_ROOT` | Override the emulator installation path |
| `AIOT_XVFB_DISPLAY` | Use a specific Xvfb display |

To run the raw `aiot` command without the wrapper:

```bash
npm run start:raw
```

## Build and release

```bash
npm run build      # Build the quick app
npm run release    # Build a release package with JSC
npm run watch      # Watch mode, open the NuttX emulator
```

The generated `.rpk` package is written to `dist/`.

## Lint and formatting

```bash
npm run lint
npm run lint:fix
```

Optional Git hooks can be enabled with `sh husky.sh` after the repository has
been initialised as a Git checkout.

## Project structure

```text
.
├── src/
│   ├── app.ux                  # App entry
│   ├── manifest.json           # Vela manifest and page routes
│   ├── pages/
│   │   ├── index/              # Volume list
│   │   ├── detail/             # Poem list and embedded poem data
│   │   ├── poem/               # Poem reader
│   │   ├── annotation/         # Annotations and translation
│   │   ├── about/              # Credits
│   │   └── more/               # Additional information
│   ├── common/
│   │   ├── icon/               # Icons and cover art
│   │   ├── style/              # Shared styles
│   │   └── utils/page-clock.js # Watch-face clock helper
│   └── i18n/                   # Locale resources
├── scripts/aiot-start-watch.sh # Linux Qt/Xvfb launcher
├── poem.txt                    # Poem title index
├── ac.txt                      # Raw source corpus used while preparing content
├── build/                      # Build output (ignored by Git)
└── dist/                       # Release packages (ignored by Git)
```

Poem text, authors, annotations and translations live in
`src/pages/detail/detail.ux`. Add or edit entries there, then rebuild.

## Credits

- Original app: [Dreamqiucn/poem](https://github.com/Dreamqiucn/poem) by
  Dreamqiu.
- Vela middle-school adaptation:
  [jfgege/vela-poem-middle](https://github.com/jfgege/vela-poem-middle) by
  JIFENG.
- This fork: [ziqianou](https://github.com/ziqianou).
- Design reference: 无源流沙.

The poems, annotations and translations are educational content collected from
public sources and remain the property of their respective authors.

## License

This repository does **not** grant a license for the upstream code or the poem
content. The upstream projects do not declare a license, so all rights remain
with their respective copyright holders. See [NOTICE](NOTICE) for details.

Please contact the upstream authors before redistributing or publishing
modified builds.

## Contact

- Issues: <https://github.com/ziqianou/band9poem-middle/issues>
- Email: <Samuelziqianou@gmail.com>
- GitHub: [@ziqianou](https://github.com/ziqianou)

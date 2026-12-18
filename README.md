# Apertrust sample photos

Raw photos for learning [Apertrust](https://github.com/apertrust/apertrust), the free raw photo editor, by example. The [Apertrust Guide](https://guide.apertrust.org) uses them in its tutorials and how-to's, so you can follow along on the same photo.

Each photo is good for learning something: a sunlit window in a dark room, a colour cast under tungsten light, a boat in fog, buildings with converging verticals. [`photos.toml`](photos.toml) says what each one teaches.

## Getting them

Download `Apertrust-Sample-Photos-N.zip` from the [latest release](https://github.com/apertrust/apertrust-sample-photos/releases/latest), unzip it, and open the Apertrust Sample Photos folder in Apertrust. The folder holds the photos with their edits, `CREDITS.md` and `LICENSE`.

## What's here

| Path | What |
| --- | --- |
| [`photos/`](photos) | The raw files, from Nikon, Canon, Olympus, Sony, Fujifilm (X-Trans) and Pentax cameras, each with its `.apxmp`: the edit, stars, labels and metadata |
| [`photos.toml`](photos.toml) | One entry per photo: its file, size and SHA-256, the post it comes from, its author, licence and camera, and what it teaches |
| [`CREDITS.md`](CREDITS.md) | Who took each photo, with a link to where they shared it |
| [`LICENSE`](LICENSE) | Creative Commons Attribution-ShareAlike 4.0 International |
| [`tools/release.sh`](tools/release.sh) | Builds the zip and publishes a release |

## Edits, stars and labels

Each photo opens already edited. Its History shows how, a step for each tool, so you can step back through it, change it or reset it and start over.

Stars and colour labels are set so you can try sorting and filtering. A label says what kind of photo it is:

| Label | Photos |
| --- | --- |
| Red | The main photo, the bread, which the Guide starts with |
| Yellow | People |
| Green | Outdoors by day |
| Blue | Night and blue hour |
| Purple | Indoors and still life |

The Metadata tool shows each photo's title, creator, copyright notice, licence and the post it comes from.

## Licence

Every photo comes from [discuss.pixls.us](https://discuss.pixls.us)'s Play Raw, where its author shared it under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). [`CREDITS.md`](CREDITS.md) credits each one. If you share an edit, a render or a screenshot of one, credit its author and share it under CC BY-SA 4.0 too.

The rest of this repository is under CC BY-SA 4.0 as well.

## Releases

A release, `photos-1` and on, is the set as one version of Apertrust and its Guide expect it. Each version of Apertrust names the release its Help › Get Sample Photos… downloads by its number alone, and checks the zip against the release's `SHA256SUMS`, which `tools/release.sh` attaches beside it.

A release can be published again under its number, its photos edited anew or one added, as long as every Apertrust naming it reads its sidecars. A set some Apertrust naming the release could no longer read gets the next number, which reaches Apertrust in a commit changing it, once its edits look right in that build; an Apertrust already released keeps its own.

To make one, commit and push the change to `main`, then run `tools/release.sh photos-N` with the next number. It builds `dist/Apertrust-Sample-Photos-N.zip` and `dist/SHA256SUMS`, tags `main` and publishes the release with both attached (it needs `zip`, and `gh` signed in). `tools/release.sh photos-N --zip-only` only builds the zip.

A photo joins the set only when its author stated CC0, CC BY or CC BY-SA in the post itself, and Apertrust decodes it.

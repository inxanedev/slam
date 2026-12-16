# slam

A tiny fish function wrapping `ffmpeg` to compress videos for Discord playback (libx264, audio copy, CRF 23 by default).

## Install

Clone the repo wherever you like, then copy the function into your fish functions directory:

```fish
git clone https://github.com/inxanedev/slam.git
mkdir -p ~/.config/fish/functions
cp slam/slam.fish ~/.config/fish/functions/slam.fish
```

Fish will autoload it automatically in new shells.

Requires `ffmpeg` to be available in your `PATH`.

## Usage

```fish
slam file.mp4                # -> file-slam.mp4
slam file.mp4 -o output.mp4  # custom output path
slam file.mp4 -crf 25        # custom CRF
```

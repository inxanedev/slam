# slam

A tiny fish function wrapping `ffmpeg` to compress videos for Discord playback (libx264, audio copy, CRF 23 by default).

## Install

```fish
git clone https://github.com/inxanedev/slam.git ~/dev/slam
echo 'source ~/dev/slam/slam.fish' >> ~/.config/fish/config.fish
source ~/.config/fish/config.fish
```

Requires `ffmpeg` to be available in your `PATH`.

## Usage

```fish
slam file.mp4                # -> file-slam.mp4
slam file.mp4 -o output.mp4  # custom output path
slam file.mp4 -crf 25        # custom CRF
```

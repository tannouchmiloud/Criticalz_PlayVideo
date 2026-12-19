# Criticalz_PlayVideo

A FiveM resource that plays videos in-game.

## Features

- Play a video in-game from a URL or a local file
- Lightweight and easy to configure
- Works as a standalone resource

## Installation

1. Download or clone this repository.
2. Place the `Criticalz_PlayVideo` folder in your server's `resources` directory.
3. Add this line to your `server.cfg`:

   ```cfg
   ensure Criticalz_PlayVideo
   ```

4. Restart your server, or run `refresh` then `ensure Criticalz_PlayVideo` in the console.

## Configuration

Edit the config file in the resource folder to adjust the settings to your server.

## Usage

Describe here how to trigger a video (command, event or export), for example:

```lua
-- Example: replace with the real event/export used by this script
TriggerEvent('Criticalz_PlayVideo:play', 'https://example.com/video.mp4')
```

## Support

For questions or bug reports, open an issue on this repository.

## License

Add your license here (for example MIT), or state "All rights reserved" if the script is not open source.

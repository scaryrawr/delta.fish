# delta.fish

A simple wrapper around [delta](https://github.com/dandavison/delta) for use in [fzf.fish](https://github.com/PatrickF1/fzf.fish) (or just... in general?).

Inside of fzf, delta doesn't detect light/dark mode correctly, so this is a function that wraps delta and detects it.

Supports macOS and Linux (including SSH and tmux sessions).

## Install

I recommend using [fisher](https://github.com/jorgebucaran/fisher):

```fish
fisher install scaryrawr/delta.fish
```

## Platform Support

### macOS
Uses the system's `AppleInterfaceStyle` setting to detect light/dark mode.

### Linux
Detects light/dark mode using multiple methods (in order of priority):

1. **COLORFGBG environment variable** - Works in most terminal emulators, including SSH and tmux sessions
2. **gsettings** - For GNOME/GTK desktop environments
3. **Manual configuration** - Create `~/.config/delta-theme` with either `light` or `dark`

If no method succeeds, defaults to light mode.

### Manual Configuration

If automatic detection doesn't work for your setup, you can manually specify your preferred theme:

```fish
# For dark mode
echo "dark" > ~/.config/delta-theme

# For light mode
echo "light" > ~/.config/delta-theme
```

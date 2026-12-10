# shared cross-shell environment (XDG relocations)
[ -r "$HOME/.config/shell/env" ] && . "$HOME/.config/shell/env"

export PATH="$HOME/Projects/Flutter/flutter/bin:$PATH"
export PATH="$HOME/Projects/Flutter/getting-started/flutter/bin:$PATH"
. "$HOME/.cargo/env"

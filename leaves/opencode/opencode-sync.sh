target="${XDG_CONFIG_HOME:-$HOME/.config}/opencode"

if [ -d "$target/.git" ]; then
  git -C "$target" pull --ff-only
elif [ ! -e "$target" ]; then
  mkdir -p "$(dirname "$target")"
  git clone "$repository" "$target"
else
  echo "$target exists but is not a Git checkout" >&2
  exit 1
fi

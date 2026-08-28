for plugin in ctx mc ns; do
  if ! kubectl krew list | grep -qx "$plugin"; then
    kubectl krew install "$plugin"
  fi
done

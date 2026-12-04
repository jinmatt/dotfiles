# Relaunch Dia with remote debugging on 9222 (for Chrome DevTools MCP).
# Not the default launch: an open port lets any local process control the session.
dia-debug() {
  osascript -e 'quit app "Dia"'
  while pgrep -xq Dia; do sleep 0.5; done
  open -a Dia --args --remote-debugging-port=9222
}

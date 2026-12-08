# Read by EVERY zsh, including the non-interactive one sshd starts for an incoming
# telex delivery (`ssh peer telex ingest`) and the shells coding agents spawn, so
# `telex` resolves everywhere. zshrc is interactive-only and is not enough.
# Keep this file minimal and idempotent: it runs for every zsh invocation.

# rbenv shims first, so telex runs on rbenv's Ruby (3.x) and not the system Ruby
# (macOS ships 2.6).
if [ -d "$HOME/.rbenv/shims" ]; then
  case ":$PATH:" in
    *":$HOME/.rbenv/shims:"*) ;;
    *) export PATH="$HOME/.rbenv/shims:$PATH" ;;
  esac
fi

# telex (https://github.com/Arawn-Davies/telex), cloned to ~/telex on each machine.
if [ -d "$HOME/telex/bin" ]; then
  case ":$PATH:" in
    *":$HOME/telex/bin:"*) ;;
    *) export PATH="$HOME/telex/bin:$PATH" ;;
  esac
fi

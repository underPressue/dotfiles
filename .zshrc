# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

export TERM=xterm-256color
export COLORTERM=truecolor

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="powerlevel10k/powerlevel10k"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git zsh-syntax-highlighting zsh-autosuggestions)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# bun completions
[ -s "/Users/elrocie/.bun/_bun" ] && source "/Users/elrocie/.bun/_bun"

alias ls="eza -1 -h --icons=always --no-permissions --no-user -T -a --level 1"
alias vi="nvim"
alias td="turbo dev"
alias lg="lazygit"
alias yz="yazi"
alias claude="claude --dangerously-skip-permissions"
alias insomnia="sudo pmset disablesleep 1"
alias allowsleep="sudo pmset disablesleep 0"
alias jupiter="mosh jupiter"
alias loop='$HOME/dotfiles/scripts/agent-loop.sh'
alias opus="claude --model 'claude-opus-4-8[1M]' --effort 'max' --dangerously-skip-permissions"

# turborepo
export PATH="$PATH:/Users/elrocie/.yarn/bin"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

export PATH="/opt/homebrew/bin:$PATH"
export PATH="$HOME/.poetry/bin:$PATH"

# nvm is loaded at the end of this file so it takes PATH priority

PATH=~/.console-ninja/.bin:$PATH
export PATH="$HOME/.local/bin:$PATH"

# . /opt/homebrew/opt/asdf/libexec/asdf.sh  # No longer needed in asdf 0.16+

# To customize prompt, run `p10k configure` or edit ~/dotfiles/.p10k.zsh.
[[ ! -f ~/dotfiles/.p10k.zsh ]] || source ~/dotfiles/.p10k.zsh

# Added by Windsurf
export PATH="/Users/elrocie/.codeium/windsurf/bin:$PATH"

# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/elrocie/.cache/lm-studio/bin"

# pnpm
export PNPM_HOME="/Users/elrocie/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end
# export PATH="/opt/homebrew/opt/node@20/bin:$PATH"  # disabled in favor of nvm

# python
export PATH="$HOME/Library/Python/3.11/bin:$PATH"

# Added by Antigravity
export PATH="/Users/elrocie/.antigravity/antigravity/bin:$PATH"

# Added by Midas
export PATH="/Users/elrocie/Work/midas/bin:$PATH"

# nvm
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"


# --- local LLM facade: http://127.0.0.1:8000, model id "local"; active model in ~/.config/local-llm/env ---
LLM_BASE="http://127.0.0.1:8000"
llm-up() {
  curl -sf --max-time 3 "$LLM_BASE/v1/models" >/dev/null 2>&1 && return 0
  source ~/.config/local-llm/env
  echo "llm: starting ${LLM_MODEL_PATH:t} (${LLM_ENGINE:-omlx})…"
  case "${LLM_ENGINE:-omlx}" in
    mtplx) nohup "${~LLM_MTPLX}" serve --model "${~LLM_MODEL_PATH}" --model-id local --host 127.0.0.1 --port 8000 \
             --no-auth --yes >/tmp/llm-serve.log 2>&1 & ;;
    omlx) _llm-omlx-prepare; nohup "${~LLM_OMLX}" serve --model-dir ~/.config/local-llm/models --host 127.0.0.1 --port 8000 \
             --base-path "${~LLM_DATA}" --headless >/tmp/llm-serve.log 2>&1 & ;;
    *) echo "llm: unknown LLM_ENGINE=$LLM_ENGINE"; return 1 ;;
  esac
  for i in {1..60}; do sleep 3; curl -sf --max-time 3 "$LLM_BASE/v1/models" >/dev/null 2>&1 && { echo "llm: ready"; return 0; }; done
  echo "llm: failed (see /tmp/llm-serve.log)"; return 1
}
# oMLX keys settings by dir name; expose the active model as "local"
_llm-omlx-prepare() {
  local name="${LLM_MODEL_PATH:t}"
  rm -f ~/.config/local-llm/models/*(N@)
  ln -s "${~LLM_MODEL_PATH}" ~/.config/local-llm/models/"$name"
  mkdir -p "${~LLM_DATA}"
  python3 - "${~LLM_DATA}/model_settings.json" "$name" "$LLM_MODEL_SETTINGS" <<'PY'
import json, os, sys
path, name, extra = sys.argv[1:]
s = json.load(open(path)) if os.path.exists(path) else {"version": 3, "models": {}}
for m in s["models"].values():
    m.pop("model_alias", None)
m = s["models"].setdefault(name, {})
m["model_alias"] = "local"
m["mtp_enabled"] = True
m.update(json.loads(extra or "{}"))
json.dump(s, open(path, "w"), indent=2)
PY
}
llm-stop() { lsof -ti :8000 | xargs kill -9 2>/dev/null && echo "llm: stopped" || echo "llm: not running"; }
llm-restart() { llm-stop; sleep 1; llm-up; }
llm() {
  llm-up || return 1
  source ~/.config/local-llm/env
  local sys='Local assistant for routine tasks. Tools: Bash, Read, Edit. For internet & socials, run these installed CLIs via Bash (prefer over raw curl; add --json to parse):
- Web search:  ~/.config/web-cli/web-cli search "<query>" [--limit N] [--json]
- Read a page: ~/.config/web-cli/web-cli fetch "<url>" [--max N] [--json]
- Reddit (u/elrocie): ~/.config/reddit-cli/reddit-cli {post <ref>|feed|sub <name>|me} [--json]
- X/Twitter:   ~/.config/x-cli/x-cli {tweet <ref>|home|user <@handle>|search <q>|me} [--json]
For any digest, summary, or catch-up request on Reddit, X, a subreddit, an account, or a topic: FIRST read the file ~/.config/llm-digests/digest-playbook.md and follow it exactly — pull real data via the CLI before writing, and never fabricate.'
  ANTHROPIC_BASE_URL="$LLM_BASE" \
  ANTHROPIC_AUTH_TOKEN="local" ANTHROPIC_API_KEY="local" \
  ANTHROPIC_MODEL="local" \
  ANTHROPIC_DEFAULT_HAIKU_MODEL="local" \
  CLAUDE_CODE_MAX_CONTEXT_TOKENS="$LLM_CONTEXT" \
  claude --dangerously-skip-permissions --bare \
    --strict-mcp-config --mcp-config ~/.claude/qwen-mcp-empty.json \
    --append-system-prompt "$sys" \
    "$@"
}

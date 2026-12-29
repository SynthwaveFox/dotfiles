# history (autosuggestions read from this)
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt inc_append_history share_history

# tab completion
autoload -Uz compinit && compinit

# plugins — order matters, highlighting sourced LAST
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

eval "$(starship init zsh)"

# Created by `pipx` on 2026-09-15 20:34:19
export PATH="$PATH:/home/phoenix/.local/bin"
export JAVA_HOME=/usr/lib/jvm/default
export EDITOR="nano"

# Make the Delete key delete the character under the cursor
bindkey "^[[3~" delete-char

# FX-2 terminal header (~/.config/zsh/header.zsh); NO_HEADER=1 skips it
# [[ -o interactive && -t 1 && -z $NO_HEADER && -z $CLAUDECODE ]] && source ~/.config/zsh/header.zsh

# dotnetup: begin
if [ -x '/home/phoenix/.dotnetup/dotnetup' ]; then
    eval "$('/home/phoenix/.dotnetup/dotnetup' env script --shell zsh --dotnet --dotnetup)"
fi
# dotnetup: end

export DOTNET_CLI_TELEMETRY_OPTOUT=1

# --- getting around ---
setopt auto_cd auto_pushd pushd_ignore_dups   # type a folder name or .. to go there

# pinned folders: use as ~name in any command
hash -d vsc=~/vscProjects
hash -d scripts=~/vscProjects/scripts
hash -d common=/mnt/games1/SteamLibrary/steamapps/common
hash -d unity=/mnt/games4/Unity-Projects
hash -d nas=/mnt/nas

source <(fzf --zsh)           # Ctrl+T files, Alt+C folders, Ctrl+R history
eval "$(zoxide init zsh)"     # z <part of a folder name>, zi to pick from a list

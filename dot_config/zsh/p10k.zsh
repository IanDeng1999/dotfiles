# Instant prompt must run before Zim initializes the theme and other modules.
# Skip cached prompts when the Powerlevel10k Zim module is not installed.
[[ -r ${ZIM_HOME:-${ZDOTDIR:-${HOME}}/.zim}/modules/powerlevel10k/powerlevel10k.zsh-theme ]] || return 0
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

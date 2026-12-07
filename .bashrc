#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'

#Custom prompts
PS1='[\u@\h>\W]\$ '

#Update System Path
export PATH="$PATH:$HOME/Scripts:/home/nmjohnso/.local/bin:/home/nmjohnso/go/bin:/.npm-global/bin"


# Generated for envman. Do not edit.
[ -s "$HOME/.config/envman/load.sh" ] && source "$HOME/.config/envman/load.sh"
export PATH=$PATH:$HOME/go/bin
export PATH=$PATH:$HOME/go/bin

# PATHS AND TOOLS
typeset -U PATH path
source ~/.exports
# Omarchy: node and java come from mise
command -v mise >/dev/null && eval "$(mise activate zsh)"
export ZSH=${HOME}/.oh-my-zsh

# Antigen
source ${HOME}/.local/share/antigen/antigen.zsh

# LOAD OH-MY-ZSH
antigen use oh-my-zsh

# OH-MY-ZSH CONFIGURATION
DISABLE_CORRECTION="true"
HIST_STAMPS="yyyy-mm-dd"

# Load Liquid Prompt
source ${HOME}/.local/share/liquidprompt/liquidprompt

# Configure the desired variant
JOLLY_VARIANT="chevron"

# Load the theme
source ${HOME}/.local/share/lp-jolly/jolly.theme && lp_theme jolly

# ANTIGEN BUNDLES
antigen bundle aws
antigen bundle command-not-found
antigen bundle copyfile
antigen bundle extract
antigen bundle git
antigen bundle screen
antigen bundle unixorn/autoupdate-antigen.zshplugin
antigen bundle zsh-users/zsh-completions
antigen bundle zsh-users/zsh-syntax-highlighting
antigen apply

# ALIAS AND FUNCTIONS
source ~/.alias
source ~/.functions

setopt HIST_IGNORE_SPACE

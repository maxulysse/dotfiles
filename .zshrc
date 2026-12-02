# PATHS
export WORKSPACE=${HOME}/workspace
export CONDA=${HOME}/miniconda3/bin
export ZSH=${HOME}/.oh-my-zsh
export PATH=${HOME}/bin:${HOME}/.local/bin:${HOME}/bin:${CONDA}:${HOME}/.pixi/bin:${PATH}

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

# ALIAS AND MORE
source ~/.exports
source ~/.alias
source ~/.functions

[ -f "$HOME/miniconda3/etc/profile.d/conda.sh" ] && . "$HOME/miniconda3/etc/profile.d/conda.sh"

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# opencode
export PATH=$HOME/.opencode/bin:$PATH

# Android SDK
export ANDROID_HOME=$HOME/Android/Sdk
export PATH=$ANDROID_HOME/platform-tools:$ANDROID_HOME/cmdline-tools/latest/bin:$PATH
[ -f ~/.secrets ] && source ~/.secrets
setopt HIST_IGNORE_SPACE

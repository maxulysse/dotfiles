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

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/home/maxulysse/miniconda3/bin/conda' 'shell.bash' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/home/maxulysse/miniconda3/etc/profile.d/conda.sh" ]; then
        . "/home/maxulysse/miniconda3/etc/profile.d/conda.sh"
    else
        export PATH="/home/maxulysse/miniconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# opencode
export PATH=/home/maxulysse/.opencode/bin:$PATH

# Android SDK
export ANDROID_HOME=$HOME/Android/Sdk
export PATH=$ANDROID_HOME/platform-tools:$ANDROID_HOME/cmdline-tools/latest/bin:$PATH
[ -f ~/.secrets ] && source ~/.secrets
setopt HIST_IGNORE_SPACE

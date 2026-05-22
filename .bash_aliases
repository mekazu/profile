source $HOME/.bash_config

# Add all /u/dev/*/bin dirs to the PATH
export PATH=$PATH:/u/dev/gw/gateway-dev-support/bin
export PATH=$PATH:/u/dev/gw/manifest-updater/bin
export PATH=$PATH:/u/dev/po/payorch-support/bin
export PATH=$PATH:"/mnt/c/Program Files/Java/jdk-11/bin"
export BROWSER=`which firefox.exe`

# History tweaks
export HISTCONTROL=ignoredups:erasedups  # no duplicate entries
export HISTSIZE=10000000                   # big big history
export HISTFILESIZE=10000000               # big big history
shopt -s histappend                      # append to history, don't overwrite it

export VISUAL=vim
export EDITOR="$VISUAL"

# Maven
export M2_HOME=/opt/apache-maven
export MAVEN_HOME=$M2_HOME
export PATH=$PATH:$MAVEN_HOME/bin

# Disable ctrl-s shell locking in interactive shells
# https://unix.stackexchange.com/questions/332791/how-to-permanently-disable-ctrl-s-in-terminal
[[ -t 0 && $- = *i* ]] && stty -ixon

# Save and reload the history after each command finishes
export PROMPT_COMMAND="history -a; $PROMPT_COMMAND"

# Clipboard utilities
alias get-clipboard="powershell.exe Get-Clipboard"
alias echo-clipboard='echo $(get-clipboard)'
alias catp="powershell.exe Get-Clipboard"
alias clip="clip.exe"
alias jqp="catp | jq"
alias clip2='powershell.exe -Command "Set-Clipboard -Value ([Console]::In.ReadToEnd())"'

# Ensure the perl path is correct for libs installed with cpanm
eval $(perl -I ~/perl5/lib/perl5/ -Mlocal::lib)

# Add git branch to the prompt
export PS1="\[\033[36m\]\u\[\033[m\]@\[\033[32m\]\[\033[33;1m\]\w\[\033[m\] \$(__git_ps1 '(%s) ')\$ "

# Setup some optional bamboo-task-delegation functions
# source /u/dev/parkcharge-dev-support/bin/bamboo-delegation-tasks

# Start local dynamodb
alias run-dynamodb="cd /u/Documents/Tools/dynamodb_local && java -Djava.library.path=./DynamoDBLocal_lib -jar DynamoDBLocal.jar -sharedDb"

# Shortcut alias for running local dynamodb commands
alias ddb="aws dynamodb --endpoint-url http://localhost:8000"
alias web="xargs -I {} sensible-browser {}"

# Ensure the ssh-agent is loaded - useful if used before opening tmux
ssh-add -l 2>&1 | grep -P "(The agent has no identities|Could not open a connection to your authentication agent)" && eval `ssh-agent` && ssh-add

# Read aws env vars for the specified profile
#function acr {
    #PROFILE="${1:-default}"
    #source "$HOME/.aws/envs/${PROFILE}"
    #echo "$PROFILE" > "$HOME/.aws/current-profile"
    #echo Loaded profile: $PROFILE
#}

# Write aws env vars for the specified profile
#function acw {
    #PROFILE="${1:-default}"
    #cat > "$HOME/.aws/envs/${PROFILE}"
    #acr "$PROFILE"
#}

# Read aws env vars for the current profile on login
#mkdir -p ~/.aws/envs/
#[ -f $HOME/.aws/current-profile ] && source ~/.aws/envs/`cat $HOME/.aws/current-profile`

function export-colon {
    key=$(echo "$1" | cut -d: -f1)
    value=$(echo "$1" | cut -d: -f2-)
    export "$key=$value"
}

function sync-cgw-ssh-config {
    profile=$1
    USER=timothy.wilson cgw-ssh-config-sync $profile
}

function vagrant-ssh {
    cp ~/dev/gw/gateway-vagrant/.vagrant/machines/local/virtualbox/private_key ~/.ssh/vagrant
    dos2unix $_
    chmod 600 $_
    ssh vagrant@localhost -p 2222 -i $_
}

# Handy ttl alias
alias ttl="dig +nocmd +noall +answer +ttlid +ttlunits"

# Load tmux if it's not already running
# [ "$TMUX_LOGIN" ] && [ "$TMUX" == "" ] && cd && tmux

#alias vpn-on="sudo cp -v /etc/resolv.conf{.vpn,}"
#alias vpn-off="sudo cp -v /etc/resolv.conf{.default,}"

# For vagrant
export VAGRANT_WSL_ENABLE_WINDOWS_ACCESS="1"

alias b642hex='base64 -d | od -A n -t x1 | sed "s/ *//g" | tr -d "\n" && echo'

export PATH=/usr/local/bin:$PATH

# Fix tail follow for wsl https://github.com/microsoft/WSL/issues/3942
alias tail='tail ---disable-inotify'

# Use the minikube kubectl rather than the one from docker desktop.
alias kubectl="minikube.exe kubectl --"
export KUBECONFIG=/u/.kube/config

. <(eksctl completion bash)

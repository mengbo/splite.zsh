[[ -e /opt/homebrew/bin/brew ]] || return

eval "$(/opt/homebrew/bin/brew shellenv)"

SITE="https://mirrors.ustc.edu.cn"
export HOMEBREW_BREW_GIT_REMOTE="${SITE}/brew.git"
export HOMEBREW_API_DOMAIN="${SITE}/homebrew-bottles/api"
export HOMEBREW_ARTIFACT_DOMAIN="${SITE}/homebrew-bottles"
unset HOMEBREW_CORE_GIT_REMOTE
unset HOMEBREW_BOTTLE_DOMAIN
export HOMEBREW_NO_AUTO_UPDATE=1

# https://docs.brew.sh/Shell-Completion
FPATH="$(brew --prefix)/share/zsh/site-functions:${FPATH}"


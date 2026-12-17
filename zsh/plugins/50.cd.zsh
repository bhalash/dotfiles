# cd to git project root folder
function __cd_git_root {
  if __is_git_project; then
    builtin cd "$(git rev-parse --show-toplevel)"

    if [[ -n $TMUX ]]; then
      tmux rename-window $(basename $PWD)
    fi
  else
    echo "cd: not a git project: ${PWD}"
  fi
}

alias gr='__cd_git_root'

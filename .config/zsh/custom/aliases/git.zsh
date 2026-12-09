# Git aliases

alias g='git'
alias gcm='git commit -m'
alias gcam='git commit -a -m'
alias gcad='git commit -a --amend'

unalias gco 2> /dev/null
gco() {
  git rev-parse --is-inside-work-tree > /dev/null || return
  git fetch --prune --quiet

  local branch
  branch=$(git for-each-ref --sort=-committerdate --format='%(refname)' refs/heads refs/remotes \
    | sed -E 's#^refs/(heads|remotes/[^/]+)/##' \
    | grep -vx HEAD \
    | awk '!seen[$0]++' \
    | fzf) || return

  local worktree
  worktree=$(git worktree list --porcelain \
    | awk -v ref="branch refs/heads/$branch" '/^worktree /{path=substr($0, 10)} $0 == ref {print path; exit}')
  if [[ -n $worktree && $worktree != $(git rev-parse --show-toplevel) ]]; then
    git switch --detach "$branch"
    return
  fi

  git switch "$branch" && git pull
}

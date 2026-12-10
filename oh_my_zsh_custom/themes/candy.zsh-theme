PROMPT=$'%{$fg_bold[green]%}%n@%m %{$fg[blue]%}%D{[%X]} %{$reset_color%}%{$fg[white]%}[%~]%{$reset_color%} $(candy_git_ref) %(?..[$fg[red]%?$reset_color] )\
%{$fg[blue]%}->%{$fg_bold[blue]%} %#%{$reset_color%} '

function candy_git_ref() {
  local ref
  if ref=$(command git symbolic-ref --quiet HEAD 2>/dev/null); then
    ref=${ref#refs/heads/}
  elif [[ $? == 1 ]]; then
    # Git returns 1 for a detached HEAD.
    ref=$(command git describe --tags --exact-match HEAD 2>/dev/null) \
      || ref=$(command git rev-parse --short HEAD 2>/dev/null) \
      || return 0
  else
    return 0
  fi
  print -r -- "%{$fg[green]%}[${ref//\%/%%}]%{$reset_color%}"
}

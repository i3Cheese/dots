PROMPT=$'%{$fg_bold[green]%}%n@%m %{$fg[blue]%}%D{[%X]} %{$reset_color%}%{$fg[white]%}[%~]%{$reset_color%} $(candy_git_ref) %(?..[$fg[red]%?$reset_color] )\
%{$fg[blue]%}->%{$fg_bold[blue]%} %#%{$reset_color%} '

function candy_git_ref() {
  local ref
  ref=$(git_current_ref) || return 0
  print -r -- "%{$fg[green]%}[${ref//\%/%%}]%{$reset_color%}"
}

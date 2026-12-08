this-source() {
  local -a srcs
  if [ -n "$ZSH_VERSION" ]; then
    zmodload -F zsh/parameter p:funcsourcetrace 2>/dev/null
    srcs=("${funcsourcetrace[@]%:*}")
  else
    srcs=("${BASH_SOURCE[@]}")
  fi

  local self="${srcs[0]:-${srcs[1]}}"
  local src
  for src in "${srcs[@]}"; do
    [[ -z "$src" || "$src" == "$self" ]] && continue
    echo "$src"
    return
  done
}

print-call-stack() {
  local shell i start count
  local -a fs srcs callers

  if [ -n "$ZSH_VERSION" ]; then
    zmodload -F zsh/parameter p:funcstack p:funcsourcetrace p:funcfiletrace 2>/dev/null
    shell="zsh"
    fs=("${funcstack[@]}")
    srcs=("${funcsourcetrace[@]}")
    callers=("${funcfiletrace[@]}")
    start=1; count=${#fs[@]}
  else
    shell="bash"
    fs=("${FUNCNAME[@]}")
    srcs=("${BASH_SOURCE[@]}")
    callers=("${BASH_LINENO[@]}")
    start=0; count=$(( ${#fs[@]} - 1 ))
  fi

  local b="" g="" d="" r=""
  if [ -t 1 ]; then
    b=$'\e[34m' g=$'\e[32m' d=$'\e[2m' r=$'\e[0m'
  fi

  {
    printf "%s%s\tfunction\tdefined at\tcalled at%s\n" "$b" "$shell" "$r"
    for (( i = start; i <= count; i++ )); do
      printf "%s[%d]%s\t%s%s%s\t%s\t%s%s%s\n" \
        "$d" "$i" "$r" \
        "$g" "${fs[$i]}" "$r" \
        "${srcs[$i]}" \
        "${callers[$i]}"
    done
  } | column -t -s $'\t'
}

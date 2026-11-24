path-this() {
  local this
  [ -n "$ZSH_VERSION" ] && this="${funcfiletrace[1]%:*}" || this="${BASH_SOURCE[1]}"
  realpath "$this"
}

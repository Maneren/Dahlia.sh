[private]
default:
    @just --list

fmt:
    shfmt -s -w -kp ./lib dahlia
    altshfmt -s -w spec

coverage:
    shellspec --kcov --shell bash

check:
    shellcheck -x dahlia ./lib/*.sh
    shellspec --shell bash
    shellspec --shell zsh
    shfmt -d ./lib dahlia
    altshfmt -d spec

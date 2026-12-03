#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../lean"
export LEAN_PATH="$PWD/.lake/verified"
export MALLOC_ARENA_MAX="${MALLOC_ARENA_MAX:-2}"

module_dir=Conjectures/Cuts
target=Task8ee887b3d92e71b72a9fbd09
mkdir -p -- "$LEAN_PATH/$module_dir"

# Build the imported certificates before their consumers.
modules=(
  Task1a84cf0e5a18f577266c9f75
  Task37c554ff148b52930367d702
  Taska94d632967570e9e5d4aeac8
  Task205278aa2a17617033c3bd76
  Task875e5842896d193009aad8d8
  Task9517ac57ee2129528abaeb93
  Task7009fae2c18e45438884b677
  Taskc27cac43f8f4bdd17e27ee6b
  Cut1e2d4359fe05a438a261b0dc
  "$target"
)

for module in "${modules[@]}"; do
  source="$module_dir/$module"
  printf 'Checking %s.lean\n' "$source"
  lake env lean -j1 --root="$PWD" -o "$LEAN_PATH/$source.olean" "$source.lean"
done

lake env leanchecker -v "Conjectures.Cuts.$target"

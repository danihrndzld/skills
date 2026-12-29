#!/usr/bin/env bash
# Install crapper, dryer and mutator, pinned to versions that read Swift. Run it again to repair or update them.
set -euo pipefail
crapper="crapper @ git+https://github.com/unclebob/crapper@fdd0c01387e4211c74b23c2cdd11c06d90883838"
dryer="dryer @ git+https://github.com/danihrndzld/dryer@352092011d9a3f4ad9de338863e2d3cb48c8981d"
mutator="mutator @ git+https://github.com/unclebob/mutator@264dc965fa79b60942018143e7e323b517635a69"
# Version 2 of the language pack removed a function that these tools call.
pack="tree-sitter-language-pack==1.25.0"
uv tool install --force "$crapper" --with "$pack"
uv tool install --force "$dryer" --with "$pack"
uv tool install --force "$mutator" --with "$crapper" --with "$pack"
for tool in crapper dryer mutator; do
  "$tool" --help | grep -q Swift || { echo "$tool does not read Swift" >&2; exit 1; }
done
echo "crapper, dryer and mutator read Swift"

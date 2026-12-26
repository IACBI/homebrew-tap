#!/usr/bin/env bash
# Moves Formula/tinvo.rb to TINVO's latest release, or leaves it alone if it is
# there already. Needs gh, signed in. Run it from the repository's root.
set -euo pipefail

repo=IACBI/tinvo
formula=Formula/tinvo.rb

old=$(sed -n 's#.*/releases/download/v\([0-9.]*\)/.*#\1#p' "$formula" | sort -u)
new=$(gh release view --repo "$repo" --json tagName --jq .tagName)
new=${new#v}
for version in "$old" "$new"; do
  [[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "not one version: $version" >&2; exit 1; }
done
if [ "$(printf '%s\n' "$old" "$new" | sort -V | tail -n 1)" = "$old" ]; then
  echo "TINVO $old is the latest"
  exit 0
fi

files=$(mktemp -d)
trap 'rm -rf "$files"' EXIT
gh release download "v$new" --repo "$repo" --dir "$files" --pattern 'tinvo-*.tar.gz' --pattern SHA256SUMS

sed -i "s#/v$old/tinvo-$old-#/v$new/tinvo-$new-#" "$formula"
for name in macos-universal linux-arm64 linux-x86_64; do
  file=tinvo-$new-$name.tar.gz
  # Only TINVO's own release workflow can have signed it.
  gh attestation verify "$files/$file" --repo "$repo" --signer-workflow "$repo/.github/workflows/release.yml" > /dev/null
  sum=$(sha256sum "$files/$file" | cut -d ' ' -f 1)
  grep -qxF "$sum  $file" "$files/SHA256SUMS" || { echo "$file is not what SHA256SUMS says" >&2; exit 1; }
  awk -v file="/$file\"" -v sum="$sum" '
    on && /sha256 "/ { sub(/"[0-9a-f]*"/, "\"" sum "\""); on = 0; done++ }
    index($0, file) { on = 1 }
    { print }
    END { exit !done }
  ' "$formula" > "$files/formula"
  cat "$files/formula" > "$formula"
done
echo "TINVO $old -> $new"

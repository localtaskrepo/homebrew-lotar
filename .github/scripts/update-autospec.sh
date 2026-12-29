#!/usr/bin/env bash
# Moves Formula/autospec.rb to autospec's newest stable release. Run by
# .github/workflows/autospec.yml from the repository root; needs gh and sha256sum.
# A missing or wrong checksum fails before the file is touched.
set -euo pipefail

file=Formula/autospec.rb
repo=localtaskrepo/autospec
targets=(macos-arm64 macos-x64)

# The release GitHub marks as latest is never a draft or a prerelease.
tag=$(gh api "repos/$repo/releases/latest" --jq .tag_name)
[[ $tag =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "unexpected release tag: $tag"; exit 1; }
new=${tag#v}
old=$(sed -n 's/^  version "\([0-9.]*\)"$/\1/p' "$file")
[[ -n $old ]] || { echo "$file has no version"; exit 1; }
if [[ $(printf '%s\n' "$old" "$new" | sort -V | tail -n1) == "$old" ]]; then
  echo "autospec $old is up to date (latest release: $new)"
  exit 0
fi

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
hashes=()
for target in "${targets[@]}"; do
  name=autospec-$tag-$target
  gh release download "$tag" --repo "$repo" --dir "$dir" --pattern "$name.sha256" --pattern "$name.tar.gz"
  line=$(grep -E "^[0-9a-f]{64}  $name\.tar\.gz\$" "$dir/$name.sha256") || { echo "no checksum for $name.tar.gz"; exit 1; }
  (cd "$dir" && sha256sum --check - <<<"$line")
  hashes+=("${line%% *}")
done

# Each sha256 is on the line after its archive's url.
edits=(-e "s/${old//./\\.}/$new/g")
for i in "${!targets[@]}"; do
  edits+=(-e "/-${targets[i]}\.tar\.gz\"/{" -e n -e "s/\"[0-9a-f]*\"/\"${hashes[i]}\"/" -e "}")
done
sed "${edits[@]}" "$file" >"$dir/new"
for hash in "${hashes[@]}"; do
  grep -q "sha256 \"$hash\"" "$dir/new" || { echo "$file has no place for checksum $hash"; exit 1; }
done
cat "$dir/new" >"$file"
echo "autospec $old -> $new"

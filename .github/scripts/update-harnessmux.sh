#!/usr/bin/env bash
# Moves Formula/harnessmux.rb to harnessmux's newest stable release. Run by
# .github/workflows/harnessmux.yml from the repository root; needs gh and sha256sum.
# A missing or wrong checksum fails before the file is touched.
set -euo pipefail

file=Formula/harnessmux.rb
repo=localtaskrepo/harnessmux
targets=(aarch64-apple-darwin x86_64-apple-darwin aarch64-unknown-linux-musl x86_64-unknown-linux-musl)

# The release GitHub marks as latest is never a draft or a prerelease.
tag=$(gh api "repos/$repo/releases/latest" --jq .tag_name)
[[ $tag =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "unexpected release tag: $tag"; exit 1; }
new=${tag#v}
old=$(sed -n '/\/download\/v/{s/.*\/download\/v\([0-9.]*\)\/.*/\1/p;q;}' "$file")
if [[ $(printf '%s\n' "$old" "$new" | sort -V | tail -n1) == "$old" ]]; then
  echo "harnessmux $old is up to date (latest release: $new)"
  exit 0
fi

dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
gh release download "$tag" --repo "$repo" --dir "$dir" --pattern SHA256SUMS --pattern '*.tar.gz'
hashes=()
for target in "${targets[@]}"; do
  archive=harnessmux-$tag-$target.tar.gz
  line=$(grep -E "^[0-9a-f]{64}  $archive\$" "$dir/SHA256SUMS") || { echo "SHA256SUMS has no checksum for $archive"; exit 1; }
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
echo "harnessmux $old -> $new"

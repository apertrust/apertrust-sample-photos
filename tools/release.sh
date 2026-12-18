#!/bin/sh
# Builds the sample photos' zip and publishes it as a GitHub release.
#
#   tools/release.sh photos-N             build dist/Apertrust-Sample-Photos-N.zip and
#                                         dist/SHA256SUMS, then tag main's head photos-N and
#                                         publish the release with both
#   tools/release.sh photos-N --zip-only  only build the zip
#
# The zip holds one folder, "Apertrust Sample Photos", with every photo and its
# .apxmp, CREDITS.md and LICENSE. Needs zip, and gh signed in for publishing.
set -eu

cd "$(dirname "$0")/.."
tag=${1:?usage: tools/release.sh photos-N [--zip-only]}
zip_only=${2:-}
case $tag in photos-[0-9]*) ;; *) echo "the tag is photos-N" >&2; exit 1 ;; esac
version=${tag#photos-}
folder="Apertrust Sample Photos"
zip_name=Apertrust-Sample-Photos-$version.zip

if [ "$zip_only" != --zip-only ]; then
    if [ -n "$(git status --porcelain)" ]; then echo "commit or discard changes first" >&2; exit 1; fi
    git fetch -q origin
    if [ "$(git rev-parse HEAD)" != "$(git rev-parse origin/main)" ]; then
        echo "check out main as origin has it first" >&2; exit 1
    fi
fi

rm -rf dist
mkdir -p "dist/$folder"
# Only what git tracks, so nothing stray from the working folder gets in.
git ls-files -z photos | xargs -0 -I{} cp {} "dist/$folder/"
cp CREDITS.md LICENSE "dist/$folder/"
(cd dist && zip -q -X -r "$zip_name" "$folder")
echo "built dist/$zip_name ($(du -h "dist/$zip_name" | cut -f1))"
# The zip's SHA-256 in sha256sum's format, which Apertrust reads to check the zip.
(cd dist && shasum -a 256 "$zip_name" > SHA256SUMS)
echo "for Apertrust's samples module: number $version; dist/SHA256SUMS: $(cat dist/SHA256SUMS)"

[ "$zip_only" = --zip-only ] && exit 0

git tag -a "$tag" -m "Sample photos $version"
git push -q origin "$tag"
count=$(git ls-files photos | grep -vc '\.apxmp$')
gh release create "$tag" "dist/$zip_name" dist/SHA256SUMS --verify-tag --title "Sample photos $version" \
    --notes "$count raw photos from discuss.pixls.us's Play Raw, each edited in Apertrust, under CC BY-SA 4.0. Unzip it and open the \"$folder\" folder in Apertrust. CREDITS.md says who took each photo."

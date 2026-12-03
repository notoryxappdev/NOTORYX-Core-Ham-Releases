#!/bin/sh
# Imports every release listed in import-requests.txt. See .gitlab-ci.yml.
set -eu
API="${CI_API_V4_URL}/projects/${CI_PROJECT_ID}"
AUTH="JOB-TOKEN: ${CI_JOB_TOKEN}"
failed=0

import_one() {
  TAG="$1"; NAME="$2"
  PKG="${API}/packages/generic/${PACKAGE_NAME}/${TAG}"
  W="work/${TAG}"
  rm -rf "$W"; mkdir -p "$W/files"
  echo "=== ${TAG} (${NAME})"
  curl -sSfL "https://api.github.com/repos/${STAGING_REPO}/releases/tags/${TAG}" -o "$W/gh.json"
  [ -n "$NAME" ] || NAME=$(jq -r .name "$W/gh.json")
  jq -r .body "$W/gh.json" > "$W/notes.md"

  code=$(curl -s -o /dev/null -w '%{http_code}' --header "$AUTH" "${API}/releases/${TAG}")
  : > "$W/have.txt"
  if [ "$code" = 200 ]; then
    curl -sSf --header "$AUTH" "${API}/releases/${TAG}/assets/links?per_page=100" | jq -r '.[].name' > "$W/have.txt"
  fi

  jq -r '.assets[] | [.name, .browser_download_url] | @tsv' "$W/gh.json" > "$W/assets.tsv"
  while IFS="$(printf '\t')" read -r f url; do
    curl -sSfL --retry 3 "$url" -o "$W/files/$f"
  done < "$W/assets.tsv"

  ( cd "$W/files"
    found=0
    for s in SHA256SUMS*.txt; do
      [ -f "$s" ] || continue
      found=1
      sha256sum -c --ignore-missing --quiet "$s"
      echo "Checked $s"
    done
    [ "$found" = 1 ] || { echo "No SHA256SUMS file staged for ${TAG}"; exit 1; }
    for f in *; do
      case "$f" in SHA256SUMS*.txt) continue ;; esac
      covered=no
      for s in SHA256SUMS*.txt; do
        awk '{print $2}' "$s" | sed 's/^\*//' | grep -qxF "$f" && covered=yes
      done
      [ "$covered" = yes ] || echo "WARNING: $f is not listed in any SHA256SUMS file"
    done )

  LINKS='[]'
  for f in "$W"/files/*; do
    n=$(basename "$f")
    if grep -qxF "$n" "$W/have.txt"; then echo "Already linked: $n"; continue; fi
    curl -sSf --retry 3 --header "$AUTH" --upload-file "$f" "${PKG}/${n}" > /dev/null
    echo "Uploaded $n"
    LINKS=$(echo "$LINKS" | jq --arg n "$n" --arg u "${PKG}/${n}" '. + [{name: $n, url: $u, link_type: "package"}]')
  done

  if [ "$code" = 200 ]; then
    echo "$LINKS" | jq -c '.[]' | while read -r l; do
      echo "$l" | curl -sSf --header "$AUTH" --header 'Content-Type: application/json' --data @- "${API}/releases/${TAG}/assets/links" > /dev/null
    done
    echo "Added files to existing release ${TAG}"
  else
    jq -n --arg name "$NAME" --arg tag "$TAG" --arg ref "$CI_COMMIT_SHA" --rawfile desc "$W/notes.md" --argjson links "$LINKS" \
      '{name: $name, tag_name: $tag, ref: $ref, description: $desc, assets: {links: $links}}' \
      | curl -sSf --header "$AUTH" --header 'Content-Type: application/json' --data @- "${API}/releases" > /dev/null
    echo "Created release ${TAG}"
  fi
  rm -rf "$W/files"
  echo "${CI_PROJECT_URL}/-/releases/${TAG}"
}

grep -v '^[[:space:]]*#' import-requests.txt | grep -v '^[[:space:]]*$' | while IFS='|' read -r tag name; do
  tag=$(echo "$tag" | xargs); name=$(echo "${name:-}" | xargs)
  import_one "$tag" "$name" || { echo "FAILED: $tag"; touch failed.flag; }
done
[ ! -f failed.flag ]

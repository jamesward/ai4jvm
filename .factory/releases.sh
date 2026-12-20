#!/usr/bin/env bash
# Prints, for every row of AGENTS.md's "Release sources" table, the latest versions on
# javadocs.dev (with and without pre-releases) and the newest GitHub tags.
# Usage: bash .factory/releases.sh   (from the repository root; one request at a time)
set -u
grep -E '^\| [^|]+ \| [^|]+ \| `[^`]+/[^`]+` \|' AGENTS.md | while IFS='|' read -r _ name coord repo _; do
  name="$(echo "$name" | xargs)"
  coord="$(echo "$coord" | tr -d '` ')"
  repo="$(echo "$repo" | tr -d '` ')"
  pre=-; stable=-
  if [[ "$coord" == *:* ]]; then
    g="${coord%%:*}"; a="${coord##*:}"
    api="https://www.javadocs.dev/api/latest-version?groupId=$g&artifactId=$a"
    pre="$(curl -fsS --retry 5 --retry-delay 10 --retry-all-errors "$api&includePreReleases=true" 2>&1 | head -c 100)"
    stable="$(curl -fsS --retry 5 --retry-delay 10 --retry-all-errors "$api" 2>&1 | head -c 100)"
  fi
  filter=(cat)
  # Helidon's repo also tags the 27.x line, which doesn't publish the LangChain4j artifact.
  [[ "$repo" == helidon-io/helidon ]] && filter=(grep '^4\.')
  tags="$(git ls-remote --tags --refs "https://github.com/$repo" 2>&1 | sed 's#.*refs/tags/##' | "${filter[@]}" | sort -V | tail -4 | tr '\n' ' ')"
  echo "$name | pre=$pre | stable=$stable | tags=$tags"
done

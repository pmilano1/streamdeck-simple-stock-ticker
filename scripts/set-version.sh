#!/usr/bin/env bash
#
# Stamp a version into the Stream Deck manifest.
#
# semantic-release owns the version number and @semantic-release/npm writes it
# to package.json, but Stream Deck reads manifest.json and nothing else -- so
# without this the released package reports whatever version it was last built
# with. That is exactly how the repo ended up shipping v1.0.1 with a manifest
# and package.json still reading 1.0.0.
#
set -euo pipefail

VERSION="${1:?usage: set-version.sh <version>}"
# The repo IS the plugin directory contents -- manifest.json sits at the root,
# which is why every workflow checks out into a directory named for the plugin
# UUID. semantic-release runs from that directory, so this is simply ./.
MANIFEST="manifest.json"

[ -f "$MANIFEST" ] || { echo "ERROR: $MANIFEST not found" >&2; exit 1; }

# python rather than sed: it parses the JSON, so a malformed result fails here
# instead of producing a manifest Stream Deck silently refuses to load.
python3 - "$MANIFEST" "$VERSION" <<'PY'
import json, sys
path, version = sys.argv[1], sys.argv[2]
with open(path) as fh:
    manifest = json.load(fh)
manifest["Version"] = version
with open(path, "w") as fh:
    json.dump(manifest, fh, indent=2)
    fh.write("\n")
print(f"manifest.json Version -> {version}")
PY

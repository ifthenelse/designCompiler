#!/bin/sh
# Fixture-based demo: validate a persisted Visual DNA, then show an invalid one rejected.
set -eu
echo '$ sh scripts/validate-dna.sh design/references/pentagram/design-dna.json'
sh scripts/validate-dna.sh design/references/pentagram/design-dna.json
sleep 1
echo
echo '$ sh scripts/validate-dna.sh tests/fixtures/dna-invalid.json'
sh scripts/validate-dna.sh tests/fixtures/dna-invalid.json || true

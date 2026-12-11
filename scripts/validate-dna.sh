#!/bin/sh
# Usage: validate-dna.sh design-dna.json  (needs npx; checks against schemas/visual-dna.schema.json)
set -e
npx --yes ajv-cli validate --spec=draft2020 -s "$(dirname "$0")/../schemas/visual-dna.schema.json" -d "$1"

#!/usr/bin/env sh
# Generates version.json for local dev — run once before serving.
# Usage: sh generate-version.sh
echo "{\"sha\":\"$(git rev-parse --short HEAD)\",\"date\":\"$(date -u +%Y%m%d-%H%M)\"}" > version.json
echo "version.json written: $(cat version.json)"

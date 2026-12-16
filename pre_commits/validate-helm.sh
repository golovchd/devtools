#!/usr/bin/env bash
set -euo pipefail

CACHE_DIR="${HOME}/.cache/kubeconform"
mkdir -p "$CACHE_DIR"

for file in "$@"; do
	if [ -f "$file" ]; then
		chart_dir="$(dirname -- "$file")"
		chart_dirname="${chart_dir##*/}"
		if [ "$chart_dirname" = "templates" ]; then
			chart_dir="$(dirname -- "$chart_dir")"
		fi
	else
		chart_dir="$file"
	fi
	if [ -f "$chart_dir/Chart.yaml" ]; then
		release="$(basename "$chart_dir")"
		helm template "$release" "$chart_dir" --kube-version 1.36.0 |
			kubeconform \
				-strict \
				-ignore-missing-schemas \
				-cache "$CACHE_DIR" \
				-kubernetes-version 1.36.0 \
				-schema-location default \
				-schema-location 'https://raw.githubusercontent.com/datreeio/CRDs-catalog/main/{{.Group}}/{{.ResourceKind}}_{{.ResourceAPIVersion}}.json' \
				-summary
	else
		echo "Skipped $file that is not part of the Helm Chart"
	fi
done

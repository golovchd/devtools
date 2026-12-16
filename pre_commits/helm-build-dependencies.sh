#!/bin/bash
set -euo

for file in "$@"; do
	if [ -f "$file" ]; then
		chart="$(dirname -- "$file")"
	else
		chart="$file"
	fi
	if [ -f "$chart/Chart.yaml" ]; then
		helm dependency build "$chart"
	else
		echo "Skipped $file that is not part of the Helm Chart"
	fi
done

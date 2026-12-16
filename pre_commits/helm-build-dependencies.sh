#!/bin/bash
set -euo pipefail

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
		helm dependency build "$chart_dir"
	else
		echo "Skipped $file that is not part of the Helm Chart"
	fi
done

#!/usr/bin/env bash

set -euo pipefail

declare -r pipeline_file=${1:?missing pipeline file}

declare -r tasks_without_message='
  .spec.tasks[] |
  select(.taskRef.resolver == "bundles") |
  select(.taskRef.params[] | select(.name == "name" and .value == "task-with-migration")) |
  select([.params[] | select(.name == "MESSAGE")] | length == 0)
'

matching_tasks=$(yq "$tasks_without_message | .name" "$pipeline_file")
if [[ -n "$matching_tasks" ]]; then
  yq -i "($tasks_without_message).params += [{\"name\": \"MESSAGE\", \"value\": \"working\"}]" "$pipeline_file"
fi

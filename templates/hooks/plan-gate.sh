#!/usr/bin/env bash
# Blocks 'terraform apply' unless a plan file
# exists, is newer than nothing, and a human marked
# it reviewed. Exit code 2 blocks the call; whatever
# we print to stderr goes back to the agent.

cmd=$(jq -r '.tool_input.command // empty')

case "$cmd" in
  *terraform*apply*) ;;    # the command we care about
  *) exit 0 ;;             # all else passes through
esac

plan="tfplan"
marker=".plan-reviewed"

if [[ ! -f "$plan" ]]; then
  echo "Blocked: no $plan found. Run:" >&2
  echo "terraform plan -out=$plan" >&2
  exit 2
fi

if [[ ! -f "$marker" || "$plan" -nt "$marker" ]]; then
  echo "Blocked: this plan is not reviewed." >&2
  echo "A human reads it. Then: touch $marker" >&2
  exit 2
fi

if [[ "$cmd" != *"$plan"* ]]; then
  echo "Blocked: apply must use the reviewed" >&2
  echo "plan file: terraform apply $plan" >&2
  exit 2
fi

exit 0

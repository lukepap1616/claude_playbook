#!/bin/bash
# PreToolUse on Read|Edit|Write|MultiEdit|NotebookEdit|Grep|Glob. Fails open. bash 3.2 OK.
command -v jq >/dev/null 2>&1 || exit 0
in=$(cat)
tool=$(jq -r '.tool_name // empty' <<<"$in" 2>/dev/null)
targets=$(jq -r '.tool_input | [.file_path, .notebook_path, .path, .glob, (if .file_path == null then .pattern else empty end)] | map(select(type=="string")) | .[]' <<<"$in" 2>/dev/null)
[ -z "$targets" ] && exit 0
hit=""
while IFS= read -r f; do
  f=${f//\\//}; b=${f##*/}
  case "$b" in .env.example|.env.sample|.env.template|.env.dist|*.pub|known_hosts) continue;; esac
  case "$b" in
    .env|.env.*|.env\**|*.env|.envrc|.dev.vars|.dev.vars.*|.npmrc|.pypirc|.netrc|.pgpass|.git-credentials|\
    *.pem|*.key|*.p12|*.pfx|id_rsa|id_ed25519|id_ecdsa|credentials|credentials.json|service-account*.json) hit="$b";;
  esac
  case "$f" in */.aws/*|*/.ssh/*|*/.config/gcloud/*|*/.kube/config|*/.docker/config.json|*/.gnupg/*) hit="$f";; esac
  [ -n "$hit" ] && break
done <<<"$targets"
[ -z "$hit" ] && exit 0
case "$tool" in
  Read|Grep|Glob) d=deny; r="env-guard: $hit holds secrets and stays out of the conversation. Use .env.example for names, or ask the user.";;
  *) d=ask; r="env-guard: writing $hit. Approve only if you asked for it; never paste real secret values into chat.";;
esac
jq -n --arg d "$d" --arg r "$r" '{hookSpecificOutput:{hookEventName:"PreToolUse",permissionDecision:$d,permissionDecisionReason:$r}}'
exit 0

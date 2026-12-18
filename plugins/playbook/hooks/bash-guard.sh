#!/bin/bash
# PreToolUse on Bash (base layer, needs only jq). bash 3.2 compatible, fails open.
#   deny: force-push (all forms), --no-verify, commit -n
#   ask : destructive git, rm -r, sudo, curl|sh, reading secret files, prod deploys / DB resets / publish
# Quoted text is removed before the git checks (commit messages), but the bodies of
# sh -c / bash -c / eval '...' are pulled out and checked as commands too, and secret-file
# and prod checks run on the text with only the quote characters deleted.
command -v jq >/dev/null 2>&1 || exit 0
cmd=$(jq -r '.tool_input.command // empty' 2>/dev/null)
[ -z "$cmd" ] && exit 0

# 1. bodies of nested shells: (ba|z|da|k)sh -c '...', eval "...", up to 3 levels
inner=""; cur="$cmd"
for _ in 1 2 3; do
  got=$(printf '%s\n' "$cur" | grep -oE "((^|[^[:alnum:]_])(ba|z|da|k)?sh[[:space:]]+(-[a-zA-Z]+[[:space:]]+)*-[a-zA-Z]*c[a-zA-Z]*|eval)[[:space:]]+('[^']*'|\"([^\"\\\\]|\\\\.)*\")" \
        | sed -E "s/^[^'\"]*['\"]//; s/['\"]$//; s/\\\\\"/\"/g")
  [ -z "$got" ] && break
  inner="$inner
$got"; cur="$got"
done
s=$(printf '%s\n%s' "$cmd" "$inner" | sed -E "s/\"([^\"\\\\]|\\\\.)*\"//g; s/'[^']*'//g")
u=$(printf '%s\n%s' "$cmd" "$inner" | tr -d "\"'\\\\")   # quote chars gone, content kept

verdict=""; why=""
set_v(){ if [ "$1" = deny ] || [ -z "$verdict" ]; then verdict="$1"; why="$2"; fi; }
split(){ printf '%s\n' "$1" | awk '{gsub(/&&|\|\||;|\||&|\$\(|`/,"\n"); print}'; }  # awk, not sed \n: BSD sed has no \n in replacements
norm(){ # strip leading space, VAR=x, sudo, wrappers, npx-style runners
  sed -E 's/^[[:space:]({]+//; s/[[:space:]]*[)}]+[[:space:]]*$//; s/^([A-Za-z_][A-Za-z0-9_]*=[^[:space:]]*[[:space:]]+)*//;
          s/^sudo([[:space:]]+-[a-zA-Z]+)*[[:space:]]+//;
          s/^(env|command|builtin|nohup|time|nice|stdbuf|xargs|timeout [0-9a-z.]+)[[:space:]]+//;
          s/^(npx( -y| --yes)?|pnpm (exec|dlx)|yarn( dlx)?|bunx|bun x|npm exec( --)?)[[:space:]]+//'; }

PROD='^(((pnpm|yarn|bun|npx)[[:space:]]+)?)(vercel([[:space:]].*)?[[:space:]](--prod|--production|promote|alias)|netlify[[:space:]]+deploy[[:space:]].*--prod|supabase[[:space:]]+(db[[:space:]]+(reset|push)|migration[[:space:]]+(repair|squash))|prisma[[:space:]]+(migrate[[:space:]]+(reset|deploy)|db[[:space:]]+push)|drizzle-kit[[:space:]]+(push|drop|migrate)|(npm|pnpm|yarn|bun)[[:space:]]+publish|(fly|flyctl)[[:space:]]+deploy|wrangler[[:space:]]+(deploy|publish|d1[[:space:]]+execute.*--remote)|railway[[:space:]]+up|terraform[[:space:]]+(apply|destroy)|kubectl[[:space:]]+(apply|delete)|gh[[:space:]]+release[[:space:]]+create|firebase[[:space:]]+deploy)([[:space:]]|$)'
if grep -qE '(curl|wget)[^|;&]*\|[[:space:]]*(sudo +)?(ba|z|da)?sh([[:space:]]|$)' <<<"$s"; then set_v ask "pipes a download into a shell"; fi

while IFS= read -r seg; do
  grep -qE '^[[:space:]]*sudo([[:space:]]|$)' <<<"$seg" && set_v ask "uses sudo"
  seg=$(norm <<<"$seg")
  if grep -qE '^git([[:space:]]+(-C[[:space:]]+[^[:space:]]+|-c[[:space:]]+[^[:space:]]+|--[a-z-]+=[^[:space:]]+))*[[:space:]]+' <<<"$seg"; then
    rest=$(sed -E 's/^git([[:space:]]+(-C[[:space:]]+[^[:space:]]+|-c[[:space:]]+[^[:space:]]+|--[a-z-]+=[^[:space:]]+))*[[:space:]]+//' <<<"$seg")
    sub=${rest%% *}; args=" ${rest#"$sub"} "
    grep -qE ' --no-verify( |=)' <<<"$args" && set_v deny "--no-verify skips the checks"
    case "$sub" in
      push) if grep -qE ' --force(-with-lease|-if-includes)?( |=)| -[a-zA-Z]*f[a-zA-Z]* | \+[^ ]' <<<"$args"; then set_v deny "force-push rewrites shared history"
            elif grep -qE ' --delete( |=)| :[^ ]+ ' <<<"$args"; then set_v ask "deletes a remote branch"; fi;;
      commit) grep -qE ' -[a-zA-Z]*n[a-zA-Z]* ' <<<"$args" && set_v deny "commit -n skips the hooks";;
      reset) grep -qE ' --hard( |$)' <<<"$args" && set_v ask "reset --hard discards work";;
      clean) grep -qE ' -[a-zA-Z]*f' <<<"$args" && set_v ask "clean -f deletes untracked files";;
      branch) grep -qE ' -D( |$)' <<<"$args" && set_v ask "branch -D deletes unmerged work";;
      checkout|restore) grep -qE ' (\.|-- \.)( |$)' <<<"$args" && set_v ask "discards all local edits";;
    esac
  fi
  grep -qE '^rm[[:space:]]+(.*[[:space:]])?-[a-zA-Z]*[rR]' <<<"$seg" && set_v ask "recursive delete"
  grep -qE "$PROD" <<<"$seg" && set_v ask "production deploy, publish or database reset"
done < <(split "$s")

# 2. secret files and prod actions: checked on $u so quoting can't hide them
SECRET='(^|[[:space:]/=<>(,:@])(\.env(\.[A-Za-z0-9_-]+)?|\.envrc|\.dev\.vars(\.[A-Za-z0-9_-]+)?|\.npmrc|\.pypirc|\.netrc|\.pgpass|\.git-credentials|credentials(\.json)?|id_(rsa|ed25519|ecdsa)|[^[:space:]/]+\.(pem|key|p12|pfx)|service-account[^[:space:]]*\.json|\.aws/[^[:space:]]*|\.ssh/[^[:space:]]+)([[:space:]),;:]|$)'
SAFE='[^[:space:]]*(\.env\.(example|sample|template|dist)|\.pub|known_hosts)([[:space:]),;:]|$)'
READER='^(cat|tac|nl|less|more|head|tail|bat|batcat|grep|egrep|fgrep|rg|ag|ack|source|\.|sed|awk|gawk|cut|sort|uniq|strings|od|hexdump|xxd|base64|openssl|gpg|cp|mv|scp|rsync|tar|zip|gzip|curl|wget|jq|yq|paste|diff|cmp|tee|dd|node|deno|bun|python[0-9.]*|ruby|perl|php|vi|vim|nano|code|open|pbcopy|xclip|dotenv)([[:space:]]|$)'
while IFS= read -r seg; do
  seg=$(norm <<<"$seg")
  t=$(sed -E "s/$SAFE/ /g" <<<"$seg")
  if grep -qE "$SECRET" <<<"$t" && { grep -qE "$READER" <<<"$t" || grep -qE '<[[:space:]]*[^[:space:]<]' <<<"$t"; }; then
    set_v ask "reads or copies a secrets file (.env, keys, credentials)"; fi
  grep -qiE '(drop[[:space:]]+(database|schema|table)|truncate[[:space:]]+table)' <<<"$seg" && set_v ask "destructive SQL"
done < <(split "$u")

[ -z "$verdict" ] && exit 0
jq -n --arg d "$verdict" --arg r "bash-guard: $why. $( [ "$verdict" = deny ] && echo 'Blocked by the base playbook; ask the user to run it themselves if truly needed.' || echo 'Approve only if the user asked for it.')" \
  '{hookSpecificOutput:{hookEventName:"PreToolUse",permissionDecision:$d,permissionDecisionReason:$r}}'
exit 0

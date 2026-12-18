#!/bin/bash
# PreToolUse on Edit|Write|MultiEdit: asks when a change to a test file adds skips/focus,
# tautologies, or removes assertions. Fails open.
command -v jq >/dev/null 2>&1 || exit 0
in=$(cat)
f=$(jq -r '.tool_input.file_path // empty' <<<"$in" 2>/dev/null); f=${f//\\//}
grep -qE '(^|/)(tests?|__tests__|spec|e2e)/|\.(test|spec)\.[cm]?[jt]sx?$|_test\.(go|py|rb)$|(^|/)test_[^/]*\.py$|_spec\.rb$|Test\.(java|kt|cs)$' <<<"$f" || exit 0
old=$(jq -r '.tool_input | if .edits then [.edits[].old_string]|join("\n") else (.old_string // empty) end' <<<"$in")
new=$(jq -r '.tool_input | if .edits then [.edits[].new_string]|join("\n") else (.new_string // .content // empty) end' <<<"$in")
[ "$(jq -r '.tool_name' <<<"$in")" = Write ] && [ -f "$f" ] && old=$(cat "$f")
WEAK='(^|[^[:alnum:]_.])(it|test|describe|context)\.(skip|only|todo)([^[:alnum:]_]|$)|(^|[^[:alnum:]_.])(xit|xdescribe|xtest|fit|fdescribe)\(|@pytest\.mark\.(skip|xfail)|pytest\.skip\(|@unittest\.skip|(^|[^[:alnum:]_])t\.Skip(Now)?\(|@Disabled|@Ignore|expect\((true|1)\)\.toBe\((true|1)\)|assert True([^[:alnum:]_]|$)|assert 1 == 1|\|\| *true|--passWithNoTests'
ASSERT='expect\(|assert|\.should|require\.|t\.(Error|Fatal)|toThrow|toEqual|toBe\('
n_old=$(printf '%s' "$old" | grep -cE "$WEAK"); n_new=$(printf '%s' "$new" | grep -cE "$WEAK")
a_old=$(printf '%s' "$old" | grep -oE "$ASSERT" | wc -l); a_new=$(printf '%s' "$new" | grep -oE "$ASSERT" | wc -l)
why=""
[ "$n_new" -gt "$n_old" ] && why="adds a skip/only/xfail or an always-true assertion"
[ "$a_new" -lt "$a_old" ] && why="${why:+$why; }removes assertions ($a_old -> $a_new)"
[ -z "$why" ] && exit 0
jq -n --arg r "test-guard: this edit to ${f##*/} $why. Approve only if the user asked to change the test, not to make a failure go away." \
  '{hookSpecificOutput:{hookEventName:"PreToolUse",permissionDecision:"ask",permissionDecisionReason:$r}}'
exit 0

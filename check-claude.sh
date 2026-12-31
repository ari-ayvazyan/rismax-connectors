#!/usr/bin/env bash
# Checks the Claude plugin before it goes to Anthropic's directory. The directory refuses every text change of a live
# plugin that contains web addresses, code blocks or commands, and it refuses a changed name, title or author. The old
# listing was stuck between the two rules: its author.url could neither stay nor go. So the plugin has none of these
# from its first version on; the links live in store.json for the ChatGPT and Microsoft packages.
# One address stays on purpose: privacyPolicyUrl. Should the directory object to it, it can be removed in an update,
# because it is not part of the name, title or author. The README names rismax.at (without https) as the place data is
# sent to. Needs bash, jq and grep.
set -euo pipefail
cd "$(dirname "$0")"
p=plugins/rismax-claude
m=$p/.claude-plugin/plugin.json
fail=0
err() { echo "${GITHUB_ACTIONS:+::error::}$1" >&2; fail=1; }

# fixed for good: the directory compares them with the live version
[ "$(jq -r .name "$m")" = rismax ] || err "$m: name must stay rismax"
[ "$(jq -r .displayName "$m")" = "RISmax - Österr. Rechte" ] || err "$m: displayName must stay as it is in the listing"
[ "$(jq -cS .author "$m")" = '{"email":"ari@itdo.at","name":"Ari Michael Ayvazyan"}' ] \
  || err "$m: author must stay as it is in the listing, without url"

jq -e '.version | test("^[0-9]+\\.[0-9]+\\.[0-9]+$")' "$m" >/dev/null || err "$m: version must be x.y.z"
[ "$(jq -r .privacyPolicyUrl "$m")" = https://rismax.at/datenschutz ] || err "$m: privacyPolicyUrl missing"
# the key is the name people see under "Connectors"; the directory refuses any later change of the server entry
[ "$(jq -cS .mcpServers "$p/.mcp.json")" = '{"RISmax":{"type":"http","url":"https://rismax.at/mcp"}}' ] \
  || err "$p/.mcp.json: the server entry must stay as it is in the listing"
# the store shows only an icon uploaded in the portal (square, 512 to 2048 px); the file here is the same picture
side=$(od -An -tu1 -j16 -N8 "$p/.claude-plugin/icon.png" | awk '{print $3*256+$4, $7*256+$8}')
[ "$side" = "1024 1024" ] || err "$p/.claude-plugin/icon.png: must be 1024 x 1024 px, is $side"
# claude.ai refuses header names it has not approved, and then nobody can connect in chat (2.63.1)
jq -e '[.mcpServers[] | has("headers")] | any | not' "$p/.mcp.json" >/dev/null || err "$p/.mcp.json: no headers, claude.ai refuses unknown names"
jq -e '.description | length <= 200' "$m" >/dev/null || err "$m: description longer than 200 characters"

address='https?://|www\.|[a-z0-9-]+\.(at|com|org|net|io|eu|dev|app|ai|md|sh|json)([^a-z]|$)'
command='```|~~~|\$[A-Z{(]|&#|(^|[^a-z])(npm|npx|pip|uvx|curl|wget|bash|brew|git)([^a-z]|$)|/plugin|SessionStart|(CLAUDE|AGENTS)\.md|--[a-z]+-?[a-z]+|\]\('
# text on stdin; always fed by redirection, because in a pipe the failure would be lost in a subshell
found() { # $1 what, $2 pattern, $3 file name
  local hit
  if hit=$(grep -niE -- "$2" | cut -c1-160); then err "$3: $1 the directory objects to: $hit"; fi
}
found "address" "$address" "$m" < <(jq 'del(.privacyPolicyUrl, .author.email, .icon)' "$m")
for f in "$p"/skills/*/SKILL.md; do
  grep -qE '^description: ".*"\s*$' "$f" || err "$f: put the description in double quotes (a colon in it breaks the YAML)"
done
while IFS= read -r f; do
  found "address" "$address" "$f" < "$f"
  found "command or code" "$command" "$f" < "$f"
done < <(find "$p/skills" -type f)
found "address" "$address" "$p/README.md" < <(sed 's/rismax\.at//g' "$p/README.md")
found "command or code" "$command" "$p/README.md" < "$p/README.md"

[ "$fail" = 0 ] || exit 1
echo "$p: Claude plugin $(jq -r .version "$m") keeps the directory's rules"

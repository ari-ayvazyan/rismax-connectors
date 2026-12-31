#!/usr/bin/env bash
# Builds the Microsoft 365 Copilot app package: a declarative agent whose action is the RISmax MCP server. Every text
# and file it shares with the other plugins is read from where it already lives:
#   plugins/rismax-claude/.claude-plugin/plugin.json   name, version, description, author; icon.png -> both app icons
#   store.json                          title and links that the Claude plugin leaves out
#   plugins/rismax-claude/.mcp.json                    the MCP server URL
#   plugins/rismax-claude/skills/rismax-recherche      the agent's instructions (the skill without its front matter), followed by
#   microsoft/rechercheweg.md           the research path with the tools, for Copilot only: described, not ordered
#   plugins/rismax-claude/README.md                    the start of the full description (<!-- store:de --> / <!-- store:en --> paragraphs)
#   microsoft/store.md                  the rest of it, for Microsoft only: audience, products, limitations, links
#   chatgpt/openai.json                 the conversation starters (interface.defaultPrompt) and the accent colour
#   microsoft/m365.json                 only what Microsoft alone has: app id, short name, short descriptions,
#                                       the OAuth configuration id (reference_id) and the registration data
# Output: <out> (default dist/microsoft) with manifest.json, declarativeAgent.json, ai-plugin.json, color.png,
# outline.png, en.json (the English strings; the manifest itself is German); zip its contents for upload (Agents Toolkit / WIQD / Teams admin center / Partner Center).
# Next to it <out>-store with de.html and en.html: the same full descriptions as HTML, to paste into Partner Center.
# Needs bash, jq and node. Checks Microsoft's length limits and fails on a violation.
set -euo pipefail
cd "$(dirname "$0")"
out=${1:-dist/microsoft}
# the shared manifest: the Claude plugin's plus store.json (title and links the Claude plugin leaves out)
c=$(mktemp)
trap 'rm -f "$c"' EXIT
jq -s '.[0] * .[1]' plugins/rismax-claude/.claude-plugin/plugin.json store.json > "$c"
o=chatgpt/openai.json
m=microsoft/m365.json

# a store paragraph of plugins/rismax-claude/README.md (same as build-chatgpt.sh)
store() {
  tr -d '\r' < plugins/rismax-claude/README.md | awk -v s="<!-- store:$1" -v e="<!-- /store:$1 -->" \
    'index($0, e) == 1 {p = 0} p && $0 == "" {sep = "\n\n"; next} p {printf "%s%s", sep, $0; sep = " "} index($0, s) == 1 {p = 1}'
}
# the paragraphs for Microsoft only: lines stay as they are
extra() {
  tr -d '\r' < microsoft/store.md | awk -v s="<!-- store:$1 -->" -v e="<!-- /store:$1 -->" '$0 == e {p = 0} p {print} $0 == s {p = 1}'
}
for l in de en; do
  [ -n "$(store $l)" ] || { echo "plugins/rismax-claude/README.md: no <!-- store:$l --> paragraph" >&2; exit 1; }
  [ -n "$(extra $l)" ] || { echo "microsoft/store.md: no <!-- store:$l --> paragraph" >&2; exit 1; }
done
de=$(store de)$'\n\n'$(extra de)
en=$(store en)$'\n\n'$(extra en)
# the skill without its front matter
instructions=$(tr -d '\r' < plugins/rismax-claude/skills/rismax-recherche/SKILL.md | awk 'NR == 1 && /^---$/ {f = 1; next} f && /^---$/ {f = 0; next} !f')
instructions+=$'\n\n'$(tr -d '\r' < microsoft/rechercheweg.md)
url=$(jq -r '.mcpServers.RISmax.url' plugins/rismax-claude/.mcp.json)
ref=$(jq -r '.oauth.referenceId' "$m")
if [ -z "$ref" ]; then
  echo "warning: microsoft/m365.json oauth.referenceId is empty: the package builds, but the action cannot sign in" >&2
  echo "         until the OAuth registration exists (see microsoft/README.md)" >&2
fi

rm -rf "$out" "$out-store"
mkdir -p "$out" "$out-store"
node microsoft/icons.mjs plugins/rismax-claude/.claude-plugin/icon.png "$out"

# plugin manifest v2.4: the MCP server as the agent's action, tools discovered at run time (functions [] and "*")
jq -n --slurpfile c "$c" --slurpfile m "$m" --arg url "$url" --arg ref "$ref" '
  ($c[0]) as $c | ($m[0]) as $m | {
    "$schema": "https://developer.microsoft.com/json-schemas/copilot/plugin/v2.4/schema.json",
    schema_version: "v2.4",
    name_for_human: $m.nameForHuman,
    namespace: $c.name,
    description_for_human: $m.shortDescription,
    description_for_model: $c.description,
    contact_email: $c.author.email,
    legal_info_url: $c.termsOfServiceUrl,
    privacy_policy_url: $c.privacyPolicyUrl,
    functions: [],
    runtimes: [{
      type: "RemoteMCPServer",
      auth: {type: "OAuthPluginVault", reference_id: $ref},
      spec: {url: $url},
      run_for_functions: ["*"]
    }]
  }' > "$out/ai-plugin.json"

# declarative agent manifest v1.9
jq -n --slurpfile c "$c" --slurpfile o "$o" --arg instructions "$instructions" '
  ($c[0]) as $c | {
    "$schema": "https://developer.microsoft.com/json-schemas/copilot/declarative-agent/v1.9/schema.json",
    version: "v1.9",
    name: $c.displayName,
    description: $c.description,
    instructions: $instructions,
    conversation_starters: [$o[0].interface.defaultPrompt[] | {text: .}],
    actions: [{id: $c.name, file: "ai-plugin.json"}],
    behavior_overrides: {default_response_mode: "Think deeper"}
  }' > "$out/declarativeAgent.json"

# app manifest
jq -n --slurpfile c "$c" --slurpfile o "$o" --slurpfile m "$m" --arg de "$de" '
  ($c[0]) as $c | ($m[0]) as $m | {
    "$schema": "https://developer.microsoft.com/json-schemas/teams/v1.30/MicrosoftTeams.schema.json",
    manifestVersion: "1.30",
    version: $c.version,
    id: $m.appId,
    developer: {
      name: $c.author.name,
      websiteUrl: $c.homepage,
      privacyUrl: $c.privacyPolicyUrl,
      termsOfUseUrl: $c.termsOfServiceUrl
    },
    name: {short: $c.displayName, full: $c.displayName},
    description: {short: $m.shortDescription, full: $de},
    icons: {color: "color.png", outline: "outline.png"},
    accentColor: $o[0].interface.brandColor,
    localizationInfo: {defaultLanguageTag: "de", additionalLanguages: [{languageTag: "en", file: "en.json"}]},
    copilotAgents: {declarativeAgents: [{id: $c.name, file: "declarativeAgent.json"}]}
  }' > "$out/manifest.json"

# the English strings of the app manifest (Partner Center warns about the schema address without /en-us/)
jq -n --slurpfile c "$c" --slurpfile m "$m" --arg en "$en" '
  ($c[0]) as $c | ($m[0]) as $m | {
    "$schema": "https://developer.microsoft.com/en-us/json-schemas/teams/v1.30/MicrosoftTeams.Localization.schema.json",
    "name.short": $c.displayName,
    "name.full": $c.displayName,
    "description.short": $m.shortDescriptionEn,
    "description.full": $en
  }' > "$out/en.json"

# the full descriptions as HTML for Partner Center (paragraphs, lists, links), the same text as in the package
html() {
  jq -rn --arg t "$1" '
    def esc: gsub("&"; "&amp;") | gsub("<"; "&lt;") | gsub(">"; "&gt;")
      | gsub("(?<u>https://[^ ]+)"; "<a href=\"\(.u)\">\(.u)</a>");
    [$t | split("\n\n")[] | split("\n")
      | (map(select(startswith("- ") | not) | "<p>\(esc)</p>") | join("")) as $p
      | (map(select(startswith("- ")) | "<li>\(.[2:] | esc)</li>") | join("")) as $li
      | $p + (if $li == "" then "" else "<ul>\($li)</ul>" end)] | join("")'
}
html "$de" > "$out-store/de.html"
html "$en" > "$out-store/en.html"

# Microsoft's limits (app manifest 1.30, declarative agent 1.9, plugin manifest 2.4)
fail=0
limit() { # $1 file, $2 jq path, $3 max length
  n=$(jq -r "$2 | length" "$out/$1")
  if [ "$n" -gt "$3" ]; then echo "$1 $2: $n characters, at most $3" >&2; fail=1; fi
}
limit manifest.json .developer.name 32
limit manifest.json .name.short 30
limit manifest.json .name.full 100
limit manifest.json .description.short 80
limit manifest.json .description.full 4000
limit en.json '."name.short"' 30
limit en.json '."name.full"' 100
limit en.json '."description.short"' 80
limit en.json '."description.full"' 4000
limit declarativeAgent.json .name 100
limit declarativeAgent.json .description 1000
limit declarativeAgent.json .instructions 8000
limit declarativeAgent.json .conversation_starters 12
limit ai-plugin.json .name_for_human 20
limit ai-plugin.json .description_for_human 100
limit ai-plugin.json .description_for_model 2048
jq -e '.accentColor | test("^#[0-9a-fA-F]{6}$")' "$out/manifest.json" >/dev/null || { echo "accentColor is not #RRGGBB" >&2; fail=1; }
jq -e '.id | test("^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$")' "$out/manifest.json" >/dev/null \
  || { echo "microsoft/m365.json appId is not a GUID" >&2; fail=1; }
[ "$fail" = 0 ] || exit 1

echo "$out: Microsoft 365 Copilot agent $(jq -r .version "$out/manifest.json")"

#!/usr/bin/env bash
# Builds the ChatGPT/Codex plugin from the Claude plugin, so every shared text and file exists once in this repo:
#   plugins/rismax-claude/              name, version, description, author, keywords, skills, MCP server URL,
#                                logo (.claude-plugin/icon.png, the directory reads it there),
#                                and in its README.md the store texts (<!-- store:de --> and <!-- store:en -->)
#   store.json                   title and links that the Claude plugin leaves out (check-claude.sh says why)
#   chatgpt/openai.json          only what ChatGPT has and Claude does not: short description, capabilities, prompts,
#                                category, colour, review test cases, release notes, English subtitle
#   chatgpt/assets/icon.png      the composer icon
# Output: <out> (default dist/chatgpt) with plugin.json, .codex-plugin/plugin.json, mcp.json, .mcp.json, skills/,
# assets/; zip its contents for the OpenAI plugin dashboard. Needs bash and jq.
set -euo pipefail
cd "$(dirname "$0")"
out=${1:-dist/chatgpt}
# the shared manifest: the Claude plugin's plus store.json (title and links the Claude plugin leaves out)
c=$(mktemp)
trap 'rm -f "$c"' EXIT
jq -s '.[0] * .[1]' plugins/rismax-claude/.claude-plugin/plugin.json store.json > "$c"
o=chatgpt/openai.json

# a store paragraph of plugins/rismax-claude/README.md: the lines between <!-- store:X ... --> and <!-- /store:X -->, joined
store() {
  local t
  t=$(tr -d '\r' < plugins/rismax-claude/README.md | awk -v s="<!-- store:$1" -v e="<!-- /store:$1 -->" \
    'index($0, e) == 1 {p = 0} p && $0 == "" {sep = "\n\n"; next} p {printf "%s%s", sep, $0; sep = " "} index($0, s) == 1 {p = 1}')
  [ -n "$t" ] || { echo "plugins/rismax-claude/README.md: no <!-- store:$1 --> paragraph" >&2; exit 1; }
  printf '%s' "$t"
}
de=$(store de)
en=$(store en)
url=$(jq -r '.mcpServers.RISmax.url' plugins/rismax-claude/.mcp.json)

rm -rf "$out"
mkdir -p "$out/.codex-plugin" "$out/assets"
cp -r plugins/rismax-claude/skills "$out/"
cp plugins/rismax-claude/.claude-plugin/icon.png "$out/assets/logo.png"
cp chatgpt/assets/icon.png "$out/assets/"

# the extension with the parts taken from the Claude plugin
ext=$(jq --slurpfile c "$c" --arg de "$de" --arg en "$en" '
  ($c[0]) as $c
  | .interface = ({displayName: $c.displayName, shortDescription: .interface.shortDescription, longDescription: $de,
      developerName: $c.author.name, category: .interface.category, capabilities: .interface.capabilities,
      websiteURL: $c.homepage, supportURL: $c.supportUrl, privacyPolicyURL: $c.privacyPolicyUrl,
      termsOfServiceURL: $c.termsOfServiceUrl} + (.interface | del(.shortDescription, .category, .capabilities)))
  | .publication.translations["en-US"].description = $en' "$o")
common='{name, version, description, author, homepage, keywords}'

jq --argjson ext "$ext" "{\"\$schema\": \"https://agent-plugins.org/schemas/1.0.0/plugin.schema.json\"} + $common
  + {extensions: {\"com.openai\": \$ext}}" "$c" > "$out/plugin.json"
jq --argjson ext "$ext" "$common + {skills: \"./skills/\", mcpServers: \"./.mcp.json\", interface: \$ext.interface,
  extensions: {\"com.openai\": (\$ext | del(.interface))}}" "$c" > "$out/.codex-plugin/plugin.json"

# OpenAI asks for the OAuth endpoints in the file even though the server publishes them (RFC 8414 metadata)
origin=$(printf '%s' "$url" | sed -E 's#^(https://[^/]+).*#\1#')
auth=$(jq -n --arg o "$origin" '{"com.openai": {"auth": {type: "oauth", authorizationUrl: "\($o)/oauth/authorize",
  tokenUrl: "\($o)/oauth/token", registrationUrl: "\($o)/oauth/register", client: {mode: "dcr"}}}}')
jq -n --arg u "$url" --argjson a "$auth" '{mcpServers: {rismax: {url: $u, extensions: $a}}}' > "$out/.mcp.json"
jq -n --arg u "$url" --argjson a "$auth" '{"$schema": "https://agent-plugins.org/schemas/1.0.0/mcp.schema.json",
  mcpServers: {rismax: {type: "streamable-http", url: $u, extensions: $a}}}' > "$out/mcp.json"

echo "$out: ChatGPT plugin $(jq -r .version "$out/plugin.json")"

# AGENTS.md

## What this is
pingwin-skills is a Claude Code plugin of Russian-language skills for spec-driven development (PINGWIN x AIRL workshop). It is not an application: the repo is markdown only, with no product source code, build or tests. The process is adapted from github/spec-kit (MIT).

## Layout
```text
.claude-plugin/
  plugin.json        # plugin manifest
  marketplace.json   # marketplace manifest (the repo is its own marketplace)
skills/              # 14 skills, one folder each (SKILL.md + optional references/)
  _shared/           # shared references, NOT skills: rules.md, artifacts.md
agents/              # spec-critic.md, verifier.md
install.sh           # copies skills/ and agents/ into ~/.claude
INSTALL.md           # step-by-step install guide for workshop participants
```

## Commands
There is nothing to build or test. Do not run `install.sh` here: it writes into `~/.claude` of whoever runs it.
Useful checks before committing:
```bash
for d in skills/*/; do n=$(basename "$d"); [ "$n" = _shared ] && continue; grep -q "^name: $n$" "$d/SKILL.md" || echo "name mismatch: $n"; done
python3 -m json.tool .claude-plugin/plugin.json >/dev/null && python3 -m json.tool .claude-plugin/marketplace.json >/dev/null
```

## Rules for editing skills
- Skills are written in Russian. Identifiers, file names and paths are Latin.
- The frontmatter `description` is what the model uses to decide whether to call a skill. Write it in detail and in the third person: what it does, when to run it, what it writes, what it does not do.
- The `name` field must match the folder name.
- Do not duplicate logic between skills. Shared rules live in `skills/_shared/rules.md`, file layout in `skills/_shared/artifacts.md`. Skills link to them instead of restating them.
- Every skill ends with a "Чего не делай" section. It matters more than it looks: limits are followed better than instructions.
- Keep SKILL.md compact. Move long templates into `references/`.

## After editing
Bump `version` in `.claude-plugin/plugin.json` and `metadata.version` in `.claude-plugin/marketplace.json`, otherwise installed copies of the plugin will not update.

## Do not
- Do not add product code, `node_modules/` or `.env` files (gitignored).
- Do not rename skill folders without updating `name`, cross-links and the README tables.

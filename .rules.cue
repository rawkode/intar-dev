package cuenv

import "github.com/cuenv/cuenv/schema/rules"

// The repository's .gitignore. cuenv adds scripts.gen.cue itself.
rules.#DirectoryRules & {
	ignore: git: [
		".env",
		".DS_Store",
		"target/",
		"node_modules/",
		"__pycache__/",
		".tmp/",
		".work/",
		"dist/",
		"",
		"# wrangler local state",
		".wrangler/",
		"",
		"# impeccable review screenshots (ephemeral)",
		".impeccable/review/",
		"# impeccable hook cache and per-session question state (the shared config.json is tracked)",
		".impeccable/hook.cache.json",
		".impeccable/questions/",
		"",
		"# local Claude preview config",
		".claude/launch.json",
		"",
		"# cuenv run reports",
		".cuenv/",
		"",
		"# Claude Code local files",
		".claude/worktrees/",
		".claude/settings.local.json",
		".claude/scheduled_tasks.lock",
		".claude/scheduled_tasks.json",
	]
}

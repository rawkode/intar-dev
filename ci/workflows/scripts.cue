package workflows

// The run steps of the workflows in this package are the scripts in
// tools/workflows/<workflow>, one task each, named <prefix><file>. They belong
// to the intar-ci project in ci/env.cue, so a step runs
// `cuenv task -p ci --package ci <name>` with the environment GitHub gives it.
//
// Each script runs from the repository root as bash, with its own shebang and
// errexit, and with the whole environment of the step. cuenv sets CLICOLOR_FORCE
// and FORCE_COLOR on a terminal, which makes `gh api` write coloured JSON even
// into a pipe; a step reads that JSON with jq, so both are 0, which cuenv keeps.
//
// (A regular struct rather than a definition: a definition would close dir,
// which gets a path from the schema.)
//
// A script that uses production credentials or changes something outside the
// runner starts with `. "$(dirname "$0")/../lib/github-only.sh"`, which
// refuses to go on outside GitHub Actions, so a local `cuenv task` cannot reach
// production with a developer's credentials. The check is in the script, so it
// holds however the file is started.
_stepDir: {
	_dir:    string
	prefix:  *"\(_dir)-" | string
	from:    "module"
	path:    "tools/workflows/\(_dir)"
	dir:     {from: "module"}
	env: {CLICOLOR_FORCE: "0", FORCE_COLOR: "0"}
	rename?: [string]: string
	// Helper files that other scripts source or run, not steps.
	exclude?: [...string]
}

scriptDirs: [
	_stepDir & {_dir: "ci"},
	_stepDir & {_dir: "deploy"},
	_stepDir & {
		_dir: "image-ops"
	},
	_stepDir & {
		_dir:    "kernel"
		exclude: ["latest.sh", "bump.py", "pin.py"]
	},
	_stepDir & {
		_dir:    "qemu"
		exclude: ["bump.sh", "fetch.sh", "latest.sh", "pin.sh", "set.sh"]
	},
	_stepDir & {
		_dir:    "release"
		exclude: ["apply-release-version.sh", "push-bot-branch.sh", "setup-macos-signing.sh", "deps-commits.py"]
		rename: {"plan-release.sh": "release-plan", "update-release-pr.sh": "release-update-pr"}
	},
	_stepDir & {
		_dir:    "website"
		exclude: ["check-scenario-publish-refs.sh", "verify-registry-cleanup-artifact.sh"]
	},
]

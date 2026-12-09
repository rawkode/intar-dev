package workflows

// The run steps of the workflows in this package are the scripts in
// tools/workflows/<workflow>, one task each, named <prefix><file>. They belong
// to the intar-ci project in ci/env.cue, so a step runs
// `cuenv task -p ci --package ci <name>` with the environment GitHub gives it.
//
// Each script runs from the repository root as bash (or its own interpreter),
// with its own shebang and errexit, and with the whole environment of the step.
// Helpers that other scripts source or run sit in the directory's lib/, which
// cuenv does not read.
//
// A script that uses production credentials or changes something outside the
// runner starts with `. "$(dirname "$0")/../lib/github-only.sh"`, which
// refuses to go on outside GitHub Actions, so a local `cuenv task` cannot reach
// production with a developer's credentials. The check is in the script, so it
// holds however the file is started.
scriptDirs: [for d in _workflowDirs {
	from:   "module"
	path:   "tools/workflows/\(d)"
	prefix: "\(d)-"
	dir: from: "module"
}]

_workflowDirs: ["ci", "deploy", "image-ops", "kernel", "qemu", "release", "website"]

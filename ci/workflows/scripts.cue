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
//
// Each directory is read from the repository root, and its scripts are named
// <prefix><file>, so build.sh in kernel and in qemu do not clash.
scriptDirs: [
	{from: "module", path: "tools/workflows/ci", prefix: "ci-", dir: from: "module"},
	{from: "module", path: "tools/workflows/deploy", prefix: "deploy-", dir: from: "module"},
	{from: "module", path: "tools/workflows/image-ops", prefix: "image-ops-", dir: from: "module"},
	{from: "module", path: "tools/workflows/kernel", prefix: "kernel-", dir: from: "module"},
	{from: "module", path: "tools/workflows/qemu", prefix: "qemu-", dir: from: "module"},
	{from: "module", path: "tools/workflows/release", prefix: "release-", dir: from: "module"},
	{from: "module", path: "tools/workflows/website", prefix: "website-", dir: from: "module"},
]

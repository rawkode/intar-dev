package workflows

import (
	"github.com/intar-dev/intar-dev/ci/gha"
)

// A step that runs one of the step tasks, which are the scripts of
// scriptDirs (see scripts.cue). The task is a script, so the name is checked
// when the step runs: `cuenv task -p ci --package ci <name>` fails for a name
// that is not a script of the intar-ci project. The package is named after
// the directory: CUE unifies the root package cuenv files into a package
// cuenv below them (see ci/env.cue).
#StepTask: {
	gha.#Step
	#task!: string
	run:    "cuenv task -p ci --package ci \(#task)"
}

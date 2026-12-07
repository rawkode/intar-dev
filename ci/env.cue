// The workflow step tasks, a project of their own so the root `cuenv task`
// lists only developer tasks. A step runs `cuenv task -p ci --package ci
// <name>`. The tasks are the scripts in tools/workflows, found by `scriptDirs`
// (ci/workflows/scripts.cue) and generated into ci/scripts.gen.cue; each runs
// from the repository root.
//
// The package is not cuenv: CUE unifies the root env.cue into a package cuenv
// directory below it, which would merge the two projects.
package ci

import (
	"github.com/cuenv/cuenv/schema"
	"github.com/intar-dev/intar-dev/ci/workflows"
)

schema.#Project & {
	name:  "intar-ci"
	scriptDirs: workflows.scriptDirs
}

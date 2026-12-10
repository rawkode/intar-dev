module: "github.com/intar-dev/intar-dev"
language: {
	version: "v0.18.0"
}
// CI evaluates this dependency offline from the layers whose digests
// #SetupCuenv in ci/gha/gha.cue pins. Bump both together.
deps: {
	"github.com/cuenv/cuenv@v0": {
		v: "v0.88.1"
	}
}

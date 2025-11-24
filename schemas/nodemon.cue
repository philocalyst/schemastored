// JSON Schema for Nodemon Config
package mypackage

#Nodemon: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/nodemon.json")
	pollingInterval?: _
	if pollingInterval != _|_ {
		null | bool | number | string | [...] | {
			legacyWatch!: _
			...
		}
	}
	nodeArgs?: _
	if nodeArgs != _|_ {
		null | bool | number | string | [...] | {
			exec!: _
			...
		}
	}
	{}

	// set to false to disable color output
	colours?: bool

	// change into <dir> before running the script
	cwd?: string

	// debounce restart for a number of milliseconds
	delay?: number

	// print full debug configuration
	dump?: bool

	// execute script with "app", ie. -x "python -v". May use
	// variables.
	exec?: string

	// The global config file is useful for setting up default
	// executables
	execMap?: {
		...
	}

	// Exit nodemon after crash
	exitcrash?: bool

	// extensions to look for, ie. "js,jade,hbs"
	ext?: string

	// Ignore directory or file. One entry per ignored value.
	// Wildcards are allowed.
	ignore?: [...#pathPattern]

	// root paths to ignore
	ignoreRoot?: [...string]

	// use polling to watch for changes (typically needed when
	// watching over a network/Docker)
	legacyWatch?: bool

	// opt-out of update version check
	noUpdateNotifier?: bool

	// arguments to pass to node if exec is "node"
	"nodeArgs"?: [...]

	// combined with legacyWatch, milliseconds to poll for (default
	// 100)
	"pollingInterval"?: number

	// minimise nodemon messages to start/stop only
	quiet?: bool

	// execute script on change only, not startup
	runOnChangeOnly?: bool
	signal?:          #terminationSignals

	// force nodemon to use spawn (over fork) [node only]
	spawn?: bool

	// set to false to have nodemon pass stdin directly to child
	// process
	stdin?: bool

	// show detail on what is causing restarts
	verbose?: bool

	// Watch directory or file. One entry per watched value. Wildcards
	// are allowed.
	watch?: [...#pathPattern]

	#pathPattern: matchN(>=1, [string, close({
		re!: string
	})])

	#terminationSignals: matchN(>=1, ["SIGTERM", "SIGINT", "SIGQUIT", "SIGKILL", "SIGHUP"])

	#variables: matchN(>=1, ["{{pwd}}", "{{filename}}"])
	...
}

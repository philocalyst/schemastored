// Solidarity
//
// A rule-set and config for the Solidarity JSON checker
package mypackage

import "list"

#SolidaritySchema: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/solidaritySchema.json")
	config?: {
		// Identify what kind output should happen when a check is called
		output?: "moderate" | "verbose" | "silent"
		...
	}

	// List of requirement rules for your particular environment
	requirements!: [string]: list.UniqueItems() & [...matchN(1, [#cli & {
		...
	}, #dir & {
		...
	}, #file & {
		...
	}, #env & {
		...
	}, #shell & {
		...
	}, #custom & {
		...
	}])] & [_, ...]

	// CLI Rule
	#cli: {
		rule!:       "cli"
		binary!:     string
		semver?:     string
		version?:    string
		line?:       int | string
		matchIndex?: int
		platform?:   "darwin" | "macos" | "freebsd" | "linux" | "sunos" | "win32" | "windows"
		error?:      string
		ci?:         bool
		...
	}

	// Custom Rule
	#custom: {
		rule!:     "custom"
		plugin!:   string
		name!:     string
		platform?: "darwin" | "macos" | "freebsd" | "linux" | "sunos" | "win32" | "windows"
		error?:    string
		ci?:       bool

		// A regexp to search the output.
		match?: string
		...
	}

	// Dir Rule
	#dir: {
		rule!:     "dir" | "directory"
		platform?: "darwin" | "macos" | "freebsd" | "linux" | "sunos" | "win32" | "windows"
		error?:    string
		ci?:       bool
		location!: _
		...
	}

	// ENV Rule
	#env: {
		rule!:     "env"
		platform?: "darwin" | "macos" | "freebsd" | "linux" | "sunos" | "win32" | "windows"
		error?:    string
		ci?:       bool
		variable!: _
		...
	}

	// File Rule
	#file: {
		rule!:     "file"
		platform?: "darwin" | "macos" | "freebsd" | "linux" | "sunos" | "win32" | "windows"
		error?:    string
		ci?:       bool
		location!: _
		...
	}

	// Shell Rule
	#shell: {
		rule!:     "shell"
		platform?: "darwin" | "macos" | "freebsd" | "linux" | "sunos" | "win32" | "windows"
		error?:    string
		ci?:       bool

		// A regexp to search the output.
		match!: string
		...
	}
	...
}

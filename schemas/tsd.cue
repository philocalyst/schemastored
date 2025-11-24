// JSON schema for DefinitelyTyped TypeScript definitions manager
// (TSD)
package mypackage

#Tsd: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/tsd.json")

	// Path to a '.d.ts' bundle file (see below). Change this if you
	// want the bundle to be closer to the actual source files. TSD
	// will create the appropriate relative paths.
	bundle?: string

	// A list of installed typings.
	installed?: {
		...
	}

	// Path to the typings directory, the definitions will be
	// installed in the appropriate sub-folders. Change this to have
	// typings in your main code directory, but this is not
	// recommended as the mixed styles used in the definitions it
	// will confuse your inspections and lint-tools.
	path!: string

	// Branch name or other git reference of the repository. Change
	// this to use legacy branches.
	ref!: string

	// GitHub user and repo name of the typings repository. Change
	// this if you want to use TSD from a DefinitelyTyped fork.
	repo!: string

	// Set to 'false' to disable the stats tracking. Keep in mind the
	// stats are anonymous, help us improve TSD & DT and motivate us
	// to spend our time on development.
	stats?: bool

	// Tracks config version for future changes (don't change this).
	version!: string
	...
}

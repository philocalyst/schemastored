package mypackage

#Lintstagedrc_schema: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/lintstagedrc.schema.json")
	matchN(>=1, [#advancedConfig, #basicConfig])

	#$schemaProperty: string

	#advancedConfig: null | bool | number | string | [...] | close({
		$schema?: #$schemaProperty

		// Controls if linters are run simultaneously for each glob
		// pattern.
		concurrent?: bool

		// Max allowed chunk size based on number of files for glob
		// pattern. This option is only applicable on Windows based
		// systems to avoid command length limitations
		chunkSize?:   >=1
		globOptions?: #globOptions
		linters?:     #lintersMap

		// array of glob patterns to entirely ignore from any task.
		ignore?: [...string]

		// Controls concurrency for processing chunks generated for each
		// linter. This option is only applicable on Windows. Execution
		// is not concurrent by default.
		subTaskConcurrency?: int & >=1
		renderer?:           "update" | "verbose"

		// If true it will give the relative path from your package.json
		// directory to your linter arguments.
		relative?: bool
	})

	#basicConfig: null | bool | number | string | [...] | {
		[matchN(0, ["concurrent" | "chunkSize" | "globOptions" | "linters" | "ignore" | "subTaskConcurrency" | "renderer" | "relative"]) & string]: _
	} & {
		$schema?: #$schemaProperty
		{[!~"^(\\$schema)$"]: #linter}
	}

	// micromatch options to customize how glob patterns match files.
	#globOptions: close({
		matchBase?: bool
		dot?:       bool
	})

	#linter: string | [...]

	// keys (String) are glob patterns, values (Array<String> |
	// String) are commands to execute.
	#lintersMap: [string]: #linter
}

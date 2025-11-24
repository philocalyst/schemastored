package mypackage

#Omletrc: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/omletrc.json")
	close({
		// The schema that the configuration file uses.
		$schema?: "https://www.schemastore.org/omletrc.json"

		// Filenames or glob patterns that will be included in the scan.
		include?: [...string] & [_, ...]

		// Filenames or glob patterns that will be excluded from the scan.
		ignore?: [...string]
		tsconfigPath?: #tsconfigPath
		aliases?:      #aliases
		exports?:      #exports

		// Package-specific configurations if you have a monorepo.
		workspaces?: [string]: close({
			tsconfigPath?: #tsconfigPath
			aliases?:      #aliases
			exports?:      #exports
		})
		hookScript?: string
	})

	#aliases: [string]: matchN(1, [string, [...string]])

	#exports: matchN(1, [string, [...string], {
		[string]: matchN(1, [string, [...string]])
	}])

	// Path to your tsconfig file.
	#tsconfigPath: string
}

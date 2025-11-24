package mypackage

#Partial_pdm_dockerize: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/partial-pdm-dockerize.json")
	close({
		include?:      #selector
		exclude?:      #selector
		include_bins?: #selector
		exclude_bins?: #selector

		// Path to a file with environment variables
		env_file?: string

		// Environment variables applied when running the script
		env?: [string]: string
	})

	// A Unix filename pattern filter
	#: "fnmatch-filter": string

	#selector: matchN(1, [#."fnmatch-filter", [...#."fnmatch-filter"]])
}

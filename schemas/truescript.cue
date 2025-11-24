// TrueScript for *.tscript files
//
// The Ultimate Script Language for monday.com - © 2024
// MakeITSimple
package mypackage

#Truescript: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/truescript.json")
	close({
		truescript_version!: #TrueScriptVersion
		id!:                 #UUID4

		// Short description of the TrueScript
		name!: string

		// A more detailed description of the TrueScript
		description?: string
		environment!: #Environment
		item_id!:     #MondayId

		// Parameters that will be passed to the TrueScript
		params?: {
			...
		}

		// Free tags for any classification
		tags?: [...string]

		// The expected result when running this TrueScript
		result?: {
			result!: #Result

			// The error info (when 'result=error')
			error?: {
				additionalProperties?: _
				...
			}
			...
		}

		// The TrueScript itself
		script!: matchN(>=1, [string, [...string]])
	})

	// TrueScript environment
	#Environment: "production" | "staging" | "development"

	// Any monday.com ID
	#MondayId: int & >0

	// The result of the execution of the TrueScript
	#Result: "success" | "error"

	// TrueScript version info. Format: "major.minor.patch"
	#TrueScriptVersion: =~"^\\d+\\.\\d+\\.\\d+$"

	// Unique ID (UUID4)
	#UUID4: =~"^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$"
}

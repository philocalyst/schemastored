// Plagiarize configuration
//
// plagiarize.yaml configuration schema
package mypackage

#Plagiarize_0_0: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/plagiarize-0.0")

	// Configuration for strings, files, and file paths to replace in
	// target file
	repo!: {
		// Git url of project to plagiarize
		url!: string

		// Branch, tag, or commit to checkout from project to be
		// plagiarized
		checkout?: string
		...
	}

	// Strings to find in target project and be replaced with
	// plagiarized project's values
	strings!: {
		project!: string
		{[!~"^(project)$"]: bool | int | string}
	}

	// Variables available to be used for finding and replacing by
	// variable name. For example `$var_name: hello` would replace
	// string '$var_name' with 'hello' in target project
	vars?: [string]: bool | int | string
	...
}

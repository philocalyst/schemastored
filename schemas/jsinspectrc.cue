// JSON schema for JSInspect configuration files
package mypackage

#Jsinspectrc: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/jsinspectrc.json")

	// A flag indicating whether to limit the search to nodes with
	// matching identifiers
	identifiers?: bool

	// A regular expression used for matching paths to ignore
	ignore?: string

	// A flag indicating whether to process JSX files
	jsx?: bool

	// The name of the reporter to be used
	reporter?: "default" | "json" | "pmd"

	// The number of lines at which diffs should be suppressed. A
	// value of 0 is off.
	suppress?: int & >=0

	// A threshold determining the smallest subset of nodes to analyze
	threshold?: int
	...
}

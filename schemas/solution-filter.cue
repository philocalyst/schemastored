// JSON Schema for MSBuild solution filters
package mypackage

#Solution_filter: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/solution-filter.json")

	// Solution filter description
	solution?: {
		// Path to filtered solution. Should be relative to current .slnf
		path?: string

		// List of projects that will be included in filitered solution.
		// Paths should be relative to solution rather than to .slnf
		projects?: [...string]
		...
	}
	...
}

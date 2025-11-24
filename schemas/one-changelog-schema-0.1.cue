package mypackage

#One_changelog_schema_0_1: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/one-changelog-schema-0.1.json")

	// Short description of change
	name!: string

	// Jira issue key
	jira?: =~"[A-Z][A-Z0-9]+-[0-9]+"
	tag!:  "PATCH" | "MINOR" | "MAJOR"

	// Indicates changes in front (app) apis
	apiChange?: bool

	// Indicates changes in integration apis
	integrationApiChange?: bool

	// Detailed description of change
	description?: string
	...
}

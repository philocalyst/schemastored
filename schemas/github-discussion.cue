package mypackage

#Github_discussion: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/github-discussion.json")
	close({
		// A default title that will be pre-populated in the discussion
		// submission form.
		title?: string

		// Labels that will automatically be added to discussions created
		// with this template.
		labels?: matchN(1, [string, [...string]])

		// Definition of the input types in the discussion form
		body!: [...{
			type?: "markdown" | "textarea" | "input" | "dropdown" | "checkboxes"
			attributes?: {
				label?:       string
				description?: string
				placeholder?: string
				...
			}
			validations?: {
				required?: bool
				...
			}
			...
		}]
	})
}

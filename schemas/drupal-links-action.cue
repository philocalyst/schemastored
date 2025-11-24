// JSON schema for Drupal action links file
package mypackage

#Drupal_links_action: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/drupal-links-action.json")
	[string]: {
		// The static title for the local action
		title?: string

		// The translation context for the title value.
		title_context?: string

		// The route name used to generate a link
		route_name?: string

		// Route parameters for generating a link
		route_parameters?: {
			...
		}

		// The weight of the local action
		weight?: int

		// Array of link options
		options?: {
			...
		}

		// The route names where this local action appears
		appears_on?: [...string]

		// Class for local action implementations
		class?: string

		// Deriver class
		deriver?: string

		// Cache tags
		cache_tags?: [...string]
		...
	}
}

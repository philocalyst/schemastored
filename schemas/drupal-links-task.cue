// JSON schema for Drupal task links file
package mypackage

#Drupal_links_task: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/drupal-links-task.json")
	[string]: close({
		// The static title for the local task
		title?: string

		// The translation context for the title value.
		title_context?: string

		// The name of the route this task links to
		route_name?: string

		// Parameters for route variables when generating a link
		route_parameters?: {
			...
		}

		// The route name where the root tab appears
		base_route?: string

		// The plugin ID of the parent tab
		parent_id?: string

		// The weight of the tab
		weight?: int

		// Array of link options
		options?: {
			...
		}

		// Class for task implementations
		class?: string

		// Deriver class
		deriver?: string

		// Cache tags
		cache_tags?: [...string]
	})
}

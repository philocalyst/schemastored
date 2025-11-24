// JSON schema for Drupal menu links file
package mypackage

#Drupal_links_menu: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/drupal-links-menu.json")
	[string]: close({
		// The static title for the menu link
		title?: string

		// The translation context for the title value.
		title_context?: string

		// The description
		description?: string

		// The translation context for the description value.
		description_context?: string

		// The name of the route this links to, unless it's external
		route_name?: string

		// Parameters for route variables when generating a link
		route_parameters?: {
			...
		}

		// The plugin ID of the parent tab
		parent?: string

		// The name of the menu for this link
		menu_name?: string

		// The external URL if this link has one
		url?: string

		// The weight of the link
		weight?: int

		// Array of link options
		options?: {
			...
		}

		// Class for task implementations
		class?: string

		// Class for task implementations
		form_class?: string

		// The name of the module providing this link
		provider?: string
		metadata?: {
			...
		}

		// Show the link as expanded
		expanded?: matchN(1, [bool, int])

		// The status of the link
		enabled?: matchN(1, [bool, int])

		// Deriver class
		deriver?:  string
		position?: string

		// Cache tags
		cache_tags?: [...string]
	})
}

// JSON schema for Drupal layouts file
package mypackage

#Drupal_layouts: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/drupal-layouts.json")
	[string]: close({
		// The human-readable name
		label?: string

		// A description for advanced layouts
		description?: string

		// The human-readable category name
		category?: string

		// The template file to render this layout
		template?: string

		// The theme hook used to render this layout
		theme_hook?: string

		// Path to resources like icon or template
		path?: string

		// The asset library
		library?: string

		// The path to the preview image
		icon?: string

		// The icon map
		icon_map?: [...[...string]]

		// List of regions in this layout
		regions?: [string]: {
			// The human-readable name
			label?: string
			...
		}

		// The default region
		default_region?: string

		// Plugin class
		class?: string
	})
}

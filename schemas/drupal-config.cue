// JSON schema for Drupal configuration schema file
package mypackage

#Drupal_config: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/drupal-config.json")
	[string]: #configItem

	#configItem: close({
		// The type of the value
		type?: string

		// User interface label for the value
		label?: string

		// Whether the defined type is translatable
		translatable?: bool

		// The translation context the source string belongs to
		"translation context"?: string

		// Whether the value can be empty
		nullable?: bool

		// The class implementing parsing
		class?: string

		// The definition class
		definition_class?: string

		// Determines how the sequence should be sorted
		orderby?: string

		// Validation constrains
		constraints?: {
			...
		}
		sequence?: #configItem
		mapping?: [string]: #configItem
	})
}

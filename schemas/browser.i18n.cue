// browser.i18n messages.json translation file
package mypackage

#Browser_i18n: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/browser.i18n.json")
	close({})

	// Placeholder key
	#placeholder: close({
		// Value to insert. It can contain a variable $1
		content!: string

		// (optional) example of this placeholder
		example?: string
	})

	// (optional): List of placeholders that can be used in the
	// message.
	#placeholders: close({})

	// Translation key
	#translationEntry: close({
		// Translation string
		message!: string

		// (optional): Description of this string for the translator team
		description?:  string
		placeholders?: #placeholders
	})
}

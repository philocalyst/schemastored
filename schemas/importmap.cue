// JSON schema for Import Maps files
package mypackage

#Importmap: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/importmap.json")
	close({
		// The Imports field
		imports?: [string]: string

		// The Scopes field
		scopes?: [string]: [string]: string
	})
}

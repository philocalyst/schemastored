// Mime types
package mypackage

#Mimetypes: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/mimetypes.json")
	close({
		{[=~"^\\..+$"]: =~"^[a-zA-Z0-9-_.]+/[a-zA-Z0-9-_.]+$"}
	})
}

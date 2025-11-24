// Tox configuration in pyproject.toml
//
// Schema for the [tool.tox] section in pyproject.toml
package mypackage

#Partial_tox: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/partial-tox.json")

	// Tox configuration in ini format
	//
	// This is equivalent to tox.ini format, with the difference that
	// the text is stored instead inside the pyproject.toml file
	// under the tool.tox table and legacy_tox_ini key.
	legacy_tox_ini?: string
	...
}

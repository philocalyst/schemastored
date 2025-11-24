// JSON schema for Esquio configuration files
package mypackage

#Esquio: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/esquio.json")
	Esquio!: #Esquio

	#Esquio: null | {
		Products!: null | [...#Product]
		...
	}

	#Feature: null | {
		Name!:    null | string
		Enabled!: bool
		Toggles!: null | [...#Toggle]
		...
	}

	#Product: null | {
		Name!: null | string
		Features!: null | [...#Feature]
		...
	}

	#Toggle: null | {
		Type!:       null | string
		Parameters!: _
		...
	}
	...
}

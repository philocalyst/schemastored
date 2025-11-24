// JSON schema for JSON Document Transforms
package mypackage

#Jdt: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	_schema
	_schema: {
		@jsonschema(id="https://json.schemastore.org/jdt.json")
		"@jdt.rename"?: matchN(>=1, [{
			"@jdt.path"?:  #."@jdt.path"
			"@jdt.value"?: #."@jdt.value"
			...
		}, [...null | bool | number | string | [...] | {
			"@jdt.path"?:  #."@jdt.path"
			"@jdt.value"?: #."@jdt.value"
			...
		}]])

		// Replaces the current node with the given value.
		"@jdt.replace"?: [...null | bool | number | string | [...] | {
			"@jdt.path"?:  #."@jdt.path"
			"@jdt.value"?: #."@jdt.value"
			...
		}] | {
			"@jdt.path"?:  #."@jdt.path"
			"@jdt.value"?: #."@jdt.value"
			...
		}

		// Removes the node with the given name from the current level.
		"@jdt.remove"?: bool | string | [...null | bool | int | string | {
			...
		}] | {
			"@jdt.path"?: #."@jdt.path"
			...
		}

		// Merges the current node value with the given object.
		"@jdt.merge"?: [...null | bool | number | string | [...] | {
			"@jdt.path"?:  #."@jdt.path"
			"@jdt.value"?: #."@jdt.value"
			...
		}] | {
			"@jdt.path"?:  #."@jdt.path"
			"@jdt.value"?: #."@jdt.value"
			...
		}
		{[!~"^(@jdt\\.rename|@jdt\\.replace|@jdt\\.remove|@jdt\\.merge)$"]: _schema}

		// Use JSONPath syntax to navigate to the node where the transform
		// should be applied.
		#: "@jdt.path": string

		// The transformation value that should be applied.
		#: "@jdt.value": string
	}
}

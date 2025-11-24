// JSON schema for JSONPatch files
package mypackage

#Json_patch: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/json-patch.json")
	[...matchN(1, [null | bool | number | string | [...] | close({
		path!: #path

		// The operation to perform.
		op!: "add" | "replace" | "test"

		// The value to add, replace or test.
		value!: _
	}), null | bool | number | string | [...] | close({
		path!: #path

		// The operation to perform.
		op!: "remove"
	}), null | bool | number | string | [...] | close({
		path!: #path

		// The operation to perform.
		op!:   "move" | "copy"
		from!: #path
	})])]

	// A JSON Pointer path.
	#path: =~"^#?(|(/([^/~]|~[01])*)*)$"
}

// ArchitectFX Documents Schema
package mypackage

import "list"

#Architectfx: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/architectfx.json")

	// A class which may hold injected fields to handle them
	".controller"?: string
	".deps"?: list.UniqueItems() & [...string]
	".imports"?: list.UniqueItems() & [...string]

	// A series of generic steps to configure global state or specific
	// objects
	".config"?: [...#config]

	{[=~"^[A-Za-z_][A-Za-z0-9_]*$" & !~"^(\\.controller|\\.deps|\\.imports|\\.config)$"]: #entity}

	#config: matchN(1, [close({
		// Field configurations
		".field"!: string

		// Value to be assigned to the field
		".value"!: _
	}), close({
		// Name of the method to be invoked
		".method"!: string

		// Arguments for the method
		".args"?: [...]

		// Specifically to be used for method which use varargs
		".varargs"?: [...]

		// Indicates whether the output of the method should be used as
		// input for the next config or as the return type
		".transform"?: bool
	})])

	// Entity or tree node
	#entity: {
		// Arguments for the constructor
		".args"?: [...]

		// Specifically to be used for constructors which use varargs
		".varargs"?: [...]

		// Allows building this entity through the factory/builder pattern
		// using configs
		".factory"?: [...#config]

		// A series of generic steps to configure global state or specific
		// objects
		".config"?: [...#config]

		// Entities may or may not contain other entities inside them
		children?: [...#entity]
		...
	}
	...
}

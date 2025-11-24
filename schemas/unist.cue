// JSON schema for unist syntax trees
//
// Syntactic units in unist syntax trees are called nodes, and
// implement the Node interface.
package mypackage

#Unist: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	_schema
	_schema: {
		@jsonschema(id="https://json.schemastore.org/unist.json")

		// The type field is a non-empty string representing the variant
		// of a node. This field can be used to determine the type a node
		// implements.
		type!:     string
		position?: #Position

		// The children field is a list representing the children of a
		// node.
		children?: [..._schema]

		// The data field represents information from the ecosystem. The
		// value of the data field implements the Data interface.
		data?: {
			...
		}

		// The value field can contain any value.
		value?: _

		// A point represents one place in a source file. The value of the
		// point field implements the Point interface.
		#Point: close({
			// The column field (1-indexed integer) represents a column in a
			// source file.
			column!: int & >=1

			// The line field (1-indexed integer) represents a line in a
			// source file.
			line!: int & >=1

			// The offset field (0-indexed integer) represents a character in
			// a source file.
			offset?: int & >=0
		})

		// A position represents the location of a node in a source file.
		// The value of the position field implements the Position
		// interface. The position field must not be present if a node is
		// generated.
		#Position: close({
			end!:   #Point
			start!: #Point
		})
		...
	}
}

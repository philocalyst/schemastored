// Avro Schema Definition
//
// Json-Schema definition for Avro AVSC files.
package mypackage

#Avro_avsc: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/avro-avsc.json")
	#avroSchema

	// Array
	//
	// An array
	#avroArray: {
		type!:      "array"
		name?:      #name
		namespace?: #namespace
		doc?:       string
		aliases?: [...#name]
		items!: #types
		...
	}

	// Enum
	//
	// An enumeration
	#avroEnum: {
		type!:      "enum"
		name!:      #name
		namespace?: #namespace
		doc?:       string
		aliases?: [...#name]
		symbols!: [...#name]
		...
	}

	// Field
	//
	// A field within a Record
	#avroField: {
		name!:    #name
		type!:    #types
		doc?:     string
		default?: _
		order?:   "ascending" | "descending" | "ignore"
		aliases?: [...#name]
		...
	}

	// Fixed
	//
	// A fixed sized array of bytes
	#avroFixed: {
		type!:      "fixed"
		name!:      #name
		namespace?: #namespace
		doc?:       string
		aliases?: [...#name]
		size!: number
		...
	}

	// Map
	//
	// A map of values
	#avroMap: {
		type!:      "map"
		name?:      #name
		namespace?: #namespace
		doc?:       string
		aliases?: [...#name]
		values!: #types
		...
	}

	// Record
	//
	// A Record
	#avroRecord: {
		type!:      "record"
		name!:      #name
		namespace?: #namespace
		doc?:       string
		aliases?: [...#name]
		fields!: [...#avroField]
		...
	}

	// Avro Schema
	//
	// Root Schema
	#avroSchema: #types

	// Union
	//
	// A Union of types
	#avroUnion: [...#avroSchema] & [_, ...]

	// Custom Type
	//
	// Reference to a ComplexType
	#customTypeReference: matchN(0, [#primitiveType]) & =~"^[A-Za-z_][A-Za-z0-9_]*(\\.[A-Za-z_][A-Za-z0-9_]*)*$"

	#name: =~"^[A-Za-z_][A-Za-z0-9_]*$"

	#namespace: =~"^([A-Za-z_][A-Za-z0-9_]*(\\.[A-Za-z_][A-Za-z0-9_]*)*)*$"

	// Primitive Type
	//
	// Basic type primitives.
	#primitiveType: "null" | "boolean" | "int" | "long" | "float" | "double" | "bytes" | "string"

	// Primitive Type With Metadata
	//
	// A primitive type with metadata attached.
	#primitiveTypeWithMetadata: {
		type!: #primitiveType
		...
	}

	// Avro Types
	//
	// Allowed Avro types
	#types: matchN(1, [#primitiveType, #primitiveTypeWithMetadata, #customTypeReference, #avroRecord, #avroEnum, #avroArray, #avroMap, #avroFixed, #avroUnion])
}

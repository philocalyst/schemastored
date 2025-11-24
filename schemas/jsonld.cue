// Schema for JSON-LD
package mypackage

import "net"

#Jsonld: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/jsonld.json")
	matchN(3, [#context & ([...] | {
		...
	}), #graph & ([...] | {
		...
	}), #common & ([...] | {
		...
	})]) & ([...] | {
		...
	})

	#common: null | bool | number | string | [...] | {
		// Used to uniquely identify things that are being described in
		// the document with IRIs or blank node identifiers.
		"@id"?: net.AbsURL

		// Used to specify the data that is associated with a particular
		// property in the graph.
		"@value"?: null | bool | number | string

		// Used to specify the language for a particular string value or
		// the default language of a JSON-LD document.
		"@language"?: null | string

		// Used to set the data type of a node or typed value.
		"@type"?: null | string | [...]

		// Used to set the default container type for a term.
		"@container"?: "@language" | "@list" | "@index" | "@set"

		// Used to express an ordered set of data.
		"@list"?: _

		// Used to express an unordered set of data and to ensure that
		// values are always represented as arrays.
		"@set"?: _

		// Used to express reverse properties.
		"@reverse"?: null | string | {
			[string]: #common
		}

		// Used to set the base IRI against which relative IRIs are
		// resolved
		"@base"?: null | net.AbsURL

		// Used to expand properties and values in @type with a common
		// prefix IRI
		"@vocab"?: null | net.AbsURL
		{[!~"^(@id|@value|@language|@type|@container|@list|@set|@reverse|@base|@vocab)$"]: #common}
	}

	#context: null | bool | number | string | [...] | {
		// Used to define the short-hand names that are used throughout a
		// JSON-LD document.
		"@context"?: null | string | [...] | {
			...
		}
		...
	}

	#graph: null | bool | number | string | [...] | {
		// Used to express a graph.
		"@graph"?: matchN(>=1, [[...#common], #common])
		...
	}
}

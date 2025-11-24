// JSON API Schema
//
// This is a schema for responses in the JSON API format. For
// more, see http://jsonapi.org
package mypackage

import (
	"list"
	"net"
)

#Json_api_1_0: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/json-api-1.0.json")
	matchN(1, [#success, #failure, #info])

	// Members of the attributes object ("attributes") represent
	// information about the resource object in which it's defined.
	#attributes: close({})

	// The document's "primary data" is a representation of the
	// resource or collection of resources targeted by a request.
	#data: matchN(1, [#resource, list.UniqueItems() & [...#resource], null])

	// Describes an empty to-one relationship.
	#empty: null

	#error: close({
		// A unique identifier for this particular occurrence of the
		// problem.
		id?:    string
		links?: #links

		// The HTTP status code applicable to this problem, expressed as a
		// string value.
		status?: string

		// An application-specific error code, expressed as a string
		// value.
		code?: string

		// A short, human-readable summary of the problem. It **SHOULD
		// NOT** change from occurrence to occurrence of the problem,
		// except for purposes of localization.
		title?: string

		// A human-readable explanation specific to this occurrence of the
		// problem.
		detail?: string
		source?: {
			// A JSON Pointer [RFC6901] to the associated entity in the
			// request document [e.g. "/data" for a primary data object, or
			// "/data/attributes/title" for a specific attribute].
			pointer?: string

			// A string indicating which query parameter caused the error.
			parameter?: string
			...
		}
		meta?: #meta
	})

	#failure: close({
		errors!: list.UniqueItems() & [...#error]
		meta?:    #meta
		jsonapi?: #jsonapi
	})

	#info: close({
		meta!:    #meta
		links?:   #links
		jsonapi?: #jsonapi
	})

	// An object describing the server's implementation
	#jsonapi: close({
		version?: string
		meta?:    #meta
	})

	// A link **MUST** be represented as either: a string containing
	// the link's URL or a link object.
	#link: matchN(1, [net.AbsURL, {
		// A string containing the link's URL.
		href!: net.AbsURL
		meta?: #meta
		...
	}])

	// The "type" and "id" to non-empty members.
	#linkage: close({
		type!: string
		id!:   string
		meta?: #meta
	})

	// A resource object **MAY** contain references to other resource
	// objects ("relationships"). Relationships may be to-one or
	// to-many. Relationships can be specified by including a member
	// in a resource's links object.
	#links: {
		// A `self` member, whose value is a URL for the relationship
		// itself (a "relationship URL"). This URL allows the client to
		// directly manipulate the relationship. For example, it would
		// allow a client to remove an `author` from an `article` without
		// deleting the people resource itself.
		self?:    net.AbsURL
		related?: #link
		...
	}

	// Non-standard meta-information that can not be represented as an
	// attribute or relationship.
	#meta: {
		...
	}

	#pagination: {
		// The first page of data
		first?: matchN(1, [net.AbsURL, null])

		// The last page of data
		last?: matchN(1, [net.AbsURL, null])

		// The previous page of data
		prev?: matchN(1, [net.AbsURL, null])

		// The next page of data
		next?: matchN(1, [net.AbsURL, null])
		...
	}

	// An array of objects each containing "type" and "id" members for
	// to-many relationships.
	#relationshipToMany: list.UniqueItems() & [...#linkage]

	// References to other resource objects in a to-one
	// ("relationship"). Relationships can be specified by including
	// a member in a resource's links object.
	#relationshipToOne: matchN(>=1, [#empty, #linkage])

	// Members of the relationships object ("relationships") represent
	// references from the resource object in which it's defined to
	// other resource objects.
	#relationships: close({
		{[=~"^\\w[-\\w_]*$"]: matchN(>=1, [null | bool | number | string | [...] | {
			data!: _, ...
		}, null | bool | number | string | [...] | {
			meta!: _, ...
		}, null | bool | number | string | [...] | {
			links!: _, ...
		}]) & (null | bool | number | string | [...] | close({
			links?: #links

			// Member, whose value represents "resource linkage".
			data?: matchN(1, [#relationshipToOne, #relationshipToMany])
			meta?: #meta
		}))
		}
	})

	// "Resource objects" appear in a JSON API document to represent
	// resources.
	#resource: close({
		type!:          string
		id!:            string
		attributes?:    #attributes
		relationships?: #relationships
		links?:         #links
		meta?:          #meta
	})

	#success: close({
		data!: #data

		// To reduce the number of HTTP requests, servers **MAY** allow
		// responses that include related resources along with the
		// requested primary resources. Such responses are called
		// "compound documents".
		included?: list.UniqueItems() & [...#resource]
		meta?: #meta

		// Link members related to the primary data.
		links?: matchN(2, [#links, #pagination])
		jsonapi?: #jsonapi
	})
}

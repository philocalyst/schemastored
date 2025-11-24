// JSON-Schema for SpecIF v1.0
//
// The Specification Integration Facility (SpecIF) integrates
// partial system models from different methods and tools in a
// semantic net. Collaborators shall browse, search and audit
// engineering results in a common context. Also, the exchange of
// model information between organizations and tools is
// facilitated. SpecIF represents the visible, i.e. the diagrams
// and the text, as well as the semantics of system
// specifications.
package mypackage

import (
	"net"
	"list"
	"time"
)

#Specif_1_0: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="http://specif.de/v1.0/schema")

	// An absolute URL pointing to this SpecIF schema.
	$schema!:     net.AbsURL & =~"^https?:\\/\\/(specif\\.de\\/v1\\.0\\/schema|.+\\/specif-1\\.0)\\.json$"
	id!:          #id
	title!:       #value
	description?: #value

	// Indicates that the project is not schema-compliant on its own;
	// by default the value is 'false'. Of course, it is expected
	// that once extended the project is schema-compliant.
	isExtension?:      bool
	generator?:        string
	generatorVersion?: string
	rights?: {
		title!: string
		type!:  string
		url!:   net.AbsURL
		...
	}
	createdAt?: #dateTime

	// The creator of the SpecIF data-set (file). If specified, at
	// least an e-mail address must be given.
	createdBy?: {
		familyName?: string
		givenName?:  string
		org?: {
			organizationName!: string
			...
		}
		email!: {
			type?:  string
			value!: string
			...
		}
		...
	}

	// An IETF language tag such as 'en', 'en-US, 'fr' or 'de' showing
	// the used language of simple property values. Is superseded by
	// a resource's, statement's or property's language value.
	language?: string

	// The base data types for use by property class definitions.
	dataTypes?: list.UniqueItems() & [...matchN(1, [close({
		// Data-type 'Boolean' or 'dateTime'
		//
		// The corresponding definition in
		// https://www.w3.org/TR/xmlschema-2/ applies.
		type!:        "xs:boolean" | "xs:dateTime"
		id!:          #id
		title!:       #value
		description?: #value
		revision?:    #revision
		replaces?:    #replaces
		changedAt!:   #dateTime
		changedBy?:   string
	}), close({
		// Data-type 'Integer'
		//
		// The corresponding definition in
		// https://www.w3.org/TR/xmlschema-2/ applies.
		type!:        "xs:integer"
		id!:          #id
		title!:       #value
		description?: #value

		// Minimum Value of a Number
		//
		// Optional use by dataTypes 'xs:integer' and 'xs:double'.
		minInclusive?: number

		// Maximum Value of a Number
		//
		// Optional use by dataTypes 'xs:integer' and 'xs:double'.
		maxInclusive?: number
		revision?:     #revision
		replaces?:     #replaces
		changedAt!:    #dateTime
		changedBy?:    string
	}), close({
		// Data-type 'Double'
		//
		// The corresponding definition in
		// https://www.w3.org/TR/xmlschema-2/ applies.
		type!:        "xs:double"
		id!:          #id
		title!:       #value
		description?: #value

		// Number of fraction digits of a Decimal Number
		//
		// Optional use by dataType 'xs:double', indicates the number of
		// decimals.
		fractionDigits?: int & >=1

		// Minimum Value of a Number
		//
		// Optional use by dataTypes 'xs:integer' and 'xs:double'.
		minInclusive?: number

		// Maximum Value of a Number
		//
		// Optional use by dataTypes 'xs:integer' and 'xs:double'.
		maxInclusive?: number
		revision?:     #revision
		replaces?:     #replaces
		changedAt!:    #dateTime
		changedBy?:    string
	}), close({
		// Data-type 'String' or 'Formatted Text'
		//
		// The corresponding definition in
		// https://www.w3.org/TR/xmlschema-2/ resp.
		// https://www.w3.org/TR/xhtml1/ applies.
		type!:        "xs:string" | "xhtml"
		id!:          #id
		title!:       #value
		description?: #value

		// Maximum String Length
		//
		// Optional use by dataTypes 'xs:string' and 'xhtml'.
		maxLength?: int & >=0
		revision?:  #revision
		replaces?:  #replaces
		changedAt!: #dateTime
		changedBy?: string
	}), close({
		// Data-type 'Enumeration'
		//
		// The corresponding definition in
		// https://www.w3.org/TR/xmlschema-2/ applies.
		type!:        "xs:enumeration"
		id!:          #id
		title!:       #value
		description?: #value

		// Enumerated Values
		//
		// Mandatory use by dataType 'xs:enumeration'. If 'multiple' is
		// true 0..n options may be selected, otherwise exactly one must
		// be selected.
		values?: list.UniqueItems() & [...{
			id!:    #id
			value!: #value
			...
		}]

		// Optional use by dataType 'xs:enumeration'. Indicates whether
		// multiple values can be chosen; by default the value is
		// 'false'.
		multiple?:  bool
		revision?:  #revision
		replaces?:  #replaces
		changedAt!: #dateTime
		changedBy?: string
	})])]

	// Class definition of a property for resources or statements. Is
	// a sub-element of the respective resourceClass or
	// statementClass. If no revision or change information is
	// specified, the respective values of the parent element apply.
	propertyClasses?: list.UniqueItems() & [...{
		id!:          #id
		title!:       #value
		description?: #value
		dataType!:    #key

		// Optional use by a propertyClass with dataType 'xs:enumeration'.
		// Indicates whether multiple values can be chosen. If omitted,
		// the 'multiple' property of the dataType applies; by default
		// the value is 'false'.
		multiple?:  bool
		value?:     #value
		revision?:  #revision
		replaces?:  #replaces
		changedAt!: #dateTime
		changedBy?: string
		...
	}]

	// The class definitions for resources.
	resourceClasses!: list.UniqueItems() & [...{
		id!:            #id
		title!:         #value
		description?:   #value
		extends?:       #key
		icon?:          #icon
		isHeading?:     bool
		instantiation?: #instantiation

		// A collection of keys of eligible property classes
		propertyClasses?: list.UniqueItems() & [...] & [...#key]
		revision?:  #revision
		replaces?:  #replaces
		changedAt!: #dateTime
		changedBy?: string
		...
	}]

	// The class definitions for statements in
	// subject-predicate-object statements, where subject and object
	// are resources.
	statementClasses!: list.UniqueItems() & [...{
		id!:            #id
		title!:         #value
		description?:   #value
		extends?:       #key
		icon?:          #icon
		instantiation?: #instantiation

		// Indicates that an instance's subject and object are equivalent
		// and can be exchanged without changing its meaning. Is
		// superseded by a statement's definition.
		isUndirected?: bool

		// A collection of keys of eligible property classes
		propertyClasses?: list.UniqueItems() & [...] & [...#key]

		// Resource and statement classes eligible as subject
		//
		// A collection of id's of eligible resource and statement
		// classes; if 'subjectClasses' is missing, all resource or
		// statement classes are eligible.
		subjectClasses?: list.UniqueItems() & [_, ...] & [...#key]

		// Resource and statement classes eligible as object
		//
		// A collection of id's of eligible resource and statement
		// classes; if 'objectClasses' is missing, all resource or
		// statement classes are eligible.
		objectClasses?: list.UniqueItems() & [_, ...] & [...#key]
		revision?:  #revision
		replaces?:  #replaces
		changedAt!: #dateTime
		changedBy?: string
		...
	}]

	// The resources such as diagrams, model elements or requirements.
	resources!: list.UniqueItems() & [...{
		id!:          #id
		title!:       #value
		description?: #value
		class!:       #key

		// An IETF language tag such as 'en', 'en-US, 'fr' or 'de' showing
		// the used language of simple property values. Is superseded by
		// a property's language value.
		language?:       string
		properties?:     #properties
		revision?:       #revision
		replaces?:       #replaces
		alternativeIds?: #alternativeIds
		changedAt!:      #dateTime
		changedBy?:      string
		...
	}]

	// Subject-predicate-Object statements, where subject and object
	// are resources. In other terms, statements are directed
	// relations between two resources building a semantic net.
	statements!: list.UniqueItems() & [...{
		id!:          #id
		title?:       #value
		description?: #value
		class!:       #key
		subject!:     #key
		object!:      #key

		// An IETF language tag such as 'en', 'en-US, 'fr' or 'de' showing
		// the used language of simple property values. Is superseded by
		// a property's language value.
		language?:       string
		properties?:     #properties
		revision?:       #revision
		replaces?:       #replaces
		alternativeIds?: #alternativeIds
		changedAt!:      #dateTime
		changedBy?:      string
		...
	}]
	hierarchies!: #nodes

	// A list of files being referenced by a resource's or statement's
	// property of dataType XHTML using an <object> tag. A file
	// should have a media type as defined by IANA (see below).
	files?: list.UniqueItems() & [...{
		id!:          #id
		title!:       #value
		description?: #value

		// The file's media type (formerly MIME-type) according to
		// https://www.iana.org/assignments/media-types/media-types.xhtml.
		type!:      string
		revision?:  #revision
		replaces?:  #replaces
		changedAt!: #dateTime
		changedBy?: string
		...
	}]

	// The list of consolidated items which can be used in case a
	// consolidated item shall be updated.
	#alternativeIds: list.UniqueItems() & [...matchN(1, [#id, {
		id!:       #id
		revision?: #revision
		project?:  #id
		...
	}])]

	// An ISO-8601 dateTime string. For reduced accuracy, any number
	// of values may be dropped, but only from right to left.
	#dateTime: time.Time

	// A symbol for display as a prefix to titles; applicable to all
	// instances of the class. Is usually a XML-encoded UTF-8 symbol,
	// can be an URL or dataURL.
	#icon: string

	// A globally unique identifier.
	#id: =~"^[_a-zA-Z]{1}[_a-zA-Z0-9.-]*$"

	// Indicates whether an instance of the class is created
	// automatically, manually or both. All is allowed, if the
	// property is omitted. The class is abstract and cannot be
	// instantiated, if the property list is present, but empty.
	#instantiation: list.UniqueItems() & [..."auto" | "user"]

	// A unique key for a particular revision of an identifiable item,
	// e.g. of a resource.
	#key: matchN(1, [#id, {
		id!:       #id
		revision?: #revision
		...
	}])

	// A list of pointers to resources; may be nested to build a tree,
	// i.e. a hierarchy of pointers.
	#nodes: list.UniqueItems() & [...{
		id!:          #id
		title?:       #value
		description?: #value
		resource!:    #key
		nodes?:       #nodes
		revision?:    #revision
		replaces?:    #replaces
		changedAt!:   #dateTime
		changedBy?:   string
		...
	}]

	// A list of properties of a resource or statement.
	#properties: list.UniqueItems() & [...{
		id?:          #id
		title?:       #value
		description?: #value
		class!:       #key
		value!:       #value
		revision?:    #revision
		replaces?:    #replaces
		changedAt?:   #dateTime
		changedBy?:   string
		...
	}]

	// For change and configuration management; the first revision has
	// 0 entries, a simple modification has 1 entry and the result of
	// a merge has 2 entries.
	#replaces: list.MaxItems(2) & list.UniqueItems() & [...#revision]

	// A globally unique revision tag with one or multiple blocks with
	// alphanumeric characters separated by a special character
	// [.:,;/-]. Sequential as well as branching/merging notations
	// are possible.
	#revision: =~"^(?:[0-9a-zA-Z]+[.:,;/-])*[0-9a-zA-Z]+$"

	// A property value according to the property class.
	#value: matchN(1, [string, list.UniqueItems() & [...close({
		// A string containing some text.
		text!: string

		// An IETF language tag such as 'en', 'en-US, 'fr' or 'de'.
		language!: string
	})]])
	...
}

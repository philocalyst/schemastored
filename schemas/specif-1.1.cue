// JSON-Schema for SpecIF v1.1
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

#Specif_1_1: {
	@jsonschema(schema="https://json-schema.org/draft/2019-09/schema")
	@jsonschema(id="https://specif.de/v1.1/schema")

	// An absolute URL pointing to this SpecIF schema. Supports both
	// specif.de and schemastore.org.
	$schema!:  net.AbsURL & =~"^https?:\\/\\/(specif\\.de\\/v1\\.1\\/schema|json\\.schemastore\\.org\\/specif-1\\.1)\\.json$"
	id!:       #SpecifId
	revision?: #SpecifRevision

	// The project's name; if missing, the first hierarchy node's
	// title applies.
	title?: #SpecifMultiLanguageText

	// The project's description; if missing, the first hierarchy
	// node's description applies.
	description?: #SpecifMultiLanguageText

	// Indicates that the project is not schema-compliant on its own;
	// by default the value is 'false'. Of course, it is expected
	// that once extended the project is schema-compliant.
	isExtension?:      bool
	generator?:        string
	generatorVersion?: string
	rights?:           #SpecifRights
	createdAt?:        #SpecifDateTime
	createdBy?:        #SpecifCreatedBy

	// An IETF language tag such as 'en', 'en-US, 'fr' or 'de' showing
	// the used language of the project. Is superseded by a
	// resource's, statement's or property's language value. By
	// default, 'en' is assumed.
	language?: string

	// The base data types for use by property class definitions.
	dataTypes!: list.UniqueItems() & [...#SpecifDataType]

	// Class definition of a property for resources or statements. Is
	// a sub-element of the respective resourceClass or
	// statementClass. If no revision or change information is
	// specified, the respective values of the parent element apply.
	propertyClasses!: list.UniqueItems() & [...#SpecifPropertyClass]

	// The class definitions for resources.
	resourceClasses!: list.UniqueItems() & [...#SpecifResourceClass]

	// The class definitions for statements in
	// subject-predicate-object statements, where subject and object
	// are resources.
	statementClasses!: list.UniqueItems() & [...#SpecifStatementClass]

	// The resources such as diagrams, model elements or requirements.
	resources!: list.UniqueItems() & [...#SpecifResource]

	// Subject-predicate-Object statements, where subject and object
	// are resources. In other terms, statements are directed
	// relations between two resources building a semantic net.
	statements!: list.UniqueItems() & [...#SpecifStatement]

	// A list of hierarchies with pointers to resources; may be nested
	// to build a tree, i.e. a hierarchy of pointers.
	hierarchies!: #SpecifNodes

	// A list of files being referenced by a resource's or statement's
	// property of dataType XHTML using an <object> tag. A file
	// should have a media type as defined by IANA (see below).
	files?: list.UniqueItems() & [...#SpecifFile]

	// A list of pointers to resources resp. statements which have
	// been merged to this one.
	#SpecifAlternativeId: close({
		// A string with a valid identifier of a model-element
		id!: #SpecifId

		// If missing, the latest revision is implied.
		revision?: #SpecifRevision

		// A string with a valid project identifier in case the identifier
		// is not globally unique.
		project?: #SpecifId
	})

	// The list of consolidated items to be used in case a
	// consolidated item shall be updated.
	#SpecifAlternativeIds: list.UniqueItems() & [...#SpecifAlternativeId]

	// The creator of the SpecIF data-set (file). If specified, at
	// least an e-mail address must be given.
	#SpecifCreatedBy: {
		familyName?: string
		givenName?:  string
		org?:        #SpecifOrg
		email!:      string
		...
	}

	#SpecifDataType: matchN(1, [close({
		// Data-type 'Boolean'
		//
		// The corresponding definition in
		// https://www.w3.org/TR/xmlschema-2/ applies.
		type!:        "xs:boolean"
		id!:          #SpecifId
		title!:       #SpecifText
		description?: #SpecifMultiLanguageText
		revision?:    #SpecifRevision
		replaces?:    #SpecifReplaces
		changedAt!:   #SpecifDateTime
		changedBy?:   string
	}), close({
		// Data-type 'dateTime', 'duration' or 'URI'
		//
		// The corresponding definition in
		// https://www.w3.org/TR/xmlschema-2/ applies.
		type!:        "xs:dateTime" | "xs:duration" | "xs:anyURI"
		id!:          #SpecifId
		title!:       #SpecifText
		description?: #SpecifMultiLanguageText

		// An optional list of values to choose from for a specific
		// instance; multiple values are allowed, if 'multiple' is set to
		// 'true'.
		enumeration?: #SpecifEnumeratedValues

		// Indicates whether multiple values are allowed; by default the
		// value is 'false'.
		multiple?:  bool
		revision?:  #SpecifRevision
		replaces?:  #SpecifReplaces
		changedAt!: #SpecifDateTime
		changedBy?: string
	}), close({
		// Data-type 'Integer'
		//
		// The corresponding definition in
		// https://www.w3.org/TR/xmlschema-2/ applies.
		type!:        "xs:integer"
		id!:          #SpecifId
		title!:       #SpecifText
		description?: #SpecifMultiLanguageText

		// Minimum Value of a Number
		//
		// Optional use by dataTypes 'xs:integer' and 'xs:double'.
		minInclusive?: number

		// Maximum Value of a Number
		//
		// Optional use by dataTypes 'xs:integer' and 'xs:double'.
		maxInclusive?: number

		// An optional list of values to choose from for a specific
		// instance; multiple values are allowed, if 'multiple' is set to
		// 'true'.
		enumeration?: #SpecifEnumeratedValues

		// Indicates whether multiple values are allowed; by default the
		// value is 'false'.
		multiple?:  bool
		revision?:  #SpecifRevision
		replaces?:  #SpecifReplaces
		changedAt!: #SpecifDateTime
		changedBy?: string
	}), close({
		// Data-type 'Double'
		//
		// The corresponding definition in
		// https://www.w3.org/TR/xmlschema-2/ applies.
		type!:        "xs:double"
		id!:          #SpecifId
		title!:       #SpecifText
		description?: #SpecifMultiLanguageText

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

		// An optional list of values to choose from for a specific
		// instance; multiple values are allowed, if 'multiple' is set to
		// 'true'.
		enumeration?: #SpecifEnumeratedValues

		// Indicates whether multiple values are allowed; by default the
		// value is 'false'.
		multiple?:  bool
		revision?:  #SpecifRevision
		replaces?:  #SpecifReplaces
		changedAt!: #SpecifDateTime
		changedBy?: string
	}), close({
		// Data-type 'String' with plain or formatted text. The property's
		// text object MAY specify the format and language.
		//
		// The corresponding definition in
		// https://www.w3.org/TR/xmlschema-2/ applies.
		type!:        "xs:string"
		id!:          #SpecifId
		title!:       #SpecifText
		description?: #SpecifMultiLanguageText

		// Maximum String Length
		//
		// Optional use by dataType 'xs:string'.
		maxLength?: int & >=0

		// An optional list of values to choose from for a specific
		// instance; multiple values are allowed, if 'multiple' is set to
		// 'true'.
		enumeration?: #SpecifEnumeratedValues

		// Indicates whether multiple values are allowed; by default the
		// value is 'false'.
		multiple?:  bool
		revision?:  #SpecifRevision
		replaces?:  #SpecifReplaces
		changedAt!: #SpecifDateTime
		changedBy?: string
	})])

	// An ISO-8601 dateTime string. For reduced accuracy, any number
	// of values may be dropped, but only from right to left.
	#SpecifDateTime: time.Time

	#SpecifEnumeratedValue: {
		id!:    #SpecifId
		value!: #SpecifValue
		...
	}

	// Enumerated Values
	//
	// Enumerated values for the given dataType. If 'multiple' is true
	// 0..n options may be selected, otherwise exactly one must be
	// selected.
	#SpecifEnumeratedValues: list.UniqueItems() & [...#SpecifEnumeratedValue]

	#SpecifFile: {
		id!: #SpecifId

		// The file's name.
		title!:       string
		description?: #SpecifMultiLanguageText

		// An absolute or relative URL to the file; will be of format
		// 'uri-reference' in future. If missing, the title applies.
		url?: string

		// The file's media type (formerly MIME-type) according to
		// https://www.iana.org/assignments/media-types/media-types.xhtml.
		type!:      string
		revision?:  #SpecifRevision
		replaces?:  #SpecifReplaces
		changedAt!: #SpecifDateTime
		changedBy?: string
		...
	}

	// A symbol for display as a prefix to titles; applicable to all
	// instances of the class. Is usually a XML-encoded UTF-8 symbol,
	// can be an URL or dataURL.
	#SpecifIcon: string

	// A globally unique identifier.
	#SpecifId: =~"^[_a-zA-Z]{1}[_a-zA-Z0-9.-]*$"

	// Indicates whether an instance of the class is created
	// automatically, manually or both. All is allowed, if the
	// property is omitted. The class is abstract and cannot be
	// instantiated, if the property list is present, but empty.
	#SpecifInstantiation: list.UniqueItems() & [..."auto" | "user"]

	// A key for a particular revision of an identifiable item, e.g.
	// of a resource. A key consists of a globally unique identifier
	// and a revision. No or an undefined revision means the latest
	// revision of the identified item.
	#SpecifKey: close({
		id!: #SpecifId

		// If missing, the latest revision is implied.
		revision?: #SpecifRevision
	})

	// A list of keys referencing items such as propertyClasses,
	// resourceClasses or statementClasses; any list must have >0
	// entries including those of any parent element.
	#SpecifKeys: list.UniqueItems() & [...#SpecifKey]

	// A list of items with text and language properties. If the
	// information is be provided in multiple languages, the language
	// must be specified for proper selection; it is however not
	// required by the schema to avoid a lot of overhead in most
	// cases with a single language.
	#SpecifMultiLanguageText: list.UniqueItems() & [...close({
		// A string containing some text.
		text!: string

		// By default, the format is assumed 'plain'.
		format?: #SpecifTextFormat

		// An IETF language tag such as 'en', 'en-US, 'fr' or 'de'.
		language?: string
	})]

	#SpecifNode: {
		id!: #SpecifId

		// The node's label; if missing, the value of the referenced
		// resource's title property is applied.
		title?:       #SpecifMultiLanguageText
		description?: #SpecifMultiLanguageText

		// The pointer to the resource to be displayed at this position.
		resource!: #SpecifKey

		// The next hierarchy level.
		nodes?:     #SpecifNodes
		revision?:  #SpecifRevision
		replaces?:  #SpecifReplaces
		changedAt!: #SpecifDateTime
		changedBy?: string
		...
	}

	// A list of pointers to resources; may be nested forming a tree,
	// i.e. a hierarchy of pointers.
	#SpecifNodes: list.UniqueItems() & [...#SpecifNode]

	#SpecifOrg: {
		organizationName!: string
		...
	}

	// A list of properties of a resource or statement; the number of
	// properties including any parent's properties must be >0.
	#SpecifProperties: list.UniqueItems() & [...#SpecifProperty]

	#SpecifProperty: {
		// Must be a member of 'propertyClasses'. In addition, it must be
		// listed in the propertyClasses of the respective resource's or
		// statement's (or any of it's parent's) class.
		class!:  #SpecifKey
		values!: #SpecifValues
		...
	}

	#SpecifPropertyClass: close({
		id!:          #SpecifId
		title!:       #SpecifText
		description?: #SpecifMultiLanguageText

		// Must be a member of dataTypes.
		dataType!: #SpecifKey

		// Optional use by all propertyClasses. Indicates whether multiple
		// values can be given. If omitted, the 'multiple' property of
		// the dataType applies; by default the value is 'false'.
		multiple?: bool

		// An optional list of default values in case the instantiated
		// resource's or statement's property is missing.
		values?: #SpecifValues

		// The default format of a property's text value. Is superseded by
		// a text value's format attribute.
		format?: #SpecifTextFormat

		// The unit of a property's numeric value; preferably an SI unit
		// symbol such as 'm^3/kg' (Système international (d'unités)) or
		// a currency symbol.
		unit?:      string
		revision?:  #SpecifRevision
		replaces?:  #SpecifReplaces
		changedAt!: #SpecifDateTime
		changedBy?: string
	})

	// For change and configuration management; the first revision has
	// 0 entries, a simple modification has 1 entry and the result of
	// a merge has 2 entries.
	#SpecifReplaces: list.MaxItems(2) & list.UniqueItems() & [...#SpecifRevision]

	#SpecifResource: {
		id!:             #SpecifId
		alternativeIds?: #SpecifAlternativeIds

		// Must be a member of resourceClasses.
		class!: #SpecifKey

		// An IETF language tag such as 'en', 'en-US, 'fr' or 'de' showing
		// the used language of the resource. Is superseded by a
		// property's language value.
		language?:   string
		properties!: #SpecifProperties
		revision?:   #SpecifRevision
		replaces?:   #SpecifReplaces
		changedAt!:  #SpecifDateTime
		changedBy?:  string
		...
	}

	#SpecifResourceClass: close({
		id!:          #SpecifId
		title!:       #SpecifText
		description?: #SpecifMultiLanguageText

		// Must be a member of resourceClasses.
		extends?:       #SpecifKey
		icon?:          #SpecifIcon
		isHeading?:     bool
		instantiation?: #SpecifInstantiation

		// A list of keys referencing propertyClasses; a base
		// resourceClass must have at least one propertyClass, whereas an
		// extending class may have none.
		propertyClasses!: #SpecifKeys
		revision?:        #SpecifRevision
		replaces?:        #SpecifReplaces
		changedAt!:       #SpecifDateTime
		changedBy?:       string
	})

	// A globally unique revision tag with one or multiple blocks with
	// alphanumeric characters separated by a special character
	// [.:,;/-]. Sequential as well as branching/merging notations
	// are possible.
	#SpecifRevision: =~"^(?:[0-9a-zA-Z]+[.:,;/-])*[0-9a-zA-Z]+$"

	#SpecifRights: {
		title!: string
		url!:   net.AbsURL
		...
	}

	#SpecifStatement: {
		id!:             #SpecifId
		alternativeIds?: #SpecifAlternativeIds

		// Must be a member of statementClasses.
		class!: #SpecifKey

		// An IETF language tag such as 'en', 'en-US, 'fr' or 'de' showing
		// the used language of the statement. Is superseded by a
		// property's language value.
		language?: string

		// Must be a member of resources or statements.
		subject!: #SpecifKey

		// Must be a member of resources or statements.
		object!: #SpecifKey

		// If there is no title property, the statementClass' title
		// applies.
		properties?: #SpecifProperties
		revision?:   #SpecifRevision
		replaces?:   #SpecifReplaces
		changedAt!:  #SpecifDateTime
		changedBy?:  string
		...
	}

	#SpecifStatementClass: close({
		id!:          #SpecifId
		title!:       #SpecifText
		description?: #SpecifMultiLanguageText

		// Must be a member of statementClasses.
		extends?:       #SpecifKey
		icon?:          #SpecifIcon
		instantiation?: #SpecifInstantiation

		// Indicates that an instance's subject and object are equivalent
		// and can be exchanged without change in meaning.
		isUndirected?: bool

		// A list of keys referencing propertyClasses; a statementClass
		// may exist without propertyClasses.
		propertyClasses?: #SpecifKeys

		// A list of keys referencing eligible resource and statement
		// classes for a statement's subject; if missing, all resource or
		// statement classes are eligible.
		subjectClasses?: #SpecifKeys

		// A list of keys referencing eligible resource and statement
		// classes for a statement's object; if missing, all resource or
		// statement classes are eligible.
		objectClasses?: #SpecifKeys
		revision?:      #SpecifRevision
		replaces?:      #SpecifReplaces
		changedAt!:     #SpecifDateTime
		changedBy?:     string
	})

	// A good class name indicates it's role. The use of a
	// vocabulary-term is recommended, which in turn can be
	// translated to any natural or domain language.
	#SpecifText: string

	#SpecifTextFormat: "plain" | "xhtml"

	#SpecifValue: matchN(1, [string, #SpecifMultiLanguageText])

	// If 'multiple' of the propertyClass is undefined or false, the
	// array must contain one item. If the value is unknown, omit the
	// whole property. By default, the class' value applies.
	#SpecifValues: list.UniqueItems() & [_, ...] & [...#SpecifValue]
	...
}

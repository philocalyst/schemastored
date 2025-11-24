// API Builder Schema
//
// JSON Schema for API Builder's api.json format from
// https://app.apibuilder.io/doc/apiJson
package mypackage

#Apibuilder: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/apibuilder.json")
	null | bool | number | string | [...] | close({
		// A JSON schema URL
		$schema?: string

		// The human readable name of this service. Used for display, and
		// as the basis for generating a unique key for URL.
		name!:   string
		apidoc?: #apidoc
		info?:   #info

		// Specifies the namespace for this service. Namespace is
		// primarily used when other services import definitions from
		// your service and in the code generators when defining things
		// like package names. If not specified, we will automatically
		// generate a namespace based on [organization
		// namespace].[formatted service name].[major version number].
		// Note that by default API Builder includes the major version
		// number in the package name which allows service authors and
		// clients to interact with multiple versions of the service
		// where changes have been made in a non backwards compatible
		// way.
		namespace?: string

		// The base URL where this service is hosted. Must start with
		// http.
		base_url?: string

		// optional description for what this service provides. Supports
		// GFM.
		description?: string

		// JSON Array defining any other services whose schema definitions
		// we would like to import into our service.
		imports?: [...#import]

		// JSON Array defining any HTTP Headers that the service
		// understands or expects.
		headers?: [...#header]
		enums?:      #enum
		interfaces?: #interface
		models?:     #model
		unions?:     #union
		resources?:  #resource

		// JSON Array defining additional meta data about this service.
		// Attributes are used to add custom extensions to API Builder
		// and are typically used by generators to enable advanced code
		// generation.
		attributes?: [...#attribute]
		annotations?: #annotation
	})

	// annotation
	#annotation: {
		{[=~"^[a-zA-Z0-9_]*$"]: close({
			// Describes what the annotation is used for.
			description?: string
			deprecation?: #deprecation
		})
		}
		...
	}

	// API documentation
	#apidoc: close({
		// Specifies the version of the API Builder specification that
		// this file is written for. The latest version can be found by
		// visiting /apicollective/apibuilder-spec.
		version!: string
	})

	// attribute
	#attribute: close({
		// the name and identifier of the attribute.
		name!: string

		// json object
		//
		// a JSON object that is usually utilized by a downstream
		// Generator.
		value!: {
			...
		}
		description?: string
	})

	// body
	#body: close({
		// Specifies the type of this body. Acceptable values include the
		// name of either an enum, a model, or a (primitive type). To
		// specify a List, the type name can be wrapped with "[]". For
		// example, to specify that the type is a collection of strings,
		// use "[string]". To specify a Map, the type name can be
		// prefixed with "map[type]". For example, to specify that the
		// type is a Map of string to long, use "map[long]". Note that
		// for map, the keys must be strings (per the JSON
		// specification).
		type!: string

		// Optional description for what this body provides. Supports GFM.
		description?: string

		// JSON Array defining additional meta data about this body for
		// use by generators.
		attributes?: [...#attribute]
		deprecation?: #deprecation
	})

	// contact information
	//
	// Specifies contact information for this service
	#contact: close({
		// Identifying name of the contact person/organization
		name?: string

		// URL pointing to the contact information
		url?: string

		// Email address of the contact person/organization
		email?: string
	})

	// json object
	//
	// JSON Object that indicates that this object is deprecated.
	#deprecation: close({
		// Optional, but recommended to contain notes for what the user is
		// supposed to do now that this property is deprecated. Supports
		// GFM.
		description?: string
	})

	// enumeration
	#enum: {
		{[=~"^[a-zA-Z0-9_]*$"]: close({
			// Specifies the optional, plural form of the name. By default, we
			// will pluralize the name using a basic set of english
			// heuristics. The plural is used as a default in cases where it
			// is more natural to specify web services. For example, the
			// default path for a resource will be the plural.
			plural?: string

			// Optional longer description for this enum.
			description?: string

			// JSON Array of EnumValue objects. Each element defines a valid
			// value and an optional description.
			values!: [...#enumvalues]

			// JSON Array defining additional meta data about this enum for
			// use by generators.
			attributes?: [...#attribute]
			deprecation?: #deprecation
		})
		}
		...
	}

	// evaluates
	#enumvalues: close({
		// The name of the value. Names must start with a letter.
		name!: string

		// The actual string representation of this value when
		// serializing. If not specified, defaults to 'name'.
		value?: string

		// Optional description for what this enum value provides.
		// Supports GFM.
		description?: string

		// JSON Array defining additional meta data about this enum value
		// for use by generators.
		attributes?: [...#attribute]
		deprecation?: #deprecation
	})

	// field
	#field: close({
		// Specifies the name of the field. Names must be alphanumeric and
		// start with a letter. Valid characters are a-z, A-Z, 0-9 and _
		// characters.
		name!: =~"^[a-zA-Z0-9_]*$"

		// Specifies the type of this field. Acceptable values include the
		// name of either an enum, a model, or a (primitive type). To
		// specify a List, the type name can be wrapped with "[]". For
		// example, to specify that the type is a collection of strings,
		// use "[string]". To specify a Map, the type name can be
		// prefixed with "map[type]". For example, to specify that the
		// type is a Map of string to long, use "map[long]". Note that
		// for map, the keys must be strings (per the JSON
		// specification).
		type!: string

		// Optional description for what this field provides. Supports
		// GFM.
		description?: string

		// By default, all fields are considered required. To make a field
		// optional, set "required" to false. When a field is marked as
		// required, it must be present in any form of a model for that
		// form to be valid. In client-server scenario, this means that
		// any defaults that are present in the model must be applied by
		// the client. If you want a default to be applied by the
		// receiver, you should mark the field as "required": false
		required?: bool

		// Optional default value. The value must be valid for the type
		// specified for this field. For example, if you specify a field
		// named 'limit' with type 'integer', an acceptable default would
		// be 10.
		default?: _

		// Optional - an example value for this field used only in the
		// produced documentation
		example?: string

		// Optional - For a string, refers to the minimum length. For an
		// array, the minimum number of elements in the array. For
		// example, a value of 1 for an array would indicate the array
		// must have at least 1 element.
		minimum?: int

		// Optional - For a string, refers to the maximum length. For an
		// array, the maximum number of elements in the array. For
		// example, a value of 1 for an array would indicate the array
		// must have at most 1 element.
		maximum?: int

		// JSON Array defining additional meta data about this field for
		// use by generators.
		attributes?: [...#attribute]
		deprecation?: #deprecation

		// JSON Array of type string where each value indicates the name
		// of a declared annotation (optional),
		annotations?: [...string]
	})

	// header
	#header: close({
		// The name of the header.
		name!: string

		// The type of this header. Acceptable values are either the name
		// of an enum or string. To specify a collection (meaning
		// multiple values for this header can be provided), the type
		// name can be wrapped with "[]". For example, to specify that
		// the type is a collection of strings, use "[string]".
		type!: string

		// boolean: true|false. By default, all headers are considered
		// required. To make a parameter optional, set "required" to
		// false.
		required?: bool

		// The default value for this header. If specified, generated
		// clients will automatically include this header in all
		// requests. Default values must be specified as strings.
		default?: _

		// Optional description for what this header provides. Supports
		// GFM.
		description?: string

		// JSON Array defining additional meta data about this header for
		// use by generators.
		attributes?: [...#attribute]
		deprecation?: #deprecation
	})

	// import
	#import: close({
		// The complete URI to the service specification that we are
		// importing. Within API Builder, you can find the URL to the
		// service specification by clicking on the "service.json" link
		// for a service.
		uri!: string
	})

	// contact information
	#info: close({
		contact?: #contact
		license?: #license
	})

	// interface
	#interface: {
		{[=~"^[a-zA-Z0-9_]*$"]: close({
			// Specifies the optional, plural form of the name. By default, we
			// will pluralize the name using a basic set of english
			// heuristics. The plural is used as a default in cases where it
			// is more natural to specify web services. For example, the
			// default path for a resource will be the plural.
			plural?: string

			// Optional description for what this model provides. Supports
			// GFM.
			description?: string

			// JSON Array of 0 or more Fields.
			fields?: [...#field]

			// JSON Array defining additional meta data about this model for
			// use by generators.
			attributes?: [...#attribute]
			deprecation?: #deprecation
		})
		}
		...
	}

	// license
	//
	// specifies the license under which this service is released
	#license: close({
		// Name of the license - e.g. MIT
		name!: string

		// URL of the license itself
		url?: string
	})

	// model
	//
	// specifies the name of the model. Names must be alphanumeric and
	// start with a letter. Valid characters are a-z, A-Z, 0-9 and _
	// characters. The name must be unique in the set of names
	// assigned to enums, interfaces, models, or unions types.
	#model: close({
		{[=~"^[a-zA-Z0-9_]*$"]: {
			// Description for what this model provides.
			description?: string

			// Specifies the optional, plural form of the name. By default, we
			// will pluralize the name using a basic set of english
			// heuristics. The plural is used as a default in cases where it
			// is more natural to specify web services. For example, the
			// default path for a resource will be the plural.
			plural?: string

			// JSON Array of type string where each value indicates the name
			// of a declared interface
			interfaces?: [...string]
			fields?: [...#field]
			attributes?: [...#attribute]
			deprecation?: #deprecation, ...
		}}
	})

	// operation
	#operation: close({
		// The HTTP method for this operation
		method!: string

		// Optional path for this particular operation. If not provided,
		// defaults to no additional path. Path parameters can be
		// specified by prefixing a path element with ':'. For example, a
		// path of '/:guid' would imply that this operation is available
		// at /resource_path/:guid. Path parameter types are inferred by
		// looking for a field with that name on the model associated
		// with this resource. If not found, the datatype of any path
		// parameter will be string.
		path?: string

		// Optional description for what this operation provides. Supports
		// GFM.
		description?: string
		body?:        #body

		// Optional JSON Array of the parameters to this method. By
		// default, for GET methods, parameters are assumed to be in the
		// path or in the query. For other methods, parameters are
		// assumed to be in the path or form body, unless you have
		// explicitly specified a body in which case parameters can be
		// provided in the path or the query.
		parameters?: [...#parameter]
		responses?: #response

		// JSON array defining additional meta data about this operation
		// for use by generators.
		attributes?: [...#attribute]
		deprecation?: #deprecation
	})

	// parameter
	#parameter: close({
		// The name of the parameter. Names must be alphanumeric and must
		// start with a letter. Valid characters are a-z, A-Z, 0-9 and _
		// characters.
		name!: =~"^[a-zA-Z0-9_]*$"

		// Specifies the type of this parameter. Acceptable values include
		// the name of either an enum, a model, or a (primitive type). To
		// specify a List, the type name can be wrapped with "[]". For
		// example, to specify that the type is a collection of strings,
		// use "[string]". To specify a Map, the type name can be
		// prefixed with "map[type]". For example, to specify that the
		// type is a Map of string to long, use "map[long]". Note that
		// for map, the keys must be strings (per the JSON
		// specification).
		type!: string

		// One of: path, query, form, header. Defines the location of this
		// parameter. Default location varies based on the context of the
		// parameter (e.g. if the operation method is a POST, the default
		// will be Form; if a GET, the default will be Query)
		location?: string

		// Optional description for what this parameter provides. Supports
		// GFM.
		description?: string

		// By default all parameters are considered required. To make a
		// parameter optional, set "required" to false.
		required?: bool

		// Optional default value. The value must be valid for the type
		// specified for this parameter. For example, if you specify a
		// parameter named 'limit' with type 'integer', an acceptable
		// default would be 10
		default?: _

		// Optional - an example value for this parameter used only in the
		// produced documentation
		example?: string

		// Optional - For a string, refers to the minimum length. For an
		// array, the minimum number of elements in the array. For
		// example, a value of 1 for an array would indicate the array
		// must have at least 1 element.
		minimum?: int

		// Optional - For a string, refers to the maximum length. For an
		// array, the maximum number of elements in the array. For
		// example, a value of 1 for an array would indicate the array
		// must have at most 1 element.
		maximum?: int

		// JSON array defining additional meta data about this parameter
		// for use by generators.
		attributes?: [...#attribute]
		deprecation?: #deprecation
	})

	// resource
	#resource: close({
		{[=~"^[a-zA-Z0-9_.]*$"]: close({
			// Optional path where this resource is located. If not provided,
			// defaults to the plural of the typeName, with some assumptions
			// of formatting for web (e.g. lower case, dash separated). Path
			// parameters can be specified by prefixing a path element with
			// ':'. For example, a path of '/:guid' would imply that all
			// operations for this path will require a parameter named 'guid'
			// of type 'string'
			path?: string

			// Optional description for what this resource provides. Supports
			// GFM.
			description?: string

			// One or more operations is required.
			operations!: [...#operation]

			// JSON Array defining additional meta data about this resource
			// for use by generators.
			attributes?: [...#attribute]
			deprecation?: #deprecation
		})
		}
	})

	// response
	#response: close({
		{[=~"^[0-9]*$"]: close({
			// Specifies the type of this response. Acceptable values include
			// the name of either an enum, a model, or a (primitive type). To
			// specify a List, the type name can be wrapped with "[]". For
			// example, to specify that the type is a collection of strings,
			// use "[string]". To specify a Map, the type name can be
			// prefixed with "map[type]". For example, to specify that the
			// type is a Map of string to long, use "map[long]". Note that
			// for map, the keys must be strings (per the JSON
			// specification).
			type!: string, headers?: [...#header]

			// Optional description for what this response provides. Supports
			// GFM.
			description?: string

			// JSON Array defining additional meta data about this service.
			// Attributes are used to add custom extensions to API Builder
			// and are typically used by generators to enable advanced code
			// generation.
			attributes?: [...#attribute]
			deprecation?: #deprecation
		})
		}
	})

	// union
	#union: close({
		{[=~"^[a-zA-Z0-9_]*$"]: close({
			// Specifies the optional, plural form of the name. By default, we
			// will pluralize the name using a basic set of english
			// heuristics. The plural is used as a default in cases where it
			// is more natural to specify web services. For example, the
			// default path for a resource will be the plural.
			plural?: string

			// Specifies an optional, but recommended, name for a type
			// discriminator field which can then be used in serialization /
			// deserialization to identify the type of object. For example,
			// if not specified, a code generator may serialize the union
			// type into a JSON structure of { "type" => object }. If a
			// discriminator is provided, the same code generator can flatten
			// the JSON representation to, for example: { "discriminator" =>
			// "xxx", "field1" => "yyy" }. If provided, the name of the
			// discriminator field must be unique across all of the fields
			// across all of the types of this union.
			discriminator?: string

			// Optional description for what this union provides. Supports
			// GFM.
			description?: string

			// JSON Array of type string where each value indicates the name
			// of a declared interface
			interfaces?: [...string]

			// Specifies the individual types that are part of this union
			// type.
			types!: [...#uniontype]

			// JSON Array defining additional meta data about this union for
			// use by generators.
			attributes?: [...#attribute]
			deprecation?: #deprecation
		})
		}
	})

	// union type
	#uniontype: close({
		// Specifies the type to include in this union type. Acceptable
		// values include the name of either an enum, a model, or a
		// (primitive type).
		// description optional description for what this type provides.
		// Supports GFM.
		type!:        string
		description?: string

		// If true, indicates that this type should be used as the default
		// when deserializing union types. This field is only used by
		// union types that require a discriminator and sets the default
		// value for that discriminator during deserialization.
		default?: bool

		// The discriminator value defines the string to use in the
		// discriminator field to identify this type. If not specified,
		// the discriminator value will default to the name of the type
		// itself.
		discriminator_value?: string

		// JSON Array defining additional meta data about this union type
		// for use by generators.
		attributes?: [...#attribute]
		deprecation?: #deprecation
	})
}

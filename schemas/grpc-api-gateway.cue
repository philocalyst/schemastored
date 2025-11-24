// Config
//
// Configuration files for gRPC API Gateway & OpenAPI generation
// plugin for protobuf
// (https://github.com/meshapi/grpc-api-gateway)
package mypackage

#Grpc_api_gateway: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/grpc-api-gateway.json")
	close({
		gateway?: #."meshapi.gateway.GatewaySpec"
		openapi?: #."meshapi.gateway.OpenAPISpec"
	})

	// Additional Endpoint Binding
	//
	// AdditionalEndpointBinding is an additional gRPC method - HTTP
	// endpoint binding specification.
	#: "meshapi.gateway.AdditionalEndpointBinding": matchN(1, [{
		get!: string
		...
	}, {
		put!: string
		...
	}, {
		post!: string
		...
	}, {
		delete!: string
		...
	}, {
		patch!: string
		...
	}, {
		custom!: #."meshapi.gateway.CustomPattern"
		...
	}]) & close({
		get?:    string
		put?:    string
		post?:   string
		delete?: string
		patch?:  string
		custom?: #."meshapi.gateway.CustomPattern"

		// body is a request message field selector that will be read via
		// HTTP body. '*' indicates that the entire request message gets
		// decoded from the body. An empty string indicates that no part
		// of the request gets decoded from the body. NOTE: Not all
		// methods support HTTP body.
		body?: string

		// response_body is a response message field selector that will be
		// written to HTTP response. '*' or an empty string indicates
		// that the entire response message gets encoded.
		response_body?: string

		// query_params are explicit query parameter bindings that can be
		// used to rename or ignore query parameters.
		query_params?: [...#."meshapi.gateway.QueryParameterBinding"]

		// disable_query_param_discovery can be used to avoid auto binding
		// query parameters.
		disable_query_param_discovery?: bool
		stream?:                        #."meshapi.gateway.StreamConfig"
	})

	// Custom Pattern
	//
	// CustomPattern describes an HTTP pattern and custom method.
	#: "meshapi.gateway.CustomPattern": close({
		// method is the custom HTTP method.
		method?: string

		// path is the HTTP path pattern.
		path?: string
	})

	// Endpoint Binding
	//
	// EndpointBinding is a gRPC method - HTTP endpoint binding
	// specification.
	#: "meshapi.gateway.EndpointBinding": matchN(1, [{
		get!: string
		...
	}, {
		put!: string
		...
	}, {
		post!: string
		...
	}, {
		delete!: string
		...
	}, {
		patch!: string
		...
	}, {
		custom!: #."meshapi.gateway.CustomPattern"
		...
	}]) & close({
		// selector is a dot-separated gRPC service method selector. If
		// the selector begins with '~.', the current proto package will
		// be added to the beginning of the path. For instance:
		// `~.MyService`. Since no proto package can be deduced in the
		// global config file, this alias cannot be used in the global
		// config file. If the selector does not begin with '~.', it will
		// be treated as a fully qualified method name (FQMN).
		selector?: string
		get?:      string
		put?:      string
		post?:     string
		delete?:   string
		patch?:    string
		custom?:   #."meshapi.gateway.CustomPattern"

		// body is a request message field selector that will be read via
		// HTTP body. '*' indicates that the entire request message gets
		// decoded from the body. An empty string indicates that no part
		// of the request gets decoded from the body. NOTE: Not all
		// methods support HTTP body.
		body?: string

		// response_body is a response message field selector that will be
		// written to HTTP response. '*' or an empty string indicates
		// that the entire response message gets encoded.
		response_body?: string

		// query_params are explicit query parameter bindings that can be
		// used to rename or ignore query parameters.
		query_params?: [...#."meshapi.gateway.QueryParameterBinding"]

		// additional_bindings holds additional bindings for the same gRPC
		// service method.
		additional_bindings?: [...#."meshapi.gateway.AdditionalEndpointBinding"]

		// disable_query_param_discovery can be used to avoid auto binding
		// query parameters.
		disable_query_param_discovery?: bool
		stream?:                        #."meshapi.gateway.StreamConfig"
	})

	// Gateway Spec
	//
	// GatewaySpec holds gRPC gateway configurations.
	#: "meshapi.gateway.GatewaySpec": close({
		// endpoints hold a series of endpoint binding specs.
		endpoints?: [...#."meshapi.gateway.EndpointBinding"]
	})

	// Open API Enum Spec
	//
	// OpenAPIEnumSpec defines configuration for generating OpenAPI
	// documentation for protobuf enums.
	#: "meshapi.gateway.OpenAPIEnumSpec": close({
		// selector is a dot-separated protobuf enum selector. If the
		// selector begins with a '.', it will be treated as an absolute
		// path. If it begins with '~.', the current proto package will
		// be added to the beginning of the path. For instance:
		// `~.MyEnum`. Since no proto package can be deduced in the
		// global config file, this alias cannot be used in the global
		// config file. If the path does not begin with a '.' or '~.', it
		// will be treated as a relative path and a search from the
		// current proto package will be performed in order to find the
		// enum.
		selector?: string
		schema?:   #."meshapi.gateway.openapi.Schema"
	})

	// Open API Message Spec
	//
	// OpenAPIMessageSpec defines configuration for generating OpenAPI
	// documentation for protobuf messages.
	#: "meshapi.gateway.OpenAPIMessageSpec": close({
		// selector is a dot-separated protobuf message selector. If the
		// selector begins with a '.', it will be treated as an absolute
		// path. If it begins with '~.', the current proto package will
		// be added to the beginning of the path. For instance:
		// `~.MyMessage`. Since no proto package can be deduced in the
		// global config file, this alias cannot be used in the global
		// config file. If the path does not begin with a '.' or '~.', it
		// will be treated as a relative path and a search from the
		// current proto package will be performed in order to find the
		// message.
		selector?: string
		schema?:   #."meshapi.gateway.openapi.Schema"

		// fields allows controlling the OpenAPI v3.1 generation for
		// individual fields in this proto message.
		fields?: [string]: #."meshapi.gateway.openapi.Schema"
	})

	// Open API Service Spec
	//
	// OpenAPIServiceSpec defines configuration for generating OpenAPI
	// documentation for gRPC services.
	#: "meshapi.gateway.OpenAPIServiceSpec": close({
		// selector is a dot-separated gRPC service method selector. If
		// the selector begins with '~.', the current proto package will
		// be added to the beginning of the path. For instance:
		// `~.MyService`. Since no proto package can be deduced in the
		// global config file, this alias cannot be used in the global
		// config file. If the selector does not begin with '~.', it will
		// be treated as a fully qualified method name (FQMN).
		selector?: string
		document?: #."meshapi.gateway.openapi.Document"

		// methods maps each method to an operation configuration.
		methods?: [string]: #."meshapi.gateway.openapi.Operation"
	})

	// Open API Spec
	//
	// OpenAPISpec defines the overall OpenAPI documentation
	// configuration.
	#: "meshapi.gateway.OpenAPISpec": close({
		document?: #."meshapi.gateway.openapi.Document"

		// services is used to configure OpenAPI v3.1 output for gRPC
		// services.
		services?: [...#."meshapi.gateway.OpenAPIServiceSpec"]

		// messages is used to configure OpenAPI v3.1 output for protobuf
		// messages.
		messages?: [...#."meshapi.gateway.OpenAPIMessageSpec"]

		// enums is used to configure OpenAPI v3.1 output for protobuf
		// enums.
		enums?: [...#."meshapi.gateway.OpenAPIEnumSpec"]
	})

	// Query Parameter Binding
	//
	// QueryParameterBinding describes a query parameter to request
	// message binding.
	#: "meshapi.gateway.QueryParameterBinding": close({
		// selector is a dot-separated path to the request message's
		// field.
		selector?: string

		// name is the name of the HTTP query parameter that will be used.
		name?: string

		// ignore avoids reading this query parameter altogether (default:
		// false).
		ignore?: bool
	})

	// Stream Config
	//
	// StreamConfig sets the behavior of the HTTP server for gRPC
	// streaming methods.
	#: "meshapi.gateway.StreamConfig": close({
		// disable_websockets indicates whether or not websockets are
		// allowed for this method. The client must still ask for a
		// connection upgrade.
		disable_websockets?: bool

		// disable_sse indicates whether or not server-sent events are
		// allowed. see:
		// https://developer.mozilla.org/en-US/docs/Web/API/Server-sent_events/Using_server-sent_events
		// SSE is only used when Accept-Type from the request includes
		// MIME type text/event-stream.
		disable_sse?: bool

		// disable_chunked indicates whether or not chunked transfer
		// encoding is allowed. NOTE: Chunked transfer encoding is
		// disabled in HTTP/2 so this option will only be available if
		// the request is HTTP/1.
		disable_chunked_transfer?: bool
	})

	// Components
	//
	// Holds a set of reusable objects for different aspects of the
	// OAS. All objects defined within the components object will
	// have no effect on the API unless they are explicitly
	// referenced from properties outside the components object. See:
	// https://spec.openapis.org/oas/latest.html#components-object
	#: "meshapi.gateway.openapi.Components": close({
		schemas?: [string]:          #."meshapi.gateway.openapi.Schema"
		responses?: [string]:        #."meshapi.gateway.openapi.Response"
		parameters?: [string]:       #."meshapi.gateway.openapi.Parameter"
		examples?: [string]:         #."meshapi.gateway.openapi.Example"
		request_bodies?: [string]:   #."meshapi.gateway.openapi.RequestBody"
		headers?: [string]:          #."meshapi.gateway.openapi.Header"
		security_schemes?: [string]: #."meshapi.gateway.openapi.SecurityScheme"
		links?: [string]:            #."meshapi.gateway.openapi.Link"

		// extensions that start with "x-" such as "x-foo" used to
		// describe extra functionality that is not covered by standard
		// OpenAPI specification. See:
		// https://spec.openapis.org/oas/latest.html#specification-extensions
		extensions?: [string]: bool | number | string | [...] | {
			...
		}
	})

	// Contact
	//
	// Contact information for the exposed API. See:
	// https://spec.openapis.org/oas/v3.1.0#contact-object
	#: "meshapi.gateway.openapi.Contact": close({
		// The identifying name of the contact person/organization.
		name?: string

		// The URL pointing to the contact information. This MUST be in
		// the form of a URL.
		url?: string

		// The email address of the contact person/organization. This MUST
		// be in the form of an email address.
		email?: string

		// Extensions that start with "x-" such as "x-foo" used to
		// describe extra functionality that is not covered by standard
		// OpenAPI specification. See:
		// https://spec.openapis.org/oas/latest.html#specification-extensions
		extensions?: [string]: bool | number | string | [...] | {
			...
		}
	})

	// Discriminator
	//
	// See:
	// https://spec.openapis.org/oas/latest.html#discriminator-object
	#: "meshapi.gateway.openapi.Discriminator": close({
		// REQUIRED. The name of the property in the payload that will
		// hold the discriminator value.
		property_name?: string

		// An object to hold mappings between payload values and schema
		// names or references.
		mapping?: [string]: string

		// Extensions that start with "x-" such as "x-foo" used to
		// describe extra functionality that is not covered by standard
		// OpenAPI specification. See:
		// https://spec.openapis.org/oas/latest.html#specification-extensions
		extensions?: [string]: bool | number | string | [...] | {
			...
		}
	})

	// Document
	//
	// This is the root object of the OpenAPI document. See:
	// https://spec.openapis.org/oas/v3.1.0#openapi-object
	#: "meshapi.gateway.openapi.Document": close({
		info?: #."meshapi.gateway.openapi.Info"

		// An array of Server Objects, which provide connectivity
		// information to a target server. If the servers property is not
		// provided, or is an empty array, the default value would be a
		// Server Object with a url value of /. See:
		// https://spec.openapis.org/oas/latest.html#server-object
		servers?: [...#."meshapi.gateway.openapi.Server"]
		components?: #."meshapi.gateway.openapi.Components"

		// A declaration of which security mechanisms can be used across
		// the API. The list of values includes alternative security
		// requirement objects that can be used. Only one of the security
		// requirement objects need to be satisfied to authorize a
		// request. Individual operations can override this definition.
		// To make security optional, an empty security requirement ({})
		// can be included in the array. See:
		// https://spec.openapis.org/oas/v3.1.0#security-requirement-object
		security?: [...#."meshapi.gateway.openapi.SecurityRequirement"]

		// A list of tags used by the document with additional metadata.
		// The order of the tags can be used to reflect on their order by
		// the parsing tools. Not all tags that are used by the Operation
		// Object must be declared. The tags that are not declared MAY be
		// organized randomly or based on the tools’ logic. Each tag name
		// in the list MUST be unique. See:
		// https://spec.openapis.org/oas/v3.1.0#tag-object
		tags?: [...#."meshapi.gateway.openapi.Tag"]
		external_docs?: #."meshapi.gateway.openapi.ExternalDocumentation"

		// extensions that start with "x-" such as "x-foo" used to
		// describe extra functionality that is not covered by standard
		// OpenAPI specification. See:
		// https://spec.openapis.org/oas/latest.html#specification-extensions
		extensions?: [string]: bool | number | string | [...] | {
			...
		}
		config?: #."meshapi.gateway.openapi.DocumentConfiguration"
	})

	// Document Configuration
	//
	// DocumentConfiguration allows for controlling the default
	// responses
	#: "meshapi.gateway.openapi.DocumentConfiguration": close({
		// default_responses is used to control the default responses
		// generated in this OpenAPI document.
		default_responses?: [string]: #."meshapi.gateway.openapi.Response"
	})

	// Encoding
	//
	// A single encoding definition applied to a single schema
	// property. See:
	// https://spec.openapis.org/oas/latest.html#encoding-object
	#: "meshapi.gateway.openapi.Encoding": close({
		// The Content-Type for encoding a specific property. Default
		// value depends on the property type: for object -
		// application/json; for array – the default is defined based on
		// the inner type; for all other cases the default is
		// application/octet-stream. The value can be a specific media
		// type (e.g. application/json), a wildcard media type (e.g.
		// image/*), or a comma-separated list of the two types.
		content_type?: string

		// A map allowing additional information to be provided as
		// headers, for example Content-Disposition. Content-Type is
		// described separately and SHALL be ignored in this section.
		// This property SHALL be ignored if the request body media type
		// is not a multipart.
		headers?: [string]: #."meshapi.gateway.openapi.Header"

		// Describes how a specific property value will be serialized
		// depending on its type. See Parameter Object for details on the
		// style property. The behavior follows the same values as query
		// parameters, including default values. This property SHALL be
		// ignored if the request body media type is not
		// application/x-www-form-urlencoded or multipart/form-data. If a
		// value is explicitly defined, then the value of contentType
		// (implicit or explicit) SHALL be ignored.
		style?: string

		// When this is true, property values of type array or object
		// generate separate parameters for each value of the array, or
		// key-value-pair of the map. For other types of properties this
		// property has no effect. When style is form, the default value
		// is true. For all other styles, the default value is false.
		// This property SHALL be ignored if the request body media type
		// is not application/x-www-form-urlencoded or
		// multipart/form-data. If a value is explicitly defined, then
		// the value of contentType (implicit or explicit) SHALL be
		// ignored.
		explode?: bool

		// Determines whether the parameter value SHOULD allow reserved
		// characters, as defined by [RFC3986] :/?#[]@!$&'()*+,;= to be
		// included without percent-encoding. The default value is false.
		// This property SHALL be ignored if the request body media type
		// is not application/x-www-form-urlencoded or
		// multipart/form-data. If a value is explicitly defined, then
		// the value of contentType (implicit or explicit) SHALL be
		// ignored.
		allow_reserved?: bool

		// extensions that start with "x-" such as "x-foo" used to
		// describe extra functionality that is not covered by standard
		// OpenAPI specification. See:
		// https://spec.openapis.org/oas/latest.html#specification-extensions
		extensions?: [string]: bool | number | string | [...] | {
			...
		}
	})

	// Example
	//
	// See: https://spec.openapis.org/oas/latest.html#example-object
	#: "meshapi.gateway.openapi.Example": close({
		ref?: #."meshapi.gateway.openapi.Reference"

		// Short description for the example.
		summary?: string

		// Long description for the example. CommonMark syntax MAY be used
		// for rich text representation.
		description?: string

		// Value
		//
		// `Value` represents a dynamically typed value which can be
		// either null, a number, a string, a boolean, a recursive struct
		// value, or a list of values. A producer of value is expected to
		// set one of these variants. Absence of any variant indicates an
		// error. The JSON representation for `Value` is JSON value.
		value?: bool | number | string | [...] | {
			...
		}

		// A URI that points to the literal example. This provides the
		// capability to reference examples that cannot easily be
		// included in JSON or YAML documents. The value field and
		// externalValue field are mutually exclusive. See the rules for
		// resolving Relative References.
		external_value?: string

		// extensions that start with "x-" such as "x-foo" used to
		// describe extra functionality that is not covered by standard
		// OpenAPI specification. See:
		// https://spec.openapis.org/oas/latest.html#specification-extensions
		extensions?: [string]: bool | number | string | [...] | {
			...
		}
	})

	// External Documentation
	//
	// Allows referencing an external resource for extended
	// documentation. See:
	// https://spec.openapis.org/oas/v3.1.0#external-documentation-object
	#: "meshapi.gateway.openapi.ExternalDocumentation": close({
		// A description of the target documentation. CommonMark syntax
		// MAY be used for rich text representation.
		description?: string

		// REQUIRED. The URL for the target documentation. This MUST be in
		// the form of a URL.
		url?: string

		// Extensions that start with "x-" such as "x-foo" used to
		// describe extra functionality that is not covered by standard
		// OpenAPI specification. See:
		// https://spec.openapis.org/oas/latest.html#specification-extensions
		extensions?: [string]: bool | number | string | [...] | {
			...
		}
	})

	// Field Configuration
	//
	// FieldConfiguration provides additional field level properties
	// used when generating the OpenAPI v3.1 file. These properties
	// are not defined by OpenAPIv3, but they are used to control the
	// generation.
	#: "meshapi.gateway.openapi.FieldConfiguration": close({
		// Alternative parameter name when used as path parameter. If set,
		// this will be used as the complete parameter name when this
		// field is used as a path parameter. Use this to avoid having
		// auto-generated path parameter names for overlapping paths.
		path_param_name?: string

		// Marks this field as required.
		required?: bool
	})

	// Header
	//
	// Header object follows the structure of the Parameter object
	// with the following changes: 1. name MUST NOT be specified, it
	// is given in the corresponding headers map. 2. in MUST NOT be
	// specified, it is implicitly in header. 3. All traits that are
	// affected by the location MUST be applicable to a location of
	// header (for example, style). See:
	// https://spec.openapis.org/oas/v3.1.0#header-object
	#: "meshapi.gateway.openapi.Header": close({
		ref?: #."meshapi.gateway.openapi.Reference"

		// A description of the link. CommonMark syntax MAY be used for
		// rich text representation.
		description?: string

		// Determines whether this parameter is mandatory. If the
		// parameter location is "path", this property is REQUIRED and
		// its value MUST be true. Otherwise, the property MAY be
		// included and its default value is false.
		required?: bool

		// Specifies that a parameter is deprecated and SHOULD be
		// transitioned out of usage. Default value is false.
		deprecated?: bool

		// Sets the ability to pass empty-valued parameters. This is valid
		// only for query parameters and allows sending a parameter with
		// an empty value. Default value is false. If style is used, and
		// if behavior is n/a (cannot be serialized), the value of
		// allowEmptyValue SHALL be ignored. Use of this property is NOT
		// RECOMMENDED, as it is likely to be removed in a later
		// revision.
		allow_empty_value?: bool

		// Describes how the parameter value will be serialized depending
		// on the type of the parameter value. Default value for header
		// parameters is "simple".
		style?: string

		// When this is true, parameter values of type array or object
		// generate separate parameters for each value of the array or
		// key-value pair of the map. For other types of parameters this
		// property has no effect. When style is form, the default value
		// is true. For all other styles, the default value is false.
		explode?: bool
		schema?:  #."meshapi.gateway.openapi.Schema"

		// Value
		//
		// `Value` represents a dynamically typed value which can be
		// either null, a number, a string, a boolean, a recursive struct
		// value, or a list of values. A producer of value is expected to
		// set one of these variants. Absence of any variant indicates an
		// error. The JSON representation for `Value` is JSON value.
		example?: bool | number | string | [...] | {
			...
		}

		// Examples of the parameter’s potential value. Each example
		// SHOULD contain a value in the correct format as specified in
		// the parameter encoding. The examples field is mutually
		// exclusive of the example field. Furthermore, if referencing a
		// schema that contains an example, the examples value SHALL
		// override the example provided by the schema.
		examples?: [string]: #."meshapi.gateway.openapi.Example"

		// A map containing the representations for the parameter. The key
		// is the media type and the value describes it. The map MUST
		// only contain one entry.
		content?: [string]: #."meshapi.gateway.openapi.MediaType"

		// extensions that start with "x-" such as "x-foo" used to
		// describe extra functionality that is not covered by standard
		// OpenAPI specification. See:
		// https://spec.openapis.org/oas/latest.html#specification-extensions
		extensions?: [string]: bool | number | string | [...] | {
			...
		}
	})

	// Info
	//
	// Info captures OpenAPI Info object. NOTE: A generated value will
	// be used for the required fields if they are left empty. See:
	// https://spec.openapis.org/oas/v3.1.0#info-object
	#: "meshapi.gateway.openapi.Info": close({
		// REQUIRED. The title of the API.
		title?: string

		// A short summary of the API.
		summary?: string

		// A description of the API. CommonMark syntax MAY be used for
		// rich text representation.
		description?: string

		// A URL to the Terms of Service for the API. This MUST be in the
		// form of a URL.
		terms_of_service?: string
		contact?:          #."meshapi.gateway.openapi.Contact"
		license?:          #."meshapi.gateway.openapi.License"

		// REQUIRED. The version of the OpenAPI document.
		version?: string

		// Extensions that start with "x-" such as "x-foo" used to
		// describe extra functionality that is not covered by standard
		// OpenAPI specification. See:
		// https://spec.openapis.org/oas/latest.html#specification-extensions
		extensions?: [string]: bool | number | string | [...] | {
			...
		}
	})

	// License
	//
	// License information for the exposed API. See:
	// https://spec.openapis.org/oas/v3.1.0#license-object
	#: "meshapi.gateway.openapi.License": close({
		// REQUIRED. The license name used for the API.
		name?: string

		// An SPDX license expression for the API. The identifier field is
		// mutually exclusive of the url field.
		identifier?: string

		// A URL to the license used for the API. This MUST be in the form
		// of a URL. The url field is mutually exclusive of the
		// identifier field.
		url?: string

		// Extensions that start with "x-" such as "x-foo" used to
		// describe extra functionality that is not covered by standard
		// OpenAPI specification. See:
		// https://spec.openapis.org/oas/latest.html#specification-extensions
		extensions?: [string]: bool | number | string | [...] | {
			...
		}
	})

	// Link
	//
	// The Link object represents a possible design-time link for a
	// response. The presence of a link does not guarantee the
	// caller’s ability to successfully invoke it, rather it provides
	// a known relationship and traversal mechanism between responses
	// and other operations. See:
	// https://spec.openapis.org/oas/v3.1.0#link-object
	#: "meshapi.gateway.openapi.Link": matchN(1, [{
		operation_ref!: string
		...
	}, {
		operation_id!: string
		...
	}]) & close({
		ref?: #."meshapi.gateway.openapi.Reference"

		// A relative or absolute URI reference to an OAS operation. This
		// field is mutually exclusive of the operationId field, and MUST
		// point to an Operation Object. Relative operationRef values MAY
		// be used to locate an existing Operation Object in the OpenAPI
		// definition.
		operation_ref?: string

		// The name of an existing, resolvable OAS operation, as defined
		// with a unique operationId. This field is mutually exclusive of
		// the operationRef field. NOTE: If a path (relative or absolute)
		// to another service method is used, that operation ID will be
		// substituted. Example: ".google.protobuf.Timestamp"
		operation_id?: string

		// A map representing parameters to pass to an operation as
		// specified with operationId or identified via operationRef. The
		// key is the parameter name to be used, whereas the value can be
		// a constant or an expression to be evaluated and passed to the
		// linked operation. The parameter name can be qualified using
		// the parameter location [{in}.]{name} for operations that use
		// the same parameter name in different locations (e.g. path.id).
		parameters?: [string]: bool | number | string | [...] | {
			...
		}

		// Value
		//
		// `Value` represents a dynamically typed value which can be
		// either null, a number, a string, a boolean, a recursive struct
		// value, or a list of values. A producer of value is expected to
		// set one of these variants. Absence of any variant indicates an
		// error. The JSON representation for `Value` is JSON value.
		request_body?: bool | number | string | [...] | {
			...
		}

		// A description of the link. CommonMark syntax MAY be used for
		// rich text representation.
		description?: string
		server?:      #."meshapi.gateway.openapi.Server"

		// extensions that start with "x-" such as "x-foo" used to
		// describe extra functionality that is not covered by standard
		// OpenAPI specification. See:
		// https://spec.openapis.org/oas/latest.html#specification-extensions
		extensions?: [string]: bool | number | string | [...] | {
			...
		}
	})

	// Media Type
	//
	// Each Media Type Object provides schema and examples for the
	// media type identified by its key. See:
	// https://spec.openapis.org/oas/latest.html#media-type-object
	#: "meshapi.gateway.openapi.MediaType": close({
		schema?: #."meshapi.gateway.openapi.Schema"

		// Value
		//
		// `Value` represents a dynamically typed value which can be
		// either null, a number, a string, a boolean, a recursive struct
		// value, or a list of values. A producer of value is expected to
		// set one of these variants. Absence of any variant indicates an
		// error. The JSON representation for `Value` is JSON value.
		example?: bool | number | string | [...] | {
			...
		}

		// Examples of the parameter’s potential value. Each example
		// SHOULD contain a value in the correct format as specified in
		// the parameter encoding. The examples field is mutually
		// exclusive of the example field. Furthermore, if referencing a
		// schema that contains an example, the examples value SHALL
		// override the example provided by the schema.
		examples?: [string]: #."meshapi.gateway.openapi.Example"

		// A map between a property name and its encoding information. The
		// key, being the property name, MUST exist in the schema as a
		// property. The encoding object SHALL only apply to requestBody
		// objects when the media type is multipart or
		// application/x-www-form-urlencoded.
		encoding?: [string]: #."meshapi.gateway.openapi.Encoding"

		// extensions that start with "x-" such as "x-foo" used to
		// describe extra functionality that is not covered by standard
		// OpenAPI specification. See:
		// https://spec.openapis.org/oas/latest.html#specification-extensions
		extensions?: [string]: bool | number | string | [...] | {
			...
		}
	})

	// Operation
	//
	// Describes a single API operation on a path. NOTE: this
	// operation object is a partial implementation of the OpenAPI
	// Operation object. Fields overridden here will only impact this
	// method but will be used for all different HTTP bindings of the
	// same method. See:
	// https://spec.openapis.org/oas/v3.1.0#operation-object
	#: "meshapi.gateway.openapi.Operation": close({
		// A list of tags for API documentation control. Tags can be used
		// for logical grouping of operations by resources or any other
		// qualifier.
		tags?: [...string]

		// A short summary of what the operation does. Default is the
		// proto docstring for this method.
		summary?: string

		// A verbose explanation of the operation behavior. CommonMark
		// syntax MAY be used for rich text representation.
		description?:   string
		external_docs?: #."meshapi.gateway.openapi.ExternalDocumentation"

		// Override the operation ID, if left unset, a default value will
		// be provided.
		operation_id?: string

		// A list of parameters that are applicable for this operation.
		// Note that path and query parameters get populated by the
		// generator and will override any overlapping keys. You might
		// use this to define headers and values that are not defined on
		// the request payload.
		parameters?: [...#."meshapi.gateway.openapi.Parameter"]

		// The list of possible responses returned from executing this
		// operation. NOTE: This list is additive meaning that it will
		// override any generated response from the proto files.
		responses?: [string]: #."meshapi.gateway.openapi.Response"

		// Declares this operation to be deprecated. Consumers SHOULD
		// refrain from usage of the declared operation. Default value is
		// false.
		deprecated?: bool

		// A declaration of which security mechanisms can be used for this
		// operation. The list of values includes alternative security
		// requirement objects that can be used. Only one of the security
		// requirement objects need to be satisfied to authorize a
		// request. To make security optional, an empty security
		// requirement ({}) can be included in the array. This definition
		// overrides any declared top-level security. To remove a
		// top-level security declaration, an empty array can be used.
		security?: [...#."meshapi.gateway.openapi.SecurityRequirement"]

		// An alternative server array to service this operation. If an
		// alternative server object is specified at the Path Item Object
		// or Root level, it will be overridden by this value.
		servers?: [...#."meshapi.gateway.openapi.Server"]

		// extensions that start with "x-" such as "x-foo" used to
		// describe extra functionality that is not covered by standard
		// OpenAPI specification. See:
		// https://spec.openapis.org/oas/latest.html#specification-extensions
		extensions?: [string]: bool | number | string | [...] | {
			...
		}
	})

	// Parameter
	//
	// Describes a single operation parameter. A unique parameter is
	// defined by a combination of a name and location. See:
	// https://spec.openapis.org/oas/latest.html#parameter-object
	#: "meshapi.gateway.openapi.Parameter": close({
		ref?: #."meshapi.gateway.openapi.Reference"

		// REQUIRED. The name of the parameter. Parameter names are case
		// sensitive. If in is "path", the name field MUST correspond to
		// a template expression occurring within the path field in the
		// Paths Object. See Path Templating for further information. If
		// in is "header" and the name field is "Accept", "Content-Type"
		// or "Authorization", the parameter definition SHALL be ignored.
		// For all other cases, the name corresponds to the parameter
		// name used by the in property.
		name?: string

		// REQUIRED. The location of the parameter. Possible values are
		// "query", "header", "path" or "cookie".
		in?: string

		// A description of the link. CommonMark syntax MAY be used for
		// rich text representation.
		description?: string

		// Determines whether this parameter is mandatory. If the
		// parameter location is "path", this property is REQUIRED and
		// its value MUST be true. Otherwise, the property MAY be
		// included and its default value is false.
		required?: bool

		// Specifies that a parameter is deprecated and SHOULD be
		// transitioned out of usage. Default value is false.
		deprecated?: bool

		// Sets the ability to pass empty-valued parameters. This is valid
		// only for query parameters and allows sending a parameter with
		// an empty value. Default value is false. If style is used, and
		// if behavior is n/a (cannot be serialized), the value of
		// allowEmptyValue SHALL be ignored. Use of this property is NOT
		// RECOMMENDED, as it is likely to be removed in a later
		// revision.
		allow_empty_value?: bool

		// Describes how the parameter value will be serialized depending
		// on the type of the parameter value. Default value for header
		// parameters is "simple".
		style?: string

		// When this is true, parameter values of type array or object
		// generate separate parameters for each value of the array or
		// key-value pair of the map. For other types of parameters this
		// property has no effect. When style is form, the default value
		// is true. For all other styles, the default value is false.
		explode?: bool

		// Determines whether the parameter value SHOULD allow reserved
		// characters, as defined by [RFC3986] :/?#[]@!$&'()*+,;= to be
		// included without percent-encoding. This property only applies
		// to parameters with an in value of query. The default value is
		// false.
		allow_reserved?: bool
		schema?:         #."meshapi.gateway.openapi.Schema"

		// Value
		//
		// `Value` represents a dynamically typed value which can be
		// either null, a number, a string, a boolean, a recursive struct
		// value, or a list of values. A producer of value is expected to
		// set one of these variants. Absence of any variant indicates an
		// error. The JSON representation for `Value` is JSON value.
		example?: bool | number | string | [...] | {
			...
		}

		// Examples of the parameter’s potential value. Each example
		// SHOULD contain a value in the correct format as specified in
		// the parameter encoding. The examples field is mutually
		// exclusive of the example field. Furthermore, if referencing a
		// schema that contains an example, the examples value SHALL
		// override the example provided by the schema.
		examples?: [string]: #."meshapi.gateway.openapi.Example"

		// A map containing the representations for the parameter. The key
		// is the media type and the value describes it. The map MUST
		// only contain one entry.
		content?: [string]: #."meshapi.gateway.openapi.MediaType"

		// extensions that start with "x-" such as "x-foo" used to
		// describe extra functionality that is not covered by standard
		// OpenAPI specification. See:
		// https://spec.openapis.org/oas/latest.html#specification-extensions
		extensions?: [string]: bool | number | string | [...] | {
			...
		}
	})

	// Reference
	//
	// Reference allows referencing other components in the OpenAPI
	// document, both internally and externally. For detailed
	// information on the Reference object, refer to the OpenAPI
	// Specification:
	// https://spec.openapis.org/oas/latest.html#reference-object
	#: "meshapi.gateway.openapi.Reference": close({
		// REQUIRED. The reference identifier. This MUST be in the form of
		// a URI. For proto messages, a fully qualified message name can
		// be used (relative links are allowed where proto file is
		// deduced). Example: ".google.protobuf.Timestamp"
		uri?: string

		// A short summary that, by default, SHOULD override that of the
		// referenced component. If the referenced object-type does not
		// allow a summary field, then this field has no effect.
		summary?: string

		// A description that, by default, SHOULD override that of the
		// referenced component. CommonMark syntax MAY be used for rich
		// text representation. If the referenced object-type does not
		// allow a description field, then this field has no effect.
		description?: string
	})

	// Request Body
	//
	// Describes a single request body. See:
	// https://spec.openapis.org/oas/latest.html#request-body-object
	#: "meshapi.gateway.openapi.RequestBody": close({
		ref?: #."meshapi.gateway.openapi.Reference"

		// A brief description of the request body. This could contain
		// examples of use. CommonMark syntax MAY be used for rich text
		// representation.
		description?: string

		// REQUIRED. The content of the request body. The key is a media
		// type or media type range and the value describes it. For
		// requests that match multiple keys, only the most specific key
		// is applicable. e.g. text/plain overrides text/*
		content?: [string]: #."meshapi.gateway.openapi.MediaType"

		// Determines if the request body is required in the request.
		// Defaults to false.
		required?: bool

		// extensions that start with "x-" such as "x-foo" used to
		// describe extra functionality that is not covered by standard
		// OpenAPI specification. See:
		// https://spec.openapis.org/oas/latest.html#specification-extensions
		extensions?: [string]: bool | number | string | [...] | {
			...
		}
	})

	// Response
	#: "meshapi.gateway.openapi.Response": close({
		ref?: #."meshapi.gateway.openapi.Reference"

		// A description which by default SHOULD override that of the
		// referenced component. CommonMark syntax MAY be used for rich
		// text representation. If the referenced object-type does not
		// allow a description field, then this field has no effect.
		description?: string

		// Maps a header name to its definition. [RFC7230] states header
		// names are case insensitive. If a response header is defined
		// with the name "Content-Type", it SHALL be ignored.
		headers?: [string]: #."meshapi.gateway.openapi.Header"

		// A map containing descriptions of potential response payloads.
		// The key is a media type or media type range and the value
		// describes it. For responses that match multiple keys, only the
		// most specific key is applicable. e.g. text/plain overrides
		// text/*
		content?: [string]: #."meshapi.gateway.openapi.MediaType"

		// A map of operations links that can be followed from the
		// response. The key of the map is a short name for the link,
		// following the naming constraints of the names for Component
		// Objects.
		links?: [string]: #."meshapi.gateway.openapi.Link"

		// extensions that start with "x-" such as "x-foo" used to
		// describe extra functionality that is not covered by standard
		// OpenAPI specification. See:
		// https://spec.openapis.org/oas/latest.html#specification-extensions
		extensions?: [string]: bool | number | string | [...] | {
			...
		}
	})

	// Schema
	//
	// Schema represents an OpenAPI v3.1 Schema object, providing a
	// structured definition for data types used in the API. For
	// detailed information on the Schema object, refer to the
	// OpenAPI Specification:
	// https://spec.openapis.org/oas/v3.1.0#schema-object
	#: "meshapi.gateway.openapi.Schema": close({
		discriminator?: #."meshapi.gateway.openapi.Discriminator"
		external_docs?: #."meshapi.gateway.openapi.ExternalDocumentation"

		// Extra can be used to add any other field in the schema. Since
		// OpenAPI v3.1 arbitrary fields can be used in the schema
		// objects. This field can be utilized to add those extra fields.
		// Some of the JSON schema validation properties or core
		// properties that are not captured as part of the gRPC REST
		// Gateway OpenAPI objects.
		extra?: [string]: bool | number | string | [...] | {
			...
		}

		// Ref is used to define an external reference to include in the
		// message. This could be a fully qualified proto message
		// reference and start with a '.', and that type must be
		// available in the proto files or their dependencies. If no
		// message is identified, the Ref will be used verbatim in the
		// output. For example: `ref: ".google.protobuf.Timestamp"`.
		// NOTE: This reference will only be honored when used in
		// top-level schemas in responses only.
		ref?:    string
		config?: #."meshapi.gateway.openapi.FieldConfiguration"

		// The "$schema" keyword is used to identify the schema dialect
		// and its associated URI for validation. See:
		// https://json-schema.org/draft/2020-12/json-schema-core#name-the-schema-keyword
		schema?: string

		// The title of the schema.
		title?: string

		// A regular expression pattern that the schema value should
		// match. See:
		// https://datatracker.ietf.org/doc/html/draft-bhutton-json-schema-validation-00#section-6.3.3
		pattern?: string

		// A list of property names that are required in this schema.
		required?: [...string]

		// An array of unique values for enum validation. See:
		// https://datatracker.ietf.org/doc/html/draft-bhutton-json-schema-validation-00#section-6.1.2
		enum?: [...string]

		// The value of "multipleOf" MUST be a number, strictly greater
		// than 0. A numeric instance is valid only if division by this
		// keyword's value results in an integer. See:
		// https://datatracker.ietf.org/doc/html/draft-bhutton-json-schema-validation-00#section-6.2.1
		multiple_of?: number

		// Maximum represents an inclusive upper limit for a numeric
		// instance. The value of MUST be a number, representing an
		// inclusive upper limit for a numeric instance. See:
		// https://datatracker.ietf.org/doc/html/draft-bhutton-json-schema-validation-00#section-6.2.2
		maximum?: number

		// See:
		// https://datatracker.ietf.org/doc/html/draft-bhutton-json-schema-validation-00#section-6.2.3
		exclusive_maximum?: number

		// minimum represents an inclusive lower limit for a numeric
		// instance. The value of MUST be a number, representing an
		// inclusive lower limit for a numeric instance. See:
		// https://datatracker.ietf.org/doc/html/draft-bhutton-json-schema-validation-00#section-6.2.4
		minimum?: number

		// See:
		// https://datatracker.ietf.org/doc/html/draft-bhutton-json-schema-validation-00#section-6.2.5
		exclusive_minimum?: number

		// A string instance is valid against this keyword if its length
		// is less than, or equal to, the value of this keyword. See:
		// https://datatracker.ietf.org/doc/html/draft-bhutton-json-schema-validation-00#section-6.3.1
		max_length?: string

		// A string instance is valid against this keyword if its length
		// is greater than, or equal to, the value of this keyword. See:
		// https://datatracker.ietf.org/doc/html/draft-bhutton-json-schema-validation-00#section-6.3.2
		min_length?: string

		// An array instance is valid against "maxItems" if its size is
		// less than, or equal to, the value of this keyword. See:
		// https://datatracker.ietf.org/doc/html/draft-bhutton-json-schema-validation-00#section-6.4.1
		max_items?: string

		// An array instance is valid against "minItems" if its size is
		// greater than, or equal to, the value of this keyword. See:
		// https://datatracker.ietf.org/doc/html/draft-bhutton-json-schema-validation-00#section-6.4.2
		min_items?: string

		// If set to true, all items must be unique.
		unique_items?:   bool
		max_properties?: string
		min_properties?: string

		// Schema Data Type
		//
		// Enum for the data type of a schema.
		types?: [..."UNKNOWN" | 0 | "ARRAY" | 1 | "BOOLEAN" | 2 | "INTEGER" | 3 | "NULL" | 4 | "NUMBER" | 5 | "OBJECT" | 6 | "STRING" | 7]

		// A description of the schema using CommonMark syntax.
		description?: string
		items?:       #."meshapi.gateway.openapi.Schema.Item"

		// The properties keyword specifies the schema for properties in
		// an object. Defining any property here for proto messages
		// merges them with the automatically generated ones.
		properties?: [string]: #."meshapi.gateway.openapi.Schema"
		additional_properties?: #."meshapi.gateway.openapi.Schema"

		// Value
		//
		// `Value` represents a dynamically typed value which can be
		// either null, a number, a string, a boolean, a recursive struct
		// value, or a list of values. A producer of value is expected to
		// set one of these variants. Absence of any variant indicates an
		// error. The JSON representation for `Value` is JSON value.
		default?: bool | number | string | [...] | {
			...
		}

		// The allOf keyword specifies that an instance must validate
		// against all the schemas defined in the array. See:
		// https://json-schema.org/draft/2020-12/json-schema-core#name-allof
		all_of?: [...#."meshapi.gateway.openapi.Schema"]

		// The anyOf keyword specifies that an instance must validate
		// against at least one of the schemas defined in the array. See:
		// https://json-schema.org/draft/2020-12/json-schema-core#name-anyof
		any_of?: [...#."meshapi.gateway.openapi.Schema"]

		// The oneOf keyword specifies that an instance must validate
		// against exactly one of the schemas defined in the array. See:
		// https://json-schema.org/draft/2020-12/json-schema-core#name-oneof
		one_of?: [...#."meshapi.gateway.openapi.Schema"]
		not?: #."meshapi.gateway.openapi.Schema"

		// The readOnly keyword specifies that a property is read-only.
		// See:
		// https://datatracker.ietf.org/doc/html/draft-bhutton-json-schema-validation-00#section-9.4
		read_only?: bool

		// The writeOnly keyword specifies that a property is write-only.
		// See:
		// https://datatracker.ietf.org/doc/html/draft-bhutton-json-schema-validation-00#section-9.4
		write_only?: bool

		// Examples of valid instances for the schema. See:
		// https://json-schema.org/draft/2020-12/json-schema-validation#section-9.5
		examples?: [...bool | number | string | [...] | {
			...
		}]

		// The format keyword specifies a predefined format for the schema
		// value. See:
		// https://json-schema.org/draft-06/json-schema-validation#rfc.section.8
		format?: string

		// The deprecated keyword specifies that the schema is deprecated.
		// See:
		// https://datatracker.ietf.org/doc/html/draft-bhutton-json-schema-validation-00#section-9.3
		deprecated?: bool
	})

	// Item
	//
	// Represents an item in a SchemaList, which can be a schema or
	// another SchemaList.
	#: "meshapi.gateway.openapi.Schema.Item": matchN(1, [{
		schema!: #."meshapi.gateway.openapi.Schema"
		...
	}, {
		list!: #."meshapi.gateway.openapi.Schema.SchemaList"
		...
	}]) & close({
		schema?: #."meshapi.gateway.openapi.Schema"
		list?:   #."meshapi.gateway.openapi.Schema.SchemaList"
	})

	// Schema List
	//
	// Represents a list of schemas for array validation or for object
	// properties.
	#: "meshapi.gateway.openapi.Schema.SchemaList": close({
		items?: [...#."meshapi.gateway.openapi.Schema"]
	})

	// Security Requirement
	//
	// Lists the required security schemes to execute this operation.
	// See:
	// https://spec.openapis.org/oas/v3.1.0#security-requirement-object
	#: "meshapi.gateway.openapi.SecurityRequirement": close({
		// Each name MUST correspond to a security scheme which is
		// declared in the Security Schemes under the Components Object.
		// If the security scheme is of type "oauth2" or "openIdConnect",
		// then the value is a list of scope names required for the
		// execution, and the list MAY be empty if authorization does not
		// require a specified scope. For other security scheme types,
		// the array MAY contain a list of role names which are required
		// for the execution, but are not otherwise defined or exchanged
		// in-band.
		name?: string
		scopes?: [...string]
	})

	// Security Scheme
	//
	// Defines a security scheme that can be used by the operations.
	// See:
	// https://spec.openapis.org/oas/latest.html#security-scheme-object
	#: "meshapi.gateway.openapi.SecurityScheme": close({
		ref?: #."meshapi.gateway.openapi.Reference"

		// REQUIRED. The type of the security scheme. Valid values are
		// "apiKey", "http", "mutualTLS", "oauth2", "openIdConnect".
		type?: string

		// A brief description of the request body. This could contain
		// examples of use. CommonMark syntax MAY be used for rich text
		// representation.
		description?: string

		// REQUIRED. The name of the header, query or cookie parameter to
		// be used.
		name?: string

		// REQUIRED. The location of the API key. Valid values are
		// "query", "header" or "cookie".
		in?: string

		// REQUIRED. The name of the HTTP Authorization scheme to be used
		// in the Authorization header as defined in [RFC7235]. The
		// values used SHOULD be registered in the IANA Authentication
		// Scheme registry.
		scheme?: string

		// A hint to the client to identify how the bearer token is
		// formatted. Bearer tokens are usually generated by an
		// authorization server, so this information is primarily for
		// documentation purposes.
		bearer_format?: string
		flows?:         #."meshapi.gateway.openapi.SecurityScheme.OAuthFlows"

		// REQUIRED. OpenId Connect URL to discover OAuth2 configuration
		// values. This MUST be in the form of a URL. The OpenID Connect
		// standard requires the use of TLS.
		open_id_connect_url?: string

		// extensions that start with "x-" such as "x-foo" used to
		// describe extra functionality that is not covered by standard
		// OpenAPI specification. See:
		// https://spec.openapis.org/oas/latest.html#specification-extensions
		extensions?: [string]: bool | number | string | [...] | {
			...
		}
	})

	// O Auth Flow
	//
	// Configuration details for a supported OAuth Flow See:
	// https://spec.openapis.org/oas/latest.html#oauth-flow-object
	#: "meshapi.gateway.openapi.SecurityScheme.OAuthFlow": close({
		authorization_url?: string
		token_url?:         string
		refresh_url?:       string
		scopes?: [string]: string

		// extensions that start with "x-" such as "x-foo" used to
		// describe extra functionality that is not covered by standard
		// OpenAPI specification. See:
		// https://spec.openapis.org/oas/latest.html#specification-extensions
		extensions?: [string]: bool | number | string | [...] | {
			...
		}
	})

	// O Auth Flows
	//
	// See:
	// https://spec.openapis.org/oas/latest.html#oauth-flows-object
	#: "meshapi.gateway.openapi.SecurityScheme.OAuthFlows": close({
		implicit?:           #."meshapi.gateway.openapi.SecurityScheme.OAuthFlow"
		password?:           #."meshapi.gateway.openapi.SecurityScheme.OAuthFlow"
		client_credentials?: #."meshapi.gateway.openapi.SecurityScheme.OAuthFlow"
		authorization_code?: #."meshapi.gateway.openapi.SecurityScheme.OAuthFlow"

		// extensions that start with "x-" such as "x-foo" used to
		// describe extra functionality that is not covered by standard
		// OpenAPI specification. See:
		// https://spec.openapis.org/oas/latest.html#specification-extensions
		extensions?: [string]: bool | number | string | [...] | {
			...
		}
	})

	// Server
	//
	// An object representing a Server. See:
	// https://spec.openapis.org/oas/v3.1.0#server-object
	#: "meshapi.gateway.openapi.Server": close({
		// REQUIRED. A URL to the target host. This URL supports Server
		// Variables and MAY be relative, to indicate that the host
		// location is relative to the location where the OpenAPI
		// document is being served. Variable substitutions will be made
		// when a variable is named in {brackets}.
		url?: string

		// An optional string describing the host designated by the URL.
		// CommonMark syntax MAY be used for rich text representation.
		description?: string

		// A map between a variable name and its value. The value is used
		// for substitution in the server’s URL template.
		variables?: [string]: #."meshapi.gateway.openapi.ServerVariable"

		// Extensions that start with "x-" such as "x-foo" used to
		// describe extra functionality that is not covered by standard
		// OpenAPI specification. See:
		// https://spec.openapis.org/oas/latest.html#specification-extensions
		extensions?: [string]: bool | number | string | [...] | {
			...
		}
	})

	// Server Variable
	//
	// An object representing a Server Variable for server URL
	// template substitution. See:
	// https://spec.openapis.org/oas/v3.1.0#server-variable-object
	#: "meshapi.gateway.openapi.ServerVariable": close({
		// An enumeration of string values to be used if the substitution
		// options are from a limited set. The array MUST NOT be empty.
		enum_values?: [...string]

		// REQUIRED. The default value to use for substitution, which
		// SHALL be sent if an alternate value is not supplied. Note this
		// behavior is different than the Schema Object’s treatment of
		// default values, because in those cases parameter values are
		// optional. If the enum is defined, the value MUST exist in the
		// enum’s values.
		default_value?: string

		// An optional description for the server variable. CommonMark
		// syntax MAY be used for rich text representation.
		description?: string

		// Extensions that start with "x-" such as "x-foo" used to
		// describe extra functionality that is not covered by standard
		// OpenAPI specification. See:
		// https://spec.openapis.org/oas/latest.html#specification-extensions
		extensions?: [string]: bool | number | string | [...] | {
			...
		}
	})

	// Tag
	//
	// Adds metadata to a single tag that is used by the Operation
	// Object. See: https://spec.openapis.org/oas/v3.1.0#tag-object
	#: "meshapi.gateway.openapi.Tag": close({
		// REQUIRED. The name of the tag.
		name?: string

		// A description for the tag. CommonMark syntax MAY be used for
		// rich text representation.
		description?:   string
		external_docs?: #."meshapi.gateway.openapi.ExternalDocumentation"

		// Extensions that start with "x-" such as "x-foo" used to
		// describe extra functionality that is not covered by standard
		// OpenAPI specification. See:
		// https://spec.openapis.org/oas/latest.html#specification-extensions
		extensions?: [string]: bool | number | string | [...] | {
			...
		}
	})
}

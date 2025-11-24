// Op File
//
// Defines an op
package mypackage

import (
	"regexp"
	"net"
)

#Opspec_io_0_1_7: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://opspec.io/0.1.7/op.yml.schema.json")
	null | bool | number | string | [...] | close({
		// Name of the op
		name!:        string
		description?: _#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/dir/properties/description"

		// Parameter of an op
		inputs?:  _#defs."/properties/inputs"
		outputs?: _#defs."/properties/inputs"

		// call
		//
		// A single node of the [call
		// graph](https://en.wikipedia.org/wiki/Call_graph)
		run?:     _#defs."/properties/run"
		version?: _#defs."/properties/opspec"

		// semVer
		//
		// Version of [opspec](https://opspec.io) used by the op
		opspec?: _#defs."/properties/opspec"
	})

	// Parameter of an op
	_#defs: "/properties/inputs": close({
		{[=~"[-_.a-zA-Z0-9]+"]: matchN(1, [{
			array!: _, ...
		}, {
			boolean!: _, ...
		}, {
			dir!: _, ...
		}, {
			file!: _, ...
		}, {
			number!: _, ...
		}, {
			object!: _, ...
		}, {
			socket!: _, ...
		}, {
			string!: _, ...
		}]) & {
			// arrayParam
			//
			// Array parameter of an op
			array?: close({
				description?: _#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/dir/properties/description", default?: [...]

				// If the array is secret
				isSecret?: bool

				// arrayConstraints
				constraints?: _#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/array/properties/constraints"
			})

			// booleanParam
			//
			// Boolean parameter of an op
			boolean?: close({
				description?: _#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/dir/properties/description"

				// Default value
				default?: bool
			})

			// dirParam
			//
			// Directory parameter of an op
			dir?: close({
				// markdown
				//
				// Markdown in [v0.28 CommonMark
				// syntax](http://spec.commonmark.org/0.28/) including GFM table
				// extension
				description?: _#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/dir/properties/description"

				// Default value; an absolute path rooted at dir containing op.yml
				// or, a relative path interpreted from where the op is started
				default?: string

				// If the directory is secret
				isSecret?: bool
			})

			// fileParam
			//
			// File parameter of an op
			file?: close({
				description?: _#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/dir/properties/description"

				// Default value; an absolute path rooted at dir containing op.yml
				// or, a relative path interpreted from where the op is started
				default?: string

				// If the file is secret
				isSecret?: bool
			})

			// numberParam
			//
			// Number parameter of an op
			"number"?: close({
				description?: _#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/dir/properties/description", default?: number

				// If the number is secret
				isSecret?: bool

				// numberConstraints
				constraints?: _#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/number/properties/constraints"
			})

			// objectParam
			//
			// Object parameter of an op
			object?: close({
				description?: _#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/dir/properties/description", default?: {
						...
				}

				// If the object is secret
				isSecret?: bool

				// objectConstraints
				constraints?: _#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/object/properties/constraints"
			})

			// socketParam
			//
			// Socket parameter of an op
			socket?: close({
				description?: _#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/dir/properties/description"

				// If the socket is secret
				isSecret?: bool
			})

			// stringParam
			//
			// String parameter of an op
			"string"?: close({
				description?: _#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/dir/properties/description", default?: string

				// If the string is secret
				isSecret?: bool

				// stringConstraints
				constraints?: _#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/string/properties/constraints"
			})
			...
		}}
	})

	// arrayConstraints
	_#defs: "/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/array/properties/constraints": close({
		additionalItems?: _#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/object/properties/constraints/properties/properties/additionalProperties"

		// JSON Schema [items
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-01#section-6.9)
		items?: matchN(>=1, [_#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/object/properties/constraints/properties/properties/additionalProperties", null | bool | number | string | [..._#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/object/properties/constraints/properties/properties/additionalProperties"] | {
			...
		}])

		// JSON Schema [maxItems
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-5.10)
		maxItems?: int & >=0

		// JSON Schema [minItems
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-5.11)
		minItems?: int & >=0

		// JSON Schema [uniqueItems
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-01#section-6.13)
		uniqueItems?: bool
	})

	// markdown
	//
	// Markdown in [v0.28 CommonMark
	// syntax](http://spec.commonmark.org/0.28/) including GFM table
	// extension
	_#defs: "/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/dir/properties/description": string

	// numberConstraints
	_#defs: "/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/number/properties/constraints": close({
		// JSON Schema [allOf
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-5.22)
		allOf?: [..._#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/number/properties/constraints"]

		// JSON Schema [anyOf
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-5.23)
		anyOf?: [..._#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/number/properties/constraints"]

		// JSON Schema [enum
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-5.20)
		enum?: [...number]
		format?: "integer"

		// JSON Schema [maximum
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-5.2)
		maximum?: number

		// JSON Schema [minimum
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-5.4)
		minimum?: number

		// JSON Schema [multipleOf
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-5.1)
		multipleOf?: number
		not?:        _#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/number/properties/constraints"

		// JSON Schema [oneOf
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-5.24)
		oneOf?: [..._#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/number/properties/constraints"]
	})

	// objectConstraints
	_#defs: "/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/object/properties/constraints": close({
		// JSON Schema [additionalProperties
		// keyword](https://tools.ietf.org/html/draft-handrews-json-schema-validation-00#section-6.5.6)
		additionalProperties?: matchN(1, [bool, _#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/object/properties/constraints/properties/properties/additionalProperties"])

		// JSON Schema [allOf
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-5.22)
		allOf?: [..._#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/object/properties/constraints"]

		// JSON Schema [anyOf
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-5.23)
		anyOf?: [..._#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/object/properties/constraints"]

		// JSON Schema [dependencies
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-5.19)
		dependencies?: matchN(1, [_#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/object/properties/constraints/properties/properties/additionalProperties", null | bool | number | string | [...string] | {
			...
		}])

		// JSON Schema [enum
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-5.20)
		enum?: [...null | {
			...
		}]

		// JSON Schema [maxProperties
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-5.13)
		maxProperties?: int & >=0

		// JSON Schema [minProperties
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-5.14)
		minProperties?: int & >=0
		not?:           _#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/object/properties/constraints"

		// JSON Schema [oneOf
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-5.24)
		oneOf?: [..._#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/object/properties/constraints"]

		// JSON Schema [properties
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-5.16)
		properties?: [string]: _#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/object/properties/constraints/properties/properties/additionalProperties"

		// JSON Schema [patternProperties
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-5.17)
		patternProperties?: [string]: _#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/object/properties/constraints/properties/properties/additionalProperties"

		// JSON Schema [required
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-5.15)
		required?: [...string]
	})

	// typeConstraints
	//
	// Parameter constraints
	_#defs: "/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/object/properties/constraints/properties/properties/additionalProperties": matchN(>=1, [null | bool | number | string | [...] | {
		// JSON Schema
		// [description](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-6.1)
		description?: string

		// JSON Schema
		// [title](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-6.1)
		title?: string

		// JSON Schema
		// [type](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-5.21)
		type?: string | [...]

		// JSON Schema
		// [writeOnly](https://tools.ietf.org/html/draft-handrews-json-schema-validation-00#section-10.3)
		writeOnly?: bool
		...
	}, _#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/array/properties/constraints", _#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/number/properties/constraints", _#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/object/properties/constraints", _#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/string/properties/constraints"])

	// stringConstraints
	_#defs: "/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/string/properties/constraints": close({
		// JSON Schema [allOf
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-5.22)
		allOf?: [..._#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/string/properties/constraints"]

		// JSON Schema [anyOf
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-5.23)
		anyOf?: [..._#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/string/properties/constraints"]

		// JSON Schema [enum
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-5.20)
		enum?: [...string]

		// Superset of JSON Schema [format
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-7)
		format?: matchN(1, ["date-time", "docker-image-ref", "email", "hostname", "ipv4", "ipv6", "uri", "semver"])

		// JSON Schema [maxLength
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-5.6)
		maxLength?: int & >=1

		// JSON Schema [minLength
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-5.7)
		minLength?: int & >=0
		not?:       _#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/string/properties/constraints"

		// JSON Schema [oneOf
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-5.24)
		oneOf?: [..._#defs."/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/properties/string/properties/constraints"]

		// JSON Schema [pattern
		// keyword](https://tools.ietf.org/html/draft-wright-json-schema-validation-00#section-5.8)
		pattern?: regexp.Valid
	})

	// semVer
	//
	// Version of [opspec](https://opspec.io) used by the op
	_#defs: "/properties/opspec": =~"^([0-9]+)\\.([0-9]+)\\.([0-9]+)(?:(-[0-9A-Za-z-]+(?:\\.[0-9A-Za-z-]+)*))?(?:\\+[0-9A-Za-z-\\-\\.]+)?$"

	// call
	//
	// A single node of the [call
	// graph](https://en.wikipedia.org/wiki/Call_graph)
	_#defs: "/properties/run": matchN(1, [null | bool | number | string | [...] | {
		container!: _
		...
	}, null | bool | number | string | [...] | {
		op!: _
		...
	}, null | bool | number | string | [...] | {
		parallel!: _
		...
	}, null | bool | number | string | [...] | {
		parallelLoop!: _
		...
	}, null | bool | number | string | [...] | {
		serial!: _
		...
	}, null | bool | number | string | [...] | {
		serialLoop!: _
		...
	}]) & (null | bool | number | string | [...] | close({
		// containerCall
		container?: close({
			// Command run by a container; overrides any set at the image
			// level
			cmd?: [..._#defs."/properties/run/properties/op/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/oneOf/1"]

			// Directories in the container
			dirs?: close({
				{[=~"^([a-zA-Z]:)?[-_.\\/a-zA-Z0-9]+$"]: matchN(1, [null, _#defs."/properties/run/properties/op/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/oneOf/1"])}
			})

			// Environment variables in the container
			envVars?: matchN(1, [close({
				{[=~"^[^=]+$"]: matchN(1, [null, _#defs."/properties/run/properties/container/properties/name"])}
			}), =~"^\\$\\(.+\\)$"])

			// Files in the container
			files?: close({
				{[=~"^([a-zA-Z]:)?[-_.\\/a-zA-Z0-9]+$"]: matchN(1, [null, _#defs."/properties/run/properties/container/properties/name"])}
			})
			image!: close({
				ref!:       _#defs."/properties/run/properties/op/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/oneOf/1"
				pullCreds?: _#defs."/properties/run/properties/op/properties/pullCreds"
			})

			// Name the container can be referenced by from other containers
			name?: _#defs."/properties/run/properties/container/properties/name"

			// Ports bound from the container to the host
			ports?: close({
				{[=~"[0-9]+(-[0-9]+)?(tcp|udp)?"]: number | =~"[0-9]+(-[0-9]+)?"}
			})
			sockets?: close({
				{[=~"[:a-zA-Z0-9]+"]: string}
			})

			// Working directory path (overrides any defined by image)
			workDir?: string
		})

		// If any predicate evaluates to false, the call will be skipped.
		if?: [..._#defs."/properties/run/properties/if/items"]
		op?: close({
			// Initializes INPUT_NAME from VALUE in format 'INPUT_NAME:
			// VALUE'. If VALUE is null, it MUST be assumed VALUE ==
			// $(INPUT_NAME)
			inputs?: close({
				{[=~"[-_.a-zA-Z0-9]+"]: matchN(1, [null, _#defs."/properties/run/properties/op/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/oneOf/1"])}
			})

			// Initializes NAME from OUTPUT_NAME in format 'NAME:
			// OUTPUT_NAME'. If OUTPUT_NAME is null, it MUST be assumed NAME
			// == OUTPUT_NAME
			outputs?: close({
				{[=~"[-_.a-zA-Z0-9]+"]: null | string}
			})

			// Credentials used during authentication with the source of an
			// image or op
			pullCreds?: _#defs."/properties/run/properties/op/properties/pullCreds"

			// Reference to an op
			ref!: net.URL
		})

		// parallelCall
		parallel?: [..._#defs."/properties/run"]

		// Loop in which all iterations are called simultaneously.
		parallelLoop?: close({
			range!: _#defs."/properties/run/properties/serialLoop/properties/range"
			run!:   _#defs."/properties/run"
			vars?:  _#defs."/properties/run/properties/serialLoop/properties/vars"
		})

		// serialCall
		serial?: [..._#defs."/properties/run"]

		// Loop in which each iteration gets called sequentially.
		serialLoop?: matchN(1, [{
			range!: _
			run!:   _
			...
		}, {
			until!: _
			run!:   _
			...
		}]) & close({
			// Range of the loop, i.e. the value to loop over
			range?: _#defs."/properties/run/properties/serialLoop/properties/range"
			run?:   _#defs."/properties/run"

			// Exit condition of the loop; evaluated before each iteration.
			until?: [..._#defs."/properties/run/properties/if/items"]

			// Variables added to scope on each iteration
			vars?: _#defs."/properties/run/properties/serialLoop/properties/vars"
		})
	}))

	// Name the container can be referenced by from other containers
	_#defs: "/properties/run/properties/container/properties/name": bool | number | string | [...] | {
		...
	}

	// Condition which evaluates to true or false
	_#defs: "/properties/run/properties/if/items": matchN(1, [{
		eq!: _
		...
	}, {
		exists!: _
		...
	}, {
		ne!: _
		...
	}, {
		notExists!: _
		...
	}]) & {
		// True if all items are equal
		eq?: [..._#defs."/properties/run/properties/op/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/oneOf/1"]

		// True if value exists w/ reference
		exists?: =~"^\\$\\(.+\\)$"

		// True if any items aren't equal
		ne?: [..._#defs."/properties/run/properties/op/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/oneOf/1"]

		// True if no value exists w/ reference
		notExists?: =~"^\\$\\(.+\\)$"
		...
	}

	// Expression which evaluates to a value
	_#defs: "/properties/run/properties/op/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/oneOf/1": bool | number | string | [...] | {
		...
	}

	// Credentials used during authentication with the source of an
	// image or op
	_#defs: "/properties/run/properties/op/properties/pullCreds": close({
		username!: _#defs."/properties/run/properties/op/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/oneOf/1"
		password!: _#defs."/properties/run/properties/op/properties/inputs/patternProperties/[-_.a-zA-Z0-9]+/oneOf/1"
	})

	// Range of the loop, i.e. the value to loop over
	_#defs: "/properties/run/properties/serialLoop/properties/range": string | [...] | {
		...
	}

	// Variables added to scope on each iteration
	_#defs: "/properties/run/properties/serialLoop/properties/vars": close({
		index?: _#defs."/properties/run/properties/serialLoop/properties/vars/properties/key"

		// Variable each iterations associated key will be made available
		// through
		key?:   _#defs."/properties/run/properties/serialLoop/properties/vars/properties/key"
		value?: _#defs."/properties/run/properties/serialLoop/properties/vars/properties/key"
	})

	// Variable each iterations associated key will be made available
	// through
	_#defs: "/properties/run/properties/serialLoop/properties/vars/properties/key": =~"^[-_.a-zA-Z0-9]+$"
}

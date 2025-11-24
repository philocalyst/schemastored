package mypackage

import (
	"list"
	"strings"
	"struct"
	"regexp"
)

#Metaschema_draft_07_unofficial_strict: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	#."root-entity"

	// Additional sub-properties of the current property or definition
	// or whether to allow them
	// https://json-schema.org/understanding-json-schema/reference/object.html?highlight=required#additional-properties
	#: "additional-properties-property": matchN(1, [false, #entity])

	// A requirement to match all sub-schemas of the current property
	// or definition
	// https://json-schema.org/understanding-json-schema/reference/combining.html?highlight=anyof#allof
	#: "all-of-property": list.UniqueItems() & [_, _, ...] & [...#."sub-schema-entity"]

	// A requirement to match at least one sub-schema of the current
	// property or definition
	// https://json-schema.org/understanding-json-schema/reference/combining.html?highlight=anyof#anyof
	#: "any-of-property": list.UniqueItems() & [_, _, ...] & [...#."sub-schema-entity"]

	#: "array-type-requirement": null | bool | number | string | [...] | {
		type?: "array"
		...
	}

	// A comment of the current property or definition
	// https://json-schema.org/understanding-json-schema/reference/generic.html#id3
	#: "comment-property": strings.MinRunes(1)

	// A mapping from sub-property name to conditions of the current
	// property or definition
	// https://json-schema.org/understanding-json-schema/reference/conditionals.html?highlight=condition#if-then-else
	#: "condition-entity": struct.MinFields(1) & {
		$comment?:             #."comment-property"
		$ref?:                 #."ref-property"
		type?:                 #."type-property"
		minimum?:              #."minimum-property"
		maximum?:              #."maximum-property"
		exclusiveMinimum?:     #."exclusive-minimum-property"
		exclusiveMaximum?:     #."exclusive-maximum-property"
		multipleOf?:           #."multiple-of-property"
		minLength?:            #."min-length-property"
		maxLength?:            #."max-length-property"
		pattern?:              #."pattern-property"
		format?:               #."format-property"
		enum?:                 #."enum-property"
		items?:                #."condition-entity"
		minItems?:             #."min-items-property"
		maxItems?:             #."max-items-property"
		uniqueItems?:          #."unique-items-property"
		required?:             #."required-property"
		properties?:           #."properties-property"
		patternProperties?:    #."pattern-properties-property"
		additionalProperties?: #."additional-properties-property"
		minProperties?:        #."min-properties-property"
		maxProperties?:        #."max-properties-property"
		const?:                #."const-property"
		default?:              #."default-property"
		...
	}

	// A constant of the current property or definition
	// https://json-schema.org/understanding-json-schema/reference/generic.html?highlight=const#constant-values
	#: "const-property": #."simple-type"

	// A default of the current property or definition
	// https://json-schema.org/understanding-json-schema/reference/generic.html?highlight=default#annotations
	#: "default-property": #."simple-type"

	// A description of the current property or definition
	// https://json-schema.org/understanding-json-schema/reference/generic.html?highlight=title#annotations
	#: "description-property": matchN(0, [#."space-string"]) & (strings.MinRunes(1) & =~"\\nhttps?://.")

	// A conditional else branch of the current property or definition
	// https://json-schema.org/understanding-json-schema/reference/conditionals.html?highlight=condition#if-then-else
	#: "else-property": #requirements & {
		...
	}

	#: "entity-dependencies": null | bool | number | string | [...] | {
		$ref?: _
		if $ref != _|_ {
			null | bool | number | string | [...] | {
				...
			}
		}
		minimum?: _
		if minimum != _|_ {
			#."numeric-type-requirement"
		}
		maximum?: _
		if maximum != _|_ {
			#."numeric-type-requirement"
		}
		exclusiveMinimum?: _
		if exclusiveMinimum != _|_ {
			#."numeric-type-requirement"
		}
		exclusiveMaximum?: _
		if exclusiveMaximum != _|_ {
			#."numeric-type-requirement"
		}
		multipleOf?: _
		if multipleOf != _|_ {
			#."numeric-type-requirement"
		}
		minLength?: _
		if minLength != _|_ {
			#."string-type-requirement"
		}
		maxLength?: _
		if maxLength != _|_ {
			#."string-type-requirement"
		}
		pattern?: _
		if pattern != _|_ {
			#."string-type-requirement"
		}
		format?: _
		if format != _|_ {
			#."string-type-requirement"
		}
		enum?: _
		if enum != _|_ {
			#."simple-type-requirement"
		}
		items?: _
		if items != _|_ {
			#."array-type-requirement"
		}
		minItems?: _
		if minItems != _|_ {
			#."array-type-requirement"
		}
		maxItems?: _
		if maxItems != _|_ {
			#."array-type-requirement"
		}
		uniqueItems?: _
		if uniqueItems != _|_ {
			#."array-type-requirement"
		}
		required?: _
		if required != _|_ {
			#."object-type-requirement"
		}
		properties?: _
		if properties != _|_ {
			#."object-type-requirement"
		}
		patternProperties?: _
		if patternProperties != _|_ {
			#."object-type-requirement"
		}
		additionalProperties?: _
		if additionalProperties != _|_ {
			#."object-type-requirement"
		}
		minProperties?: _
		if minProperties != _|_ {
			#."object-type-requirement"
		}
		maxProperties?: _
		if maxProperties != _|_ {
			#."object-type-requirement"
		}
		if?: _
		if if != _|_ {
			then!: _
		}
		then?: _
		if then != _|_ {
			if!: _
		}
		else?: _
		if else != _|_ {
			if!:   _
			then!: _
		}
		{}
		...
	}

	#: "entity-requirements-and-dependencies": #."entity-dependencies" & (null | bool | number | string | [...] | {
		title!:       _
		description!: _
		type!:        _
		...
	})

	// Valid values of the current property or definition
	// https://json-schema.org/understanding-json-schema/reference/generic.html?highlight=enum#enumerated-values
	#: "enum-property": list.UniqueItems() & [_, ...] & [...#."simple-type"]

	// Examples of the current property or definition
	// https://json-schema.org/understanding-json-schema/reference/generic.html?highlight=default#annotations
	#: "examples-property": list.UniqueItems() & [...#."simple-type"]

	// An exclusive maximum of the current property or definition
	// https://json-schema.org/understanding-json-schema/reference/numeric.html?highlight=minimum#range
	#: "exclusive-maximum-property": number

	// An exclusive minimum of the current property or definition
	// https://json-schema.org/understanding-json-schema/reference/numeric.html?highlight=minimum#range
	#: "exclusive-minimum-property": number

	// A format of the current property or definition
	// https://json-schema.org/draft/2020-12/draft-bhutton-json-schema-validation-00#rfc.section.7.2.1
	#: "format-property": "date" | "time" | "date-time" | "duration" | "regex" | "email" | "idn-email" | "hostname" | "idn-hostname" | "ipv4" | "ipv6" | "json-pointer" | "relative-json-pointer" | "uri" | "uri-reference" | "uri-template" | "uuid"

	// A conditional header of the current property or definition
	// https://json-schema.org/understanding-json-schema/reference/conditionals.html?highlight=condition#if-then-else
	#: "if-property": {
		// A mapping from sub-property names to conditions of the current
		// property or definition
		// https://json-schema.org/understanding-json-schema/reference/conditionals.html?highlight=condition#if-then-else
		properties!: struct.MinFields(1) & {
			{[=~"."]: #."condition-entity"}
			...
		}
		...
	}

	// Items of the current property or definition
	// https://json-schema.org/understanding-json-schema/reference/array.html?highlight=items#items
	#: "items-property": #."sub-schema-entity"

	// A maximum item count of the current property or definition
	// https://json-schema.org/understanding-json-schema/reference/array.html?highlight=items#length
	#: "max-items-property": int & >0

	// A maximum length of the current property or definition
	// https://json-schema.org/understanding-json-schema/reference/string.html?highlight=minlength#length
	#: "max-length-property": int & >=0

	// A maximum count of sub-properties of the current property or
	// definition
	// https://json-schema.org/understanding-json-schema/reference/object.html?highlight=required#size
	#: "max-properties-property": int & >=1

	// A maximum of the current property or definition
	// https://json-schema.org/understanding-json-schema/reference/numeric.html?highlight=minimum#range
	#: "maximum-property": number

	// A minimum item count of the current property or definition
	// https://json-schema.org/understanding-json-schema/reference/array.html?highlight=items#length
	#: "min-items-property": int & >0

	// A minimum length of the current property or definition
	// https://json-schema.org/understanding-json-schema/reference/string.html?highlight=minlength#length
	#: "min-length-property": int & >=0

	// A minimum count of sub-properties of the current property or
	// definition
	// https://json-schema.org/understanding-json-schema/reference/object.html?highlight=required#size
	#: "min-properties-property": int & >=1

	// A minimum of the current property or definition
	// https://json-schema.org/understanding-json-schema/reference/numeric.html?highlight=minimum#range
	#: "minimum-property": number

	// A multiple of the current property or definition
	// https://json-schema.org/understanding-json-schema/reference/numeric.html?highlight=minimum#multiples
	#: "multiple-of-property": >0

	// A sub-schema should not match of the current property or
	// definition
	// https://json-schema.org/understanding-json-schema/reference/combining.html?highlight=anyof#not
	#: "not-property": #."sub-schema-entity" & (null | bool | number | string | [...] | struct.MinFields(1))

	#: "numeric-type-requirement": matchN(1, [null | bool | number | string | [...] | {
		type?: "integer"
		...
	}, null | bool | number | string | [...] | {
		type?: "number"
		...
	}])

	#: "object-type-requirement": null | bool | number | string | [...] | {
		type?: "object"
		...
	}

	// A requirement to match at one sub-schema of the current
	// property or definition
	// https://json-schema.org/understanding-json-schema/reference/combining.html?highlight=anyof#oneof
	#: "one-of-property": list.UniqueItems() & [_, _, ...] & [...#."sub-schema-entity"]

	// Pattern sub-properties of the current property or definition
	// https://json-schema.org/understanding-json-schema/reference/object.html?highlight=required#pattern-properties
	#: "pattern-properties-property": {
		// A pattern sub-property of the current property or definition
		// https://json-schema.org/understanding-json-schema/reference/object.html?highlight=required#pattern-properties
		"."?: #entity

		{[=~"." & !~"^(\\.)$"]: #entity}
		...
	}

	// A pattern of the current property or definition
	// https://json-schema.org/understanding-json-schema/reference/string.html?highlight=minlength#regular-expressions
	#: "pattern-property": regexp.Valid

	// Sub-properties of the current property or definition
	// https://json-schema.org/understanding-json-schema/reference/object.html?highlight=properties#properties
	#: "properties-property": {
		{[=~"."]: #entity}
		...
	}

	// A reference of the current property or definition
	// https://json-schema.org/understanding-json-schema/structuring.html#ref
	#: "ref-property": strings.MinRunes(1) & =~"^#/definitions/."

	// Required sub-properties of the current property or definition
	// https://json-schema.org/understanding-json-schema/reference/object.html?highlight=required#required-properties
	#: "required-property": list.UniqueItems() & [_, ...] & [...strings.MinRunes(1)]

	// A mapping from sub-property name to requirements of the current
	// property or definition
	// https://json-schema.org/understanding-json-schema/reference/conditionals.html?highlight=condition#if-then-else
	#: "requirement-entity": {
		$comment?:             #."comment-property"
		$ref?:                 #."ref-property"
		title?:                #."title-property"
		description?:          #."description-property"
		type?:                 #."type-property"
		minimum?:              #."minimum-property"
		maximum?:              #."maximum-property"
		exclusiveMinimum?:     #."exclusive-minimum-property"
		exclusiveMaximum?:     #."exclusive-maximum-property"
		multipleOf?:           #."multiple-of-property"
		minLength?:            #."min-length-property"
		maxLength?:            #."max-length-property"
		pattern?:              #."pattern-property"
		format?:               #."format-property"
		enum?:                 #."enum-property"
		items?:                #."requirement-entity"
		minItems?:             #."min-items-property"
		maxItems?:             #."max-items-property"
		uniqueItems?:          #."unique-items-property"
		required?:             #."required-property"
		properties?:           #."properties-property"
		patternProperties?:    #."pattern-properties-property"
		additionalProperties?: #."additional-properties-property"
		minProperties?:        #."min-properties-property"
		maxProperties?:        #."max-properties-property"
		default?:              #."default-property"
		examples?:             #."examples-property"
		...
	}

	#: "root-entity": #."entity-requirements-and-dependencies" & {
		// A schema used to validate this JSON schema
		$schema?: strings.MinRunes(1)

		// An id of the current property or definition
		// https://json-schema.org/learn/getting-started-step-by-step#create-a-schema-definition
		$id?: matchN(0, [#."space-string"]) & strings.MinRunes(1)
		$comment?: #."comment-property"
		$ref?:     #."ref-property"

		// Definitions
		$defs?: [string]: #."sub-schema-entity"

		// Definitions
		definitions?: [string]: #."sub-schema-entity"
		title?:                #."title-property"
		description?:          #."description-property"
		type?:                 #."type-property"
		minimum?:              #."minimum-property"
		maximum?:              #."maximum-property"
		exclusiveMinimum?:     #."exclusive-minimum-property"
		exclusiveMaximum?:     #."exclusive-maximum-property"
		multipleOf?:           #."multiple-of-property"
		minLength?:            #."min-length-property"
		maxLength?:            #."max-length-property"
		pattern?:              #."pattern-property"
		format?:               #."format-property"
		enum?:                 #."enum-property"
		items?:                #."items-property"
		minItems?:             #."min-items-property"
		maxItems?:             #."max-items-property"
		uniqueItems?:          #."unique-items-property"
		required?:             #."required-property"
		properties?:           #."properties-property"
		patternProperties?:    #."pattern-properties-property"
		additionalProperties?: #."additional-properties-property"
		minProperties?:        #."min-properties-property"
		maxProperties?:        #."max-properties-property"
		const?:                #."const-property"
		default?:              #."default-property"
		examples?:             #."examples-property"
		not?:                  #."not-property"
		anyOf?:                #."any-of-property"
		oneOf?:                #."one-of-property"
		allOf?:                #."all-of-property"
		if?:                   #."if-property"
		then?:                 #."then-property"
		else?:                 #."else-property"
		...
	}

	#: "simple-type": null | bool | int | string

	#: "simple-type-requirement": null | bool | number | string | [...] | {
		type?: "boolean" | "integer" | "null" | "number" | "string"
		...
	}

	#: "space-string": null | bool | number | =~"^\\s+$|\\s{2,}" | [...] | {
		...
	}

	#: "string-type-requirement": null | bool | number | string | [...] | {
		type?: "string"
		...
	}

	#: "sub-schema-entity": #."entity-dependencies" & (struct.MinFields(1) & {
		$comment?:             #."comment-property"
		$ref?:                 #."ref-property"
		description?:          string
		id?:                   string
		type?:                 #."type-property"
		minimum?:              #."minimum-property"
		maximum?:              #."maximum-property"
		exclusiveMinimum?:     #."exclusive-minimum-property"
		exclusiveMaximum?:     #."exclusive-maximum-property"
		multipleOf?:           #."multiple-of-property"
		minLength?:            #."min-length-property"
		maxLength?:            #."max-length-property"
		pattern?:              #."pattern-property"
		enum?:                 #."enum-property"
		items?:                #."items-property"
		minItems?:             #."min-items-property"
		maxItems?:             #."max-items-property"
		uniqueItems?:          #."unique-items-property"
		required?:             #."required-property"
		properties?:           #."properties-property"
		patternProperties?:    #."pattern-properties-property"
		additionalProperties?: #."additional-properties-property"
		minProperties?:        #."min-properties-property"
		maxProperties?:        #."max-properties-property"
		const?:                #."const-property"
		default?:              #."default-property"
		examples?:             #."examples-property"
		not?:                  #."not-property"
		anyOf?:                #."any-of-property"
		oneOf?:                #."one-of-property"
		allOf?:                #."all-of-property"
		if?:                   #."if-property"
		then?:                 #."then-property"
		else?:                 #."else-property"
		...
	})

	// A conditional branch of the current property or definition
	// https://json-schema.org/understanding-json-schema/reference/conditionals.html?highlight=condition#if-then-else
	#: "then-property": #requirements & {
		...
	}

	// A title of the current property or definition
	// https://json-schema.org/understanding-json-schema/reference/generic.html?highlight=title#annotations
	#: "title-property": matchN(0, [#."space-string"]) & strings.MinRunes(1)

	// A type of the current property or definition
	// https://json-schema.org/understanding-json-schema/reference/type.html
	#: "type-property": "number" | "integer" | "null" | "array" | "object" | "boolean" | "string"

	// Whether items of the current property or definition should be
	// unique
	// https://json-schema.org/understanding-json-schema/reference/array.html?highlight=items#uniqueness
	#: "unique-items-property": bool

	#entity: #."entity-requirements-and-dependencies" & {
		$comment?:             #."comment-property"
		$ref?:                 #."ref-property"
		title?:                #."title-property"
		description?:          #."description-property"
		type?:                 #."type-property"
		minimum?:              #."minimum-property"
		maximum?:              #."maximum-property"
		exclusiveMinimum?:     #."exclusive-minimum-property"
		exclusiveMaximum?:     #."exclusive-maximum-property"
		multipleOf?:           #."multiple-of-property"
		minLength?:            #."min-length-property"
		maxLength?:            #."max-length-property"
		pattern?:              #."pattern-property"
		format?:               #."format-property"
		enum?:                 #."enum-property"
		items?:                #."items-property"
		minItems?:             #."min-items-property"
		maxItems?:             #."max-items-property"
		uniqueItems?:          #."unique-items-property"
		required?:             #."required-property"
		properties?:           #."properties-property"
		patternProperties?:    #."pattern-properties-property"
		additionalProperties?: #."additional-properties-property"
		minProperties?:        #."min-properties-property"
		maxProperties?:        #."max-properties-property"
		const?:                #."const-property"
		default?:              #."default-property"
		examples?:             #."examples-property"
		not?:                  #."not-property"
		anyOf?:                #."any-of-property"
		oneOf?:                #."one-of-property"
		allOf?:                #."all-of-property"
		if?:                   #."if-property"
		then?:                 #."then-property"
		else?:                 #."else-property"
		...
	}

	#requirements: null | bool | number | string | [...] | {
		// A mapping from sub-property names to requirements of the
		// current property or definition
		// https://json-schema.org/understanding-json-schema/reference/conditionals.html?highlight=condition#if-then-else
		properties!: struct.MinFields(1) & {
			{[=~"."]: #."requirement-entity"}
			...
		}
		additionalProperties?: #."additional-properties-property"
		minProperties?:        #."min-properties-property"
		maxProperties?:        #."max-properties-property"
		...
	}
}

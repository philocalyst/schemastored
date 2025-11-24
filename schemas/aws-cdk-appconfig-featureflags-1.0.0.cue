package mypackage

import (
	"struct"
	"strings"
	"time"
	"list"
)

#Aws_cdk_appconfig_featureflags_1_0_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/aws-cdk-appconfig-featureflags-1.0.0.json")
	#flagSetDefinition

	#arrayConstraints: close({
		type!:     "array"
		required?: bool
		elements?: #elementConstraints
	})

	#attributeDefinition: close({
		description?: #customerDefinedDescription
		constraints!: matchN(1, [#numberConstraints, #stringConstraints, #arrayConstraints, #boolConstraints])
	})

	#attributeDefinitions: struct.MaxFields(25) & close({
		{[=~"^[^\\n]{1,64}$"]: #attributeDefinition}
	})

	#attributeValue: matchN(1, [strings.MaxRunes(1024), number, bool, [...matchN(1, [strings.MaxRunes(1024), number])]])

	#boolConstraints: close({
		type!:     "boolean"
		required?: bool
	})

	#customerDefinedDescription: strings.MaxRunes(1024)

	#customerDefinedName: =~"^[^\\n]{1,64}$"

	#elementConstraints: matchN(1, [#numberConstraints, #stringConstraints])

	#flagDefinition: close({
		name?:         #customerDefinedName
		description?:  #customerDefinedDescription
		"_createdAt"?: string
		"_updatedAt"?: string
		"_deprecation"?: close({
			status?: "planned"
			date?:   time.Format("2006-01-02")
		})
		attributes!: #attributeDefinitions
	})

	#flagDefinitions: struct.MaxFields(25) & close({
		{[=~"^[^\\n]{1,64}$"]: #flagDefinition}
	})

	#flagSchemaVersions: "1"

	#flagSetDefinition: close({
		version!: #flagSchemaVersions
		flags!:   #flagDefinitions
		values!:  #flagValues
	})

	#flagValue: close({
		enabled!:      bool
		"_createdAt"?: string
		"_updatedAt"?: string
		"_variants"!: list.UniqueItems() & list.MaxItems(32) & [...#variant]
	})

	#flagValues: struct.MaxFields(25) & close({
		{[=~"^[^\\n]{1,64}$"]: #flagValue}
	})

	#numberConstraints: close({
		type!:     "number"
		required?: bool
		minimum?:  int
		maximum?:  int
	})

	#stringConstraints: matchN(0, [null | bool | number | string | [...] | {
		pattern!: _
		enum!:    _
		...
	}]) & close({
		type!:     "string"
		required?: bool
		pattern?:  strings.MaxRunes(1024)
		enum?: list.MaxItems(100) & [...matchN(1, [strings.MaxRunes(1024), int])]
	})

	#variant: close({
		enabled!:         bool
		name!:            #customerDefinedName
		rule?:            strings.MaxRunes(1024)
		attributeValues?: #attributeValue
	})
}

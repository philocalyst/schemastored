package mypackage

import (
	"strings"
	"list"
	"regexp"
)

#Accelerator: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/accelerator.json")

	// accelerator
	//
	// The metadata (non-behavioral) part of an App Accelerator's
	// accelerator.yaml file
	accelerator?: {
		// description
		//
		// A more detailed description
		description?: string

		// displayName
		//
		// A human-readable name
		displayName?: string

		// iconUrl
		//
		// A URL pointing to an icon image
		iconUrl?: string

		// imports
		//
		// The list of fragment to import
		imports?: [...{
			// expose
			//
			// The list of fragment options to make available as accelerator
			// options
			expose?: [...{
				// as
				//
				// The alias to use as the name of the option
				as?: strings.MinRunes(1) & =~"^$|^[a-z][a-z0-9A-Z]*$"

				// dependsOn
				//
				// The dependency that controls this options visibility
				dependsOn?: #DependsOn

				// name
				//
				// The original name of the option
				name?: strings.MinRunes(1) & =~"^\\*$|^$|^[a-z][a-z0-9A-Z]*$"
				...
			}]

			// exposeTypes
			//
			// The list of fragment types to make available as accelerator
			// types
			exposeTypes?: [...{
				// as
				//
				// The alias to use as the name of the type
				as?: strings.MinRunes(1) & =~"^$|^[A-Z][a-z0-9A-Z]*$"

				// name
				//
				// The original name of the type
				name?: strings.MinRunes(1) & =~"^\\*$|^$|^[A-Z][a-z0-9A-Z]*$"
				...
			}]

			// name
			//
			// The name of the fragment to import
			name?: strings.MinRunes(1)
			...
		}]

		// options
		//
		// The list of options passed to the UI to create input text boxes
		options?: [...#AcceleratorOption]

		// tags
		//
		// A list of tags used to filter accelerators
		tags?: [...string]

		// types
		//
		// The definitions of custom types
		types?: [...{
			// name
			//
			// The capitalized name of this custom type
			name?: strings.MinRunes(1) & =~"^$|^[A-Z][a-z0-9A-Z]*$"

			// struct
			//
			// A sequence of option definitions
			struct?: [_, ...] & [...#AcceleratorOption]
			...
		}]
		...
	}
	engine?: matchN(>=1, [#."Chain-2", #."Combo-2", #."Exclude-2", #."Include-2", #."InvokeFragment-2", #."Let-2", #."Loop-2", #."Merge-2", #."OpenRewriteRecipe-2", #."Provenance-2", #."ReplaceText-2", #."RewritePath-2", #."UniquePath-2", #."UseEncoding-2", #."YTT-2"])

	#: "Chain-1": {
		// applyTo
		//
		// The path patterns used to filter which files to apply the
		// Transforms to
		applyTo?: [_, ...] & [...strings.MinRunes(1) & =~"^$|^[^/].*$"]

		// condition
		//
		// The SpEL expression that determines if this Transform should
		// execute
		condition?: #Expression

		// name
		//
		// The transform name
		name?: string

		// transformations
		//
		// A list of child Transforms to apply sequentially
		transformations?: [...matchN(>=1, [#."Chain-2", #."Combo-2", #."Exclude-2", #."Include-2", #."InvokeFragment-2", #."Let-2", #."Loop-2", #."Merge-2", #."OpenRewriteRecipe-2", #."Provenance-2", #."ReplaceText-2", #."RewritePath-2", #."UniquePath-2", #."UseEncoding-2", #."YTT-2"])]
		...
	}

	#: "Chain-2": #."Chain-1" & {
		...
	} & {
		type!: "Chain"
		...
	}

	#: "Combo-1": {
		// applyTo
		//
		// The path patterns used to filter which files to apply the
		// Transforms to
		applyTo?: [_, ...] & [...strings.MinRunes(1) & =~"^$|^[^/].*$"]

		// chain
		//
		// A list of child Transforms to apply sequentially
		chain?: [...matchN(>=1, [#."Chain-2", #."Combo-2", #."Exclude-2", #."Include-2", #."InvokeFragment-2", #."Let-2", #."Loop-2", #."Merge-2", #."OpenRewriteRecipe-2", #."Provenance-2", #."ReplaceText-2", #."RewritePath-2", #."UniquePath-2", #."UseEncoding-2", #."YTT-2"])]

		// condition
		//
		// The SpEL expression that determines if this Transform should
		// execute
		condition?: #Expression

		// exclude
		//
		// The path patterns used to filter which files to exclude
		exclude?: [...strings.MinRunes(1) & =~"^$|^[^/].*$"]

		// include
		//
		// The path patterns used to filter which files to include
		include?: [...strings.MinRunes(1) & =~"^$|^[^/].*$"]

		// let
		//
		// A list of additional variables and their values
		let?: [...#DerivedSymbol]

		// merge
		//
		// A list of child Transforms to be executed in parallel
		merge?: [...matchN(>=1, [#."Chain-2", #."Combo-2", #."Exclude-2", #."Include-2", #."InvokeFragment-2", #."Let-2", #."Loop-2", #."Merge-2", #."OpenRewriteRecipe-2", #."Provenance-2", #."ReplaceText-2", #."RewritePath-2", #."UniquePath-2", #."UseEncoding-2", #."YTT-2"])]

		// name
		//
		// The transform name
		name?: string

		// onConflict
		//
		// How conflict is handled when an operation produces multiple
		// files at the same path
		onConflict?: #ConflictResolution
		...
	}

	#: "Combo-2": #."Combo-1" & {
		...
	} & {
		type?: "Combo"
		...
	}

	#: "Exclude-1": {
		// condition
		//
		// The SpEL expression that determines if this Transform should
		// execute
		condition?: #Expression

		// name
		//
		// The transform name
		name?: string

		// patterns
		//
		// The path patterns used to filter which files to exclude
		patterns?: [...strings.MinRunes(1) & =~"^$|^[^/].*$"]
		...
	}

	#: "Exclude-2": #."Exclude-1" & {
		...
	} & {
		type!: "Exclude"
		...
	}

	#: "Include-1": {
		// condition
		//
		// The SpEL expression that determines if this Transform should
		// execute
		condition?: #Expression

		// name
		//
		// The transform name
		name?: string

		// patterns
		//
		// The path patterns used to filter which files to include
		patterns?: [...strings.MinRunes(1) & =~"^$|^[^/].*$"]
		...
	}

	#: "Include-2": #."Include-1" & {
		...
	} & {
		type!: "Include"
		...
	}

	#: "InvokeFragment-1": {
		// anchor
		anchor?: =~"^$|^[^/]$|^[^/](.+)[^/]$"

		// condition
		//
		// The SpEL expression that determines if this Transform should
		// execute
		condition?: #Expression

		// let
		let?: [...#DerivedSymbol]

		// name
		//
		// The transform name
		name?: string

		// reference
		reference?: strings.MinRunes(1) & =~"^[a-z0-9]([a-z0-9-]*[a-z0-9])?$"
		...
	}

	#: "InvokeFragment-2": #."InvokeFragment-1" & {
		...
	} & {
		type!: "InvokeFragment"
		...
	}

	#: "Let-1": {
		// condition
		//
		// The SpEL expression that determines if this Transform should
		// execute
		condition?: #Expression
		in?: matchN(>=1, [#."Chain-2", #."Combo-2", #."Exclude-2", #."Include-2", #."InvokeFragment-2", #."Let-2", #."Loop-2", #."Merge-2", #."OpenRewriteRecipe-2", #."Provenance-2", #."ReplaceText-2", #."RewritePath-2", #."UniquePath-2", #."UseEncoding-2", #."YTT-2"])

		// name
		//
		// The transform name
		name?: string

		// noShadow
		//
		// Whether shadowing should be turned off
		noShadow?: bool

		// symbols
		//
		// A list of additional variables and their values
		symbols?: [...#DerivedSymbol]
		...
	}

	#: "Let-2": #."Let-1" & {
		...
	} & {
		type!: "Let"
		...
	}

	#: "Loop-1": {
		// condition
		//
		// The SpEL expression that determines if this Transform should
		// execute
		condition?: #Expression
		doAsChain?: matchN(>=1, [#."Chain-2", #."Combo-2", #."Exclude-2", #."Include-2", #."InvokeFragment-2", #."Let-2", #."Loop-2", #."Merge-2", #."OpenRewriteRecipe-2", #."Provenance-2", #."ReplaceText-2", #."RewritePath-2", #."UniquePath-2", #."UseEncoding-2", #."YTT-2"])
		doAsMerge?: matchN(>=1, [#."Chain-2", #."Combo-2", #."Exclude-2", #."Include-2", #."InvokeFragment-2", #."Let-2", #."Loop-2", #."Merge-2", #."OpenRewriteRecipe-2", #."Provenance-2", #."ReplaceText-2", #."RewritePath-2", #."UniquePath-2", #."UseEncoding-2", #."YTT-2"])

		// index
		//
		// The variable's name to be assigned to the index of the current
		// element on each iteration
		index?: =~"^$|^[a-z][a-z0-9A-Z]*$"

		// name
		//
		// The transform name
		name?: string

		// on
		//
		// A SpEL expression that evaluates a list that contains the
		// elements to be iterated over
		on?: #Expression

		// var
		//
		// The name of the variable to be assigned to the current element
		// on each iteration
		var?: =~"^$|^[a-z][a-z0-9A-Z]*$"
		...
	}

	#: "Loop-2": #."Loop-1" & {
		...
	} & {
		type!: "Loop"
		...
	}

	#: "Merge-1": {
		// condition
		//
		// The SpEL expression that determines if this Transform should
		// execute
		condition?: #Expression

		// name
		//
		// The transform name
		name?: string

		// sources
		//
		// A list of child Transforms to be executed in parallel
		sources?: [...matchN(>=1, [#."Chain-2", #."Combo-2", #."Exclude-2", #."Include-2", #."InvokeFragment-2", #."Let-2", #."Loop-2", #."Merge-2", #."OpenRewriteRecipe-2", #."Provenance-2", #."ReplaceText-2", #."RewritePath-2", #."UniquePath-2", #."UseEncoding-2", #."YTT-2"])]
		...
	}

	#: "Merge-2": #."Merge-1" & {
		...
	} & {
		type!: "Merge"
		...
	}

	#: "OpenRewriteRecipe-1": {
		// condition
		//
		// The SpEL expression that determines if this Transform should
		// execute
		condition?: #Expression

		// name
		//
		// The transform name
		name?: string

		// options
		//
		// Keys and values that depend on the class of the recipe
		options?: {
			...
		}

		// parseOrFail
		parseOrFail?: bool

		// recipe
		//
		// Full qualified classname of the recipe
		recipe?: =~"^[a-zA-Z_$][a-zA-Z\\d_$]*(?:\\.[a-zA-Z_$][a-zA-Z\\d_$]*)*$"
		...
	}

	#: "OpenRewriteRecipe-2": #."OpenRewriteRecipe-1" & {
		...
	} & {
		type!: "OpenRewriteRecipe"
		...
	}

	#: "Provenance-1": {
		// condition
		//
		// The SpEL expression that determines if this Transform should
		// execute
		condition?: #Expression

		// name
		//
		// The transform name
		name?: string
		...
	}

	#: "Provenance-2": #."Provenance-1" & {
		...
	} & {
		type!: "Provenance"
		...
	}

	#: "ReplaceText-1": {
		// condition
		//
		// The SpEL expression that determines if this Transform should
		// execute
		condition?: #Expression

		// name
		//
		// The transform name
		name?: string

		// regex
		//
		// The replacement rule using a single regular expression
		regex?: {
			// pattern
			//
			// The regular expression that determines text that will be
			// replaced
			pattern?: #Pattern

			// with
			//
			// The SpEL expression that evaluates to the text that will
			// replace the previous string
			with?: #Expression
			...
		}

		// substitutions
		//
		// The replacement rules using literal text tokens
		substitutions?: [...{
			// text
			//
			// The text that will be replaced
			text?: strings.MinRunes(1)

			// with
			//
			// The SpEL expression that evaluates to the text that will
			// replace the previous string
			with?: #Expression
			...
		}]
		...
	}

	#: "ReplaceText-2": #."ReplaceText-1" & {
		...
	} & {
		type!: "ReplaceText"
		...
	}

	#: "RewritePath-1": {
		// condition
		//
		// The SpEL expression that determines if this Transform should
		// execute
		condition?: #Expression

		// matchOrFail
		//
		// Whether an error should occur if the regex doesn't match
		matchOrFail?: bool

		// name
		//
		// The transform name
		name?: string

		// regex
		//
		// The regular expression used to match each input files path
		regex?: #Pattern

		// rewriteTo
		//
		// The SpEL expression of the location that the file will be
		// rewritten to
		rewriteTo?: #Expression
		...
	}

	#: "RewritePath-2": #."RewritePath-1" & {
		...
	} & {
		type!: "RewritePath"
		...
	}

	#: "UniquePath-1": {
		// condition
		//
		// The SpEL expression that determines if this Transform should
		// execute
		condition?: #Expression

		// name
		//
		// The transform name
		name?: string

		// strategy
		//
		// How conflict is handled when an operation produces multiple
		// files at the same path
		strategy?: #ConflictResolution
		...
	}

	#: "UniquePath-2": #."UniquePath-1" & {
		...
	} & {
		type!: "UniquePath"
		...
	}

	#: "UseEncoding-1": {
		// condition
		//
		// The SpEL expression that determines if this Transform should
		// execute
		condition?: #Expression

		// encoding
		//
		// The encuding to use, as recognized by the java
		// java.nio.charset.Charset class
		encoding?: {
			...
		}

		// name
		//
		// The transform name
		name?: string
		...
	}

	#: "UseEncoding-2": #."UseEncoding-1" & {
		...
	} & {
		type!: "UseEncoding"
		...
	}

	#: "YTT-1": {
		// allowList
		//
		// A list of variable names that are allowed to be passed to YTT
		allowList?: [...#Pattern]

		// condition
		//
		// The SpEL expression that determines if this Transform should
		// execute
		condition?: #Expression

		// denyList
		//
		// A list of variable names that are denied from being passed to
		// YTT
		denyList?: [...#Pattern]

		// extraArgs
		//
		// A list of SpEL expressions whose results are additional command
		// line arguments
		extraArgs?: [...#Expression]

		// name
		//
		// The transform name
		name?: string
		...
	}

	#: "YTT-2": #."YTT-1" & {
		...
	} & {
		type!: "YTT"
		...
	}

	#AcceleratorOption: matchN(>=1, [{
		dataType?:     "string"
		defaultValue?: string
		...
	}, {
		dataType?: [..."string"]
		defaultValue?: [...string]
		...
	}, {
		dataType?:     "number"
		defaultValue?: number
		...
	}, {
		dataType?: [..."number"]
		defaultValue?: [...number]
		...
	}, {
		dataType?:     "boolean"
		defaultValue?: bool
		...
	}, {
		dataType?: [..."boolean"]
		defaultValue?: [...bool]
		...
	}, {
		dataType?: =~"^$|^[A-Z][a-z0-9A-Z]*$"
		defaultValue?: {
			...
		}
		...
	}, {
		dataType?: [...=~"^$|^[A-Z][a-z0-9A-Z]*$"]
		defaultValue?: [...{
			...
		}]
		...
	}]) & {
		// choices
		//
		// A list of predefined choices
		choices?: [...{
			// text
			//
			// The displayed text
			text?: string

			// value
			//
			// The value that the form returns for this choice
			value?: _
			...
		}]

		// dataType
		//
		// The option data type
		dataType?: matchN(>=1, ["string", "number", "boolean", =~"^$|^[A-Z][a-z0-9A-Z]*$", list.MaxItems(1) & [_, ...] & [..."string"], list.MaxItems(1) & [_, ...] & [..."number"], list.MaxItems(1) & [_, ...] & [..."boolean"], list.MaxItems(1) & [_, ...] & [...=~"^$|^[A-Z][a-z0-9A-Z]*$"], null])

		// defaultValue
		//
		// The value used to pre-populate the option
		defaultValue?: _

		// dependsOn
		//
		// The dependency that controls this options visibility
		dependsOn?: #DependsOn

		// description
		//
		// A tooltip to accompany the input
		description?: string

		// inputType
		//
		// The HTML input type used to display the option
		inputType?: "text" | "textarea" | "checkbox" | "select" | "radio"

		// label
		//
		// A human-readable version of the name identifying the option
		label?: string

		// name
		//
		// A unique, camelCase name
		name?: strings.MinRunes(1) & =~"^$|^[a-z][a-z0-9A-Z]*$"

		// required
		//
		// Whether the user is required to enter a value in the UI
		required?: bool

		// validationRegex
		//
		// A regex that validates the string representation of the option
		// value when set
		validationRegex?: #Pattern
		...
	}

	#ConflictResolution: "Fail" | "UseFirst" | "UseLast" | "Append" | "FavorOwn" | "FavorForeign" | "NWayDiff"

	#DependsOn: {
		// name
		//
		// The options name
		name?: strings.MinRunes(1) & =~"^$|^[a-z][a-z0-9A-Z]*$"

		// value
		//
		// The desired options value to compare against
		value?: _
		...
	}

	#DerivedSymbol: {
		// expression
		//
		// The SpEL expression to evaluate to compute the symbol value
		expression?: #Expression

		// name
		//
		// The name under which the new symbol will be added
		name?: strings.MinRunes(1) & =~"^$|^[a-z][a-z0-9A-Z]*$"
		...
	}

	#Expression: string

	#Pattern: regexp.Valid
	...
}

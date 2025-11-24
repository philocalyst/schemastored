// Rudder Technique
//
// A Rudder technique
package mypackage

import "regexp"

#Rudder_techniques: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/rudder-techniques.json")
	close({
		// technique format
		format?: number

		// id
		//
		// Technique, must match the '^[a-zA-Z0-9_]+$' pattern
		id!: =~"^[a-zA-Z0-9_]+$"

		// name
		//
		// Human readable technique name
		name!: string

		// description
		//
		// Single line description of what the technique does
		description?: string

		// documentation
		//
		// Technique documentation in Markdown format
		documentation?: string
		tags?:          #tags

		// params
		//
		// List of the technique parameters
		params?: [...#techniqueParameter]

		// category
		//
		// Rudder category to put the technique in
		category?: string

		// version
		//
		// Technique version in the 'X.Y' format
		version!: =~"^[0-9]+\\.[0-9]+$"

		// items
		//
		// List of block or method calls, can not be empty
		items!: [_, ...] & [...#item]
	})

	// block call
	#blockCall: close({
		items!: [...#item]

		// name
		//
		// Block call name
		name?:                 string
		id?:                   #uuid
		tags?:                 #tags
		policy_mode_override?: #policyMode

		// block call condition
		condition?: matchN(>=1, [string, bool])
		reporting?: #blockReportingMode
	})

	// block reporting mode
	#blockReportingMode: matchN(1, [close({
		mode!: "worst-case-weighted-one" | "worst-case-weighted-sum" | "disabled" | "enabled" | "weighted"
	}), close({
		id!:   #uuid
		mode!: "focus"
	})])

	// block or method call
	#item: matchN(>=1, [#blockCall & {
		...
	}, #methodCall & {
		...
	}])

	// method call
	#methodCall: close({
		// method call name
		name?: string

		// name of the method to call
		method!: string

		// technique params
		//
		// parameters passed to the method
		params!: {
			...
		}
		id?:                   #uuid
		tags?:                 #tags
		policy_mode_override?: #policyMode

		// condition
		//
		// Method call optional condition
		condition?: matchN(>=1, [string, bool])
		reporting?: #methodReportingMode
	})

	// method reporting mode
	#methodReportingMode: {
		mode?: "disabled" | "enabled"
		...
	}

	#policyMode: "audit" | "enforce" | "none"

	#tags: {
		...
	}

	// technique parameter
	#techniqueParameter: close({
		id?: #uuid

		// technique parameter description
		//
		// Technique parameter description
		description?: string

		// technique parameter documentation
		//
		// Technique parameter documentation, nor in Markdown format
		documentation?: string

		// technique parameter name
		//
		// Technique parameter name, must match the '^[a-zA-Z0-9_]+$'
		// pattern
		name!: =~"^[a-zA-Z0-9_]+$"

		// technique parameter type
		//
		// Technique parameter type, only 'multiline-string' is currently
		// supported for techniques visible in the technique editor
		type?: "string" | "multiline-string" | "json" | "yaml" | "boolean" | "mail" | "ip" | "ipv4" | "ipv6" | "integer" | "size-b" | "size-kb" | "size-mb" | "size-gb" | "size-tb" | "permissions" | "shared-file" | "password"

		// technique parameter default value
		//
		// Default value of the parameter
		default?: matchN(>=1, [string, bool, number])

		// technique parameter constraint
		//
		// Additional checks on the parameter value when directives are
		// computed
		constraints?: close({
			// technique parameter allow empty constraint
			allow_empty?: bool

			// technique parameter password hashes constraint
			password_hashes?: [..."pre-hashed" | "plain" | "unix-crypt-des" | "md5" | "sha1" | "sha256" | "sha512" | "md5-crypt" | "sha256-crypt" | "sha512-crypt" | "md5-crypt-aix" | "sha256-crypt-aix" | "sha512-crypt-aix"]

			// technique parameter regex constraint
			regex?: {
				// technique parameter regex constraint pattern
				value!: regexp.Valid

				// technique parameter regex constraint error message
				error_message?: string
				...
			}

			// technique parameter select constraint
			select?: [...{
				name?:  string
				value!: string
				...
			}]
		})
	})

	#uuid: string
}

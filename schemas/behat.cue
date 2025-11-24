// JSON schema for Behat configuration files
package mypackage

import "list"

#Behat: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/behat.json")
	default?: #profile
	imports?: list.UniqueItems() & [...string]
	{[!~"^(default|imports)$"]: #profile}

	// Profile
	#profile: {
		autoload?: [string]: string

		// How to format tests output
		formatters?: close({
			// Prints the feature as is
			pretty?: bool

			// Prints one character per step
			progress?: bool

			// Outputs the failures in JUnit compatible files.
			junit?: bool
		})

		// Test suites
		suites?: [string]: #suite

		// Behat extensions
		extensions?: [string]: {
			...
		}
		...
	}

	// Test suite
	#suite: {
		// Paths to execute
		paths?: list.UniqueItems() & [...string]

		// Suite contexts
		contexts?: list.UniqueItems() & [...string | {
			...
		}]

		// Suite filters
		filters?: {
			tags?: string
			role?: string
			...
		}
		...
	}
}

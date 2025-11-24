// Code Climate Configuration
//
// Configuration file as an alternative for configuring your
// repository in the settings page.
package mypackage

import "net"

#Codeclimate: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/codeclimate.json")

	// Version
	//
	// Required to adjust maintainability checks.
	version?: string

	// Prepare
	prepare?: [...{
		// URL
		url?: net.AbsURL

		// Path
		path?: string
		...
	}]

	// Checks
	checks?: {
		"argument-count"?:      #enabled
		"complex-logic"?:       #enabled
		"file-lines"?:          #enabled
		"method-complexity"?:   #enabled
		"method-count"?:        #enabled
		"method-lines"?:        #enabled
		"nested-control-flow"?: #enabled
		"return-statements"?:   #enabled
		"similar-code"?:        #enabled
		"identical-code"?:      #enabled
		...
	}

	// Plugins
	//
	// To add a plugin to your analysis. You can find the complete
	// list of available plugins here:
	// https://docs.codeclimate.com/docs/list-of-engines
	plugins?: [string]: #enabled

	// Exclude Patterns
	exclude_patterns?: [...string]

	// Config
	#config: {
		...
	}

	#enabled: {
		// Enabled
		enabled?: bool
		...
	}

	// Threshold
	#threshold: null | int
	...
}

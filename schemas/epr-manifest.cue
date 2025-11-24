// JSON schema for Entry Point Regulation manifest files
package mypackage

import "net"

#Epr_manifest: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/epr-manifest.json")

	// A fully qualified URL of your website.
	site?: net.AbsURL

	// Set the max age HTTP cache expiration.
	maxAge?:             int
	reportUrl?:          net.AbsURL
	defaultNavBehavior?: #behavior
	defaultResBehavior?: #behavior
	rules!: [...#rule]

	#behavior: "block" | "allow" | "noAuth"

	#rule: {
		// Relative path to resource.
		path?: string

		// A regular expression for identifying paths to resources.
		regex?: string
		types?: [..."navigation" | "image" | "stylesheet" | "script" | "xhr" | "other"]

		// Determines if data is allowed at this path.
		allowData?: bool
		...
	}
	...
}

// JSON schema for Drupal libraries file
package mypackage

#Drupal_libraries: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/drupal-libraries.json")
	[string]: close({
		// The library version
		version?: number | string

		// The library repository URL
		remote?: string
		license?: close({
			// The human-readable name of the license
			name?: string

			// The URL of the license file/information for the version of the
			// library used
			url?: string

			// A boolean for whether this library is GPL compatible
			"gpl-compatible"?: bool
		})

		// A boolean for whether the script must be included in the header
		header?: bool

		// Settings that needs to be attached to drupalSettings object in
		// JavaScript
		drupalSettings?: {
			...
		}

		// List of JavaScript files to load
		js?: [string]: #file

		// List of CSS files to load
		css?: {
			base?:      #cssFiles
			layout?:    #cssFiles
			component?: #cssFiles
			theme?:     #cssFiles
			state?:     #cssFiles
			...
		}

		// List libraries that should be loaded along with this library
		dependencies?: [...=~"^.+/.+$"]
	})

	#cssFiles: [string]: #file

	#file: {
		// Optional attributes
		attributes?: {
			...
		}

		// Load asset conditionally based on browser
		browsers?: {
			...
		}

		// Whether the asset is already minified
		minified?: bool
		external?: bool

		// The source of the asset
		type?: string

		// Whether the assets should be aggregated
		preprocess?: bool

		// The order relative to other assets
		weight?: int
		...
	}
}

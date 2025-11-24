// JSON schema for Webpack's bootstrap-loader configuration file
package mypackage

import "list"

#Bootstraprc: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/bootstraprc.json")
	matchN(3, [#coreProperties & {
		...
	}, matchN(>=1, [matchN(0, [null | bool | number | string | [...] | {
		extractStyles!: _
		...
	}]) & {
		// Sets the extractStyles property based on the value of NODE_ENV
		env?: {
			development?: #extractStyling
			production?:  #extractStyling
			...
		}
		...
	}, matchN(0, [null | bool | number | string | [...] | {
		env!: _
		...
	}]) & {
		extractStyles?: _#defs."/definitions/extractStyling/properties/extractStyles"
		...
	}]), {
		bootstrapVersion!: _
		styleLoaders!:     _
		...
	}])

	#coreProperties: {
		// Import your custom styles here. Usually this endpoint file
		// contains a list of @imports of your application styles.
		appStyles?: string

		// The .scss file path to be loaded after Bootstrap's
		// _variables.scss file
		bootstrapCustomizations?: string

		// The major version of Bootstrap being used
		bootstrapVersion?: (3 | 4) & int

		// The verbosity of logging. Exclude this property to disable.
		loglevel?: "debug"

		// The .scss file path to be loaded before Bootstrap's
		// _variables.scss file
		preBootstrapCustomizations?: string

		// Excludes/includes Bootstrap's JavaScript modules
		scripts?: bool | {
			...
		}

		// An array of Webpack loader names. Order matters, and
		// sass-loader is required.
		styleLoaders?: list.UniqueItems() & [...string] & [_, ...]

		// Excludes/includes Bootstrap's CSS modules
		styles?: bool | {
			...
		}

		// Set to true if using a custom icon font and you need to specify
		// its path in your Sass files
		useCustomIconFontPath?: bool

		// Enables/disables the flexbox model available in Bootstrap 4
		useFlexbox?: bool
		...
	}

	#extractStyling: {
		// Enables/disables extraction of styles to a standalone CSS file
		// using extract-text-webpack-plugin
		extractStyles?: _#defs."/definitions/extractStyling/properties/extractStyles"
		...
	}

	// Enables/disables extraction of styles to a standalone CSS file
	// using extract-text-webpack-plugin
	_#defs: "/definitions/extractStyling/properties/extractStyles": bool
}

// JSON schema for Drupal extension info file
package mypackage

import "list"

#Drupal_info: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/drupal-info.json")
	matchN(3, [matchIf({
		type?: "module"
		...
	}, {
		// A route name of the configuration form
		configure?: string
		dependencies?: [...#dependency]

		// Dependencies that are needed to run certain automated tests for
		// this extension
		test_dependencies?: [...#dependency]
		...
	}, _) & {
		...
	}, matchIf({
		type?: "theme"
		...
	}, {
		// Base theme
		"base theme"?: bool | string

		// A list of libraries to add to all pages where the theme is
		// active
		libraries?: [...=~"^[a-z0-9_]+/[a-z0-9_\\-.]+$"]

		// A collection of libraries and assets to override
		"libraries-override"?: [string]: bool | string | {
			...
		}

		// A collection of libraries and assets to add whenever a library
		// is attached
		"libraries-extend"?: [string]: [...]

		// The theme engine
		engine?: string

		// The path to logo relative to the theme's .info.yml
		logo?: string

		// The path to screenshot relative to the theme's .info.yml file
		screenshot?: string

		// A list of theme regions
		regions?: [string]: string

		// A list of inherited regions to remove
		regions_hidden?: list.UniqueItems()

		// A list of features to expose on the theme 'Settings' page
		features?: list.UniqueItems() & [...string]

		// A list of stylesheets from other modules or themes to remove
		// from all pages where the theme is active
		"stylesheets-remove"?: list.UniqueItems() & [...string]

		// A list of stylesheets to add to the CKEditor frame
		ckeditor_stylesheets?: [...string]
		...
	}, _) & {
		...
	}, matchIf({
		type?: "profile"
		...
	}, {
		// Declare the installation profile as a distribution
		distribution?: {
			// The distribution name
			name?: string
			install?: {
				theme?: #machine_name
				...
			}
			langcode?: string
			...
		}

		// Required modules
		dependencies?: list.UniqueItems() & [...#machine_name]

		// Modules to install to support the profile
		install?: list.UniqueItems() & [...#dependency]

		// List any themes that should be installed as part of the profile
		// installation
		theme?: list.UniqueItems() & [...#machine_name]
		...
	}, _) & {
		...
	}]) & {
		// The human-readable name
		name!: string
		type!: "module" | "theme" | "profile" | "theme_engine"
		core?: =~"^\\d+\\.x$"

		// Semantic core version requirement
		core_version_requirement!: string

		// Extension description
		description?: string

		// A key that allows to group extension together an administrative
		// pages
		package?: string

		// The version of the extension
		version?: string

		// The machine name of extension project on drupal.org
		project?: string

		// The date and time when the extension was packaged
		datestamp?: int

		// Do not the extension in admin interface
		hidden?: bool

		// The minimal PHP version that is required for this extension
		php?: matchN(1, [=~"^\\d+\\.\\d+(\\.\\d+)$", number])
		...
	}

	// Extension dependency
	#dependency: =~"^[a-z0-9_]+:[a-z0-9_]+( \\(.+\\))?$"

	// Machine name
	#machine_name: =~"^[a-z0-9_]+$"
}

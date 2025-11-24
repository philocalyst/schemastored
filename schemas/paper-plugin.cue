// Paper paper-plugin.yml
//
// JSON schema for Paper Plugin YAML
package mypackage

import "list"

#Paper_plugin: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/paper-plugin")
	name!:         #."plugin-name"
	main!:         #."plugin-class"
	bootstrapper?: #."plugin-class"
	loader?:       #."plugin-class"

	// Satisfies dependency requirements as this plugin. When
	// resolving dependencies, if a plugin requires a plugin in this
	// list, this plugin will satisfy it.
	provides?: list.UniqueItems() & [...#."plugin-name"]

	// Whether the plugin should have its classloader public to other
	// paper plugins
	"has-open-classloader"?: bool

	// The version of the plugin
	version!: string

	// The description of the plugin
	description?: string

	// Main authors of the plugin
	authors?: [...string]

	// Other contributors to the plugin
	contributors?: [...string]

	// Plugin website
	website?: string

	// Log prefix for this plugin. Defaults to the plugin name
	prefix?: string

	// When to load this plugin. Defaults to POSTWORLD.
	load?:           "STARTUP" | "POSTWORLD"
	"default-perm"?: #."perm-default"

	// Permissions for this plugin
	permissions?: null | bool | number | string | [...] | {
		[string]: #permission
	}

	// The API version of the plugin
	"api-version"!: =~"^1\\.\\d{2}(\\.\\d{1,2})?$"

	// Plugin dependencies.
	dependencies?: close({
		bootstrap?: #."dependency-group"
		server?:    #."dependency-group"
	})

	#: "dependency-group": [string]: #dependency

	#: "perm-default": "true" | "false" | "op" | "not op"

	#: "plugin-class": string

	#: "plugin-name": =~"^[A-Za-z0-9_\\.-]+$"

	// A plugin dependency
	#dependency: close({
		// Where to load this dependency in relation to the plugin.
		// Defaults to OMIT
		load?: "AFTER" | "BEFORE" | "OMIT"

		// Whether this dependency's classpath should be joined by the
		// plugin. Defaults to true
		"join-classpath"?: bool

		// Whether this dependency is required for the plugin to load.
		// Defaults to true
		required?: bool
	})

	// A permission for this plugin
	#permission: close({
		default?:     #."perm-default"
		description?: string
		children?: matchN(1, [[...string], {
			[string]: matchN(1, [bool, #permission])
		}])
	})
	...
}

// JSON schema for Bukkit Plugin YAML
package mypackage

import "net"

#Bukkit_plugin: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/bukkit-plugin")
	name!: #."plugin-name"

	// The plugin's initial class file.
	main!: string

	// A plugin revision identifier.
	version!: number | string

	// Human readable plugin summary.
	description?: string

	// The plugin author.
	author?: string

	// The plugin contributors.
	authors?: [...string]

	// Website
	//
	// The URL to the plugin's site
	website?: net.AbsURL

	// The token to prefix plugin log entries.
	prefix?: string

	// Set to true if this plugin uses a database.
	database?: bool

	// The phase of server-startup this plugin will load during.
	load?: "STARTUP" | "POSTWORLD"

	// Other required plugins.
	depend?: [...#."plugin-name"]

	// Other plugins that add functionality.
	softdepend?: [...#."plugin-name"]

	// A list of plugins should be loaded after this plugin.
	loadbefore?: [...#."plugin-name"]

	// The commands the plugin will register
	commands?: [string]: #command

	// The permissions the plugin will register
	permissions?: [string]: #permission
	"default-permission"?: #."default-permission"

	// The concepts that the plugin acknowledges.
	awareness?: [...=~"^!@.+$"]

	// Gives the API version which this plugin is designed to support.
	"api-version"?: number | string

	// A list of libraries the server should download and supply to
	// the plugin when loading it.
	libraries?: [...=~"([^: ]+):([^: ]+)(:([^: ]*)(:([^: ]+))?)?:([^: ]+)"]

	#: "default-permission": true | false | "op" | "not op"

	#: "plugin-name": =~"^[A-Za-z0-9_\\.-]+$"

	// Optional command attributes.
	#command: {
		// A user-friendly description for a command.
		description?: string

		// Alternate command names a user may use instead.
		aliases?: string | [...]

		// The permission required to use the command.
		permission?: string

		// A no-permission message.
		"permission-message"?: string

		// A short description of how to use this command.
		usage?: string
		...
	}

	// Optional permission attributes.
	#permission: null | bool | number | string | [...] | {
		// A short description of what this permission allows.
		description?: string
		default?:     #."default-permission"

		// Allows other permissions to be set as a relation to the parent
		// permission.
		children?: [...string] | {
			[string]: #permission
		}
		...
	}
	...
}

package mypackage

#Pocketmine_plugin: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/pocketmine-plugin.json")

	// The PocketMine API version(s) supported by the plugin. The
	// array should be minimized such that no two API versions.
	api!: matchN(>=1, [[...string], string])

	// The author name
	author?: string

	// The author names, will be appended to `author` if both are
	// present
	authors?: [...string]

	// The commands to be registered automatically. The keys are
	// command name. Commands can also be dynamically registered with
	// the server CommandMap.
	commands?: [string]: {
		// Aliases of the command
		aliases?: [...string]

		// Description of the command as shown in /help
		description?: string

		// Name of the permission to check for, or multiple permissions
		// separated
		permission?: string

		// Message to send to users if permission checks fail. Occurrences
		// of <permission> are replaced with the `permission` property.
		"permission-message"?: string

		// Usage message of the command
		usage?: string
		...
	}

	// Plugin(s) in `depend` must be present and will be loaded BEFORE
	// this plugin.
	depend?: matchN(>=1, [[...=~"^[A-Za-z0-9 _.-]+$"], =~"^[A-Za-z0-9 _.-]+$"])

	// The detailed description of the plugin
	description?: string

	// Extension(s) required to load this plugin. Can be one extension
	// name, a list of extension names or a mapping of extension name
	// to version constraints.
	extensions?: matchN(>=1, [[...string], {
		[string]: matchN(>=1, [[...string], string])
	}, string])

	// The point of loading the plugin, defaults to POSTWORLD
	load?: "POSTWORLD" | "STARTUP"

	// Plugin(s) in `loadbefore` will be loaded AFTER this plugin if
	// they are present.
	loadbefore?: matchN(>=1, [[...=~"^[A-Za-z0-9 _.-]+$"], =~"^[A-Za-z0-9 _.-]+$"])

	// The fully-qualified name of the main class that extends
	// PluginBase
	main!: =~"([A-Za-z_]\\w+\\\\)*([A-Za-z_]\\w+)"

	// The MCPE protocol versions supported by the plugin. If
	// supported,
	"mcpe-protocols"?: matchN(>=1, [[...int], int])

	// Name of the plugin
	name!:        =~"^[A-Za-z0-9 _.-]+$"
	permissions?: #PermissionChildren

	// The plugin prefix used in the logger, defaults to plugin name
	prefix?: string

	// Plugin(s) in `softdepend` will be loaded BEFORE this plugin if
	// they are present, but nothing special happens if they are not
	// present.
	softdepend?: matchN(>=1, [[...=~"^[A-Za-z0-9 _.-]+$"], string])

	// Plugin version
	version!: string

	// The plugin's website
	website?: string
	{[!~"^(api|author|authors|commands|depend|description|extensions|load|loadbefore|main|mcpe-protocols|name|permissions|prefix|softdepend|version|website)$"]: _}

	#PermissionChildren: [string]: {
		children?: #PermissionChildren

		// Indicates whether players have this permission by default.
		default?: "!admin" | "!op" | "!operator" | "admin" | false | "false" | "isadmin" | "isop" | "isoperator" | "notadmin" | "notop" | "notoperator" | "op" | "operator" | true | "true"

		// Description of the permission
		description?: string
		...
	}

	// The name of the extension, or a mapping of the extension to the
	// required version constraint.
	#VersionConstraint: =~"\\*|((<=|le|<>|!=|ne|<|lt|==|=|eq|>=|ge|>|gt).*)"
}

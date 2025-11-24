// JSON schema for BungeeCord Plugin YAML
package mypackage

#Bungee_plugin: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/bungee-plugin")
	name!: #."plugin-name"

	// Plugin main class.
	main!: =~"^([a-zA-Z_$][a-zA-Z\\d_$]*\\.)*[a-zA-Z_$][a-zA-Z\\d_$]*$"

	// Plugin version.
	version?: string

	// Plugin author.
	author?: string

	// Plugin hard dependencies.
	depends?: [...#."plugin-name"]

	// Plugin soft dependencies.
	softDepends?: [...#."plugin-name"]

	// Optional description.
	description?: string

	#: "plugin-name": =~"^[A-Za-z0-9_\\.-]+$"
	...
}

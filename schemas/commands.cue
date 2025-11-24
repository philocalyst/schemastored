// Schema for bundleconfig.json files
package mypackage

#Commands: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/commands.json")

	// A list of commands.
	commands?: null | bool | number | string | [...] | {
		[string]: #commands
	}

	// Specify any Visual Studio event bindings.
	"-vs-binding"?: {
		AfterBuild?:  #vsbindings
		BeforeBuild?: #vsbindings
		Clean?:       #vsbindings
		ProjectOpen?: #vsbindings
		...
	}

	// The friendly name of the command.
	#commands: {
		// The name of the executable file name. Example: "cmd.exe".
		fileName!: string

		// Specify a relative or absolute directory path.
		workingDirectory?: string

		// The arguments to pass to the executable file.
		arguments?: string
		...
	}

	// A Visual Studio event that a command can be bound to.
	#vsbindings: [...string]
	...
}

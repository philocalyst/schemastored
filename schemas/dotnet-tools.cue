package mypackage

#Dotnet_tools: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/dotnet-tools.json")

	// .NET Tools Manifest Version
	//
	// Specifies the version of the local tool manifest file format.
	version!: int

	// Root/Top-Most Manifest File Indicator
	//
	// Indicates whether this is the root manifest file. If true,
	// dotnet will not continue to search parent directories for
	// additional dotnet-tools.json files.
	isRoot!: bool

	// Local Tools
	//
	// Mappings of .NET CLI tools that are available locally for the
	// project. Each entry specifies a tool accessible by its NuGet
	// package ID.
	tools!: {
		{[=~"^.*$"]: {
			// Tool NuGet Version
			//
			// Specifies the version of the NuGet package of the tool. If
			// null, the latest version will be used.
			version!: null | string

			// Available Tool Commands
			//
			// Lists all of the available commands provided by this tool. The
			// way to invoke a command depends on the naming format of its
			// executable. If the command is in the format
			// `dotnet-<toolName>`, it should be invoked using 'dotnet
			// <toolName>'. If the command is in the format '<toolName>', it
			// can be directly invoked using just '<toolName>'. If null, no
			// specific commands are specified.
			commands!: null | [...null | string]
			...
		}}
		...
	}
	...
}

package mypackage

#Lego: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/lego.json")

	// An array of your app's blocks.
	blocks!: [...{
		// The name of the block type
		type!: string

		// Path relative to root where the block will be stored
		path!: string

		// Is this a file? or a folder? False by default.
		isFile?: bool

		// Files making up the block
		files?: [...#file]
		file?: #file
		...
	}]

	// An object mapping file objects to strings
	fileFormats?: {
		{[=~".*"]: #fileFormat}
		...
	}

	#file: matchN(1, [string, null, #fileFormat])

	// This object represents a file format
	#fileFormat: {
		// Name of block file
		name!: string

		// Path to file template
		template?: string
		...
	}
	...
}

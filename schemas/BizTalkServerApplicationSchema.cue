// BizTalkServerApplicationInventorySchema
//
// BizTalk Server Application Inventory Schema
package mypackage

#BizTalkServerApplicationSchema: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="http://schema.management.azure.com/schemas/2017-04-01/BizTalkServerApplicationSchema.json")

	// Array of BizTalk Reference Assemblies to be deployed.
	BizTalkAssemblies!: [...{
		// Filename of the BizTalk Referenced Assembly.
		Name?: string

		// Relative output filepath for the Referenced Assembly.
		// Example: bins\\bts1.dll
		Path?: =~"\\w+[\\\\](\\w+\\.)*\\w+\\.dll"
		...
	}]

	// Array of Binding Files used in Deployment.
	BindingsFiles!: [...{
		// Filename of the Bindings File.
		Name?: string

		// Relative output filepath for the Bindings File.
		// Example: bindings\\binding1.xml
		Path?: =~"\\w+[\\\\](\\w+\\.)*\\w+\\.xml"
		...
	}]

	// Array of Reference Assemblies to be deployed.
	Assemblies?: [...{
		// Filename of the Referenced Assembly.
		Name?: string

		// Relative output filepath for the Unmanaged Referenced Assembly.
		// Example: bins\\bts1.dll
		Path?: =~"\\w+[\\\\](\\w+\\.)*\\w+\\.dll"
		...
	}]

	// Pre-Processing Scripts used in Deployment.
	PreProcessingScripts?: [...{
		// Filename of the Pre Processing Script.
		Name?: string

		// Relative output filepath for the Pre Processing Script.
		// Example: bins\\Script1.vbs
		Path?: =~"\\w+[\\\\](\\w+\\.)*\\w+\\.\\w+"

		// Arguments for the Pre Processing Script .
		// Example: arg1,arg2
		Arguments?: =~"\\w+(,\\w+)*"
		...
	}]

	// Post-Processing Scripts used in Deployment.
	PostProcessingScripts?: [...{
		// Filename of the Post Processing Script.
		Name?: string

		// Relative output filepath for the Post Processing Script.
		// Example: Script\\Script1.vbs
		Path?: =~"\\w+[\\\\](\\w+\\.)*\\w+\\.\\w+"

		// Arguments for the Post Processing Script .
		// Example: arg1,arg2
		Arguments?: =~"\\w+(,\\w+)*"
		...
	}]

	// File used in Deployment.
	Files?: [...{
		// Name of the File
		Name?: string

		// Relative output filepath for the Files.
		// Example: File\\File.txt
		Path?: =~"\\w+[\\\\](\\w+\\.)*\\w+\\.\\w+"
		...
	}]

	// Sequence of Binding Files, Reference Assemblies, Pre-Processing
	// and Post-Processing Scripts used in Deployment.
	DeploymentSequence!: [...string]
	...
}

// JSON schema for ASP.NET project.json files
package mypackage

import "list"

#Project_1_0_0_beta3: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/project-1.0.0-beta3.json")
	authors?: list.UniqueItems() & [...string]

	// List of files to exclude from publish output (kpm bundle).
	bundleExclude?: string | [...string]

	// Glob pattern to specify all the code files that needs to be
	// compiled. (data type: string or array with glob pattern(s)).
	// Example: [ "Folder1\*.cs", "Folder2\*.cs" ]
	code?: string | [...string]
	commands?: [string]: string
	compilationOptions?: #compilationOptions

	// Configurations are named groups of compilation settings. There
	// are 2 defaults built into the runtime namely 'Debug' and
	// 'Release'.
	configurations?: [string]: {
		compilationOptions?: #compilationOptions
		...
	}
	dependencies?: #dependencies

	// The description of the application
	description?: string

	// Glob pattern to indicate all the code files to be excluded from
	// compilation. (data type: string or array with glob
	// pattern(s)).
	exclude?: string | [...string]
	frameworks?: [string]: #configType

	// Glob pattern to indicate all the code files to be preprocessed.
	// (data type: string with glob pattern).
	preprocess?: string

	// Glob pattern to indicate all the files that need to be compiled
	// as resources.
	resources?: string | [...string]

	// Scripts to execute during the various stages.
	scripts?: {
		prepack?:     #script
		postpack?:    #script
		prebundle?:   #script
		postbundle?:  #script
		prerestore?:  #script
		postrestore?: #script
		prepare?:     #script
		...
	}

	// Glob pattern to specify the code files to share with dependent
	// projects. Example: [ "Folder1\*.cs", "Folder2\*.cs" ]
	shared?: string | [...string]

	// The version of the application. Example: 1.2.0.0
	version?: string

	// Specifying the webroot property in the project.json file
	// specifies the web server root (aka public folder). In visual
	// studio, this folder will be used to root IIS. Static files
	// should be put in here.
	webroot?: string

	#compilationOptions: {
		define?: list.UniqueItems() & [...string]
		warningsAsErrors?: bool
		allowUnsafe?:      bool
		optimize?:         bool
		languageVersion?:  "csharp1" | "csharp2" | "csharp3" | "csharp4" | "csharp5" | "csharp6" | "experimental"
		...
	}

	#configType: {
		dependencies?:        #dependencies
		compilationOptions?:  #compilationOptions
		frameworkAssemblies?: #dependencies
		...
	}

	#dependencies: [string]: string | {
		version?: string
		type?:    "default" | "build"
		...
	}

	// A command line script or scripts. Available variables:
	// %project:Directory% - The project directory %project:Name% -
	// The project name %project:Version% - The project version
	#script: string | [...string]
	...
}

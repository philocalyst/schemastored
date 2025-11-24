// JSON schema for NuGet project.json files
package mypackage

#Nuget_project_3_3_0: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/nuget-project-3.3.0.json")
	dependencies?: #dependencies
	frameworks?: [string]: #configType

	// A list of supported runtime platforms.
	runtimes?: {
		"win10-arm"?: {
			...
		}
		"win10-arm-aot"?: {
			...
		}
		"win10-x86"?: {
			...
		}
		"win10-x86-aot"?: {
			...
		}
		"win10-x64"?: {
			...
		}
		"win10-x64-aot"?: {
			...
		}
		...
	}

	// A list of supported target frameworks.
	supports?: [string]: {
		...
	}

	#configType: {
		dependencies?: #dependencies
		imports?:      string
		...
	}

	// A list of dependencies.
	#dependencies: [string]: string | {
		version?: string
		type?:    "default" | "build"
		...
	}
	...
}

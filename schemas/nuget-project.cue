// JSON schema for NuGet project.json files
package mypackage

#Nuget_project: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/nuget-project.json")
	dependencies?: #dependencies

	// The frameworks on which your project will run.
	frameworks?: [string]: #configType

	// The Operating System and Architectures on which your
	// application will be running.
	runtimes?: {
		"centos.7-x64"?: {
			...
		}
		"debian.8-x64"?: {
			...
		}
		"fedora.23-x64"?: {
			...
		}
		"fedora.24-x64"?: {
			...
		}
		"linuxmint.17-x64"?: {
			...
		}
		"linuxmint.17.1-x64"?: {
			...
		}
		"linuxmint.17.2-x64"?: {
			...
		}
		"linuxmint.17.3-x64"?: {
			...
		}
		"linuxmint.18-x64"?: {
			...
		}
		"ol.7.0-x64"?: {
			...
		}
		"ol.7.1-x64"?: {
			...
		}
		"ol.7.2-x64"?: {
			...
		}
		"opensuse.13.2-x64"?: {
			...
		}
		"opensuse.42.1-x64"?: {
			...
		}
		"osx.10.10-x64"?: {
			...
		}
		"osx.10.11-x64"?: {
			...
		}
		"osx.10.12-x64"?: {
			...
		}
		"rhel.7.0-x64"?: {
			...
		}
		"rhel.7.1-x64"?: {
			...
		}
		"rhel.7.2-x64"?: {
			...
		}
		"ubuntu.14.04-x64"?: {
			...
		}
		"ubuntu.14.10-x64"?: {
			...
		}
		"ubuntu.15.04-x64"?: {
			...
		}
		"ubuntu.15.10-x64"?: {
			...
		}
		"ubuntu.16.04-x64"?: {
			...
		}
		"ubuntu.16.10-x64"?: {
			...
		}
		win?: {
			...
		}
		"win-x86"?: {
			...
		}
		"win-x64"?: {
			...
		}
		win7?: {
			...
		}
		"win7-x86"?: {
			...
		}
		"win7-x64"?: {
			...
		}
		win8?: {
			...
		}
		"win8-x86"?: {
			...
		}
		"win8-x64"?: {
			...
		}
		"win8-arm"?: {
			...
		}
		win81?: {
			...
		}
		"win81-x86"?: {
			...
		}
		"win81-x64"?: {
			...
		}
		"win81-arm"?: {
			...
		}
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

// Configuration file for lgtm, for continuous security analysis.
package mypackage

#Lgtm: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/lgtm.json")

	// Path Classifiers
	//
	// Defines the tag that you want to modify. Usually this is a
	// built-in tag, but you can define your own tags.
	path_classifiers?: [string]: [...string | {
		// Exclude
		//
		// Do not classify files on this path with the parent tag.
		exclude?: string
		...
	}]

	// Queries
	queries?: null | [...null | bool | number | string | [...] | {
		exclude?: #queryItem
		include?: #queryItem
		...
	}]

	// Extraction
	extraction?: [string]: {
		// Prepare
		//
		// Customizable step used by all languages.
		prepare?: {
			// Packages
			//
			// One or more packages to install.
			packages?: [...string]
			...
		}

		// After Prepare
		//
		// Customizable step used by all languages.
		after_prepare?: [...string]

		// Before Index
		//
		// Customizable step used by all languages.
		before_index?: [...string]

		// Index
		//
		// Customizable step used by all languages.
		index?: {
			// All Solutions
			//
			// Specify that all project or solution files should be used for
			// extraction.
			all_solutions?: bool

			// Build Command
			build_command?: string | [...string]

			// Buildless
			//
			// Specify whether or not to extract the codebase without building
			// the code.
			buildless?: bool

			// .NET
			dotnet?: {
				// Arguments
				//
				// Specify a list of additional arguments to dotnet build.
				arguments?: [...string]

				// Version
				//
				// Specify the version of the .NET Core SDK to use.
				version?: string
				...
			}

			// Exclude
			//
			// Specify a list of files and folders to exclude from extraction.
			// Each path is specified by defining paths relative to LGTM_SRC.
			exclude?: [...string]

			// Filetypes
			//
			// Specify additional file types to extract.
			filetypes?: null | bool | number | string | [...] | {
				[string]: string
			}

			// Gradle
			gradle?: {
				// Version
				version?: number | string
				...
			}

			// Include
			//
			// Specify a list of files and folders to scan for files to
			// extract.
			include?: [...string]

			// Java Version
			//
			// Specify the Java version required to build the project.
			java_version?: number | string

			// Maven
			//
			// Specify Maven settings to use by specifying one or more of the
			// maven subproperties detailed below.
			maven?: {
				// Settings File
				//
				// Specify the path (absolute or relative) of a Maven settings
				// file to use.
				settings_file?: string

				// Toolchains File
				//
				// Specify the path of a Maven toolchains file to use.
				toolchains_file?: string

				// Version
				//
				// Specify the required Maven version.
				version?: number | string
				...
			}

			// MSBuild
			msbuild?: {
				// Arguments
				//
				// Specify a list of additional arguments to MSBuild.
				arguments?: [...string]

				// Configuration
				//
				// Specify the MSBuild configuration to use, for example, debug or
				// release.
				configuration?: string

				// Platform
				//
				// Specify the platform to target, for example: x86, x64, or Any
				// CPU.
				platform?: string

				// Target
				//
				// Specify the MSBuild target.
				target?: string
				...
			}

			// NuGet Restore
			//
			// Specify whether or not to perform a NuGet restore for
			// extraction.
			nuget_restore?: bool

			// Properties Files
			//
			// Specify whether .properties files are extracted.
			properties_files?: bool

			// Solution
			//
			// Specify a list of one or more project or solution files for
			// extraction.
			solution?: [...string]

			// TypeScript
			//
			// Specify how TypeScript files should be extracted.
			typescript?: "none" | "basic" | "full"

			// XML Mode
			//
			// Specify how XML files should be extracted.
			xml_mode?: "all" | "default" | "disabled"
			...
		}

		// Configure
		//
		// Customizable step used only by C/C++ extraction.
		configure?: {
			// Command
			//
			// Override the default process by specifying a list of commands
			// to run to generate the build configuration.
			command?: null | [...string]
			...
		}

		// Python Setup
		//
		// This step is used only by Python blocks. It sets up the Python
		// interpreter and virtual environment, ready for the index step
		// to extract the codebase.
		python_setup?: {
			// Exclude Requirements
			//
			// Specify packages to exclude from extraction/analysis.
			exclude_requirements?: [...string]

			// Requirements
			//
			// Specify a list of pip packages to install. If any of these
			// packages cannot be installed, the extraction will fail.
			requirements?: [...string]

			// Requirement Files
			//
			// Specify a list of requirements text files to use to set up the
			// environment, or false for none.
			requirements_files?: bool | [...string]

			// Setup Python
			//
			// Specify a setup.py file to use to set up the environment, or
			// false for none.
			setup_py?: string

			// Version
			//
			// Override the version of the Python interpreter used for setup
			// and extraction.
			version?: number | string
			...
		}
		...
	}

	// Query
	#queryItem: {
		// ID
		//
		// Use to identify a specific query whose results you want to
		// include or exclude from display on LGTM.
		id?: string

		// Severity
		//
		// Use to specify a single level of severity (error, warning or
		// recommendation) for queries whose results you want to include
		// or exclude from display.
		severity?: string

		// Tags
		//
		// Use to specify one or more tags for queries whose results you
		// want to include or exclude from display.
		tags?: [...string]
		...
	}
	...
}

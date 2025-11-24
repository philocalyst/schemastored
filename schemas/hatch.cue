// Hatch
package mypackage

#Hatch: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/hatch.json")
	matchN(1, [{
		version?: _|_
		...
	}, {
		version!: {
			path!:    string
			pattern?: string
			...
		}
		...
	}, {
		version!: {
			source!: string
			...
		}
		...
	}]) & close({
		metadata?: #Metadata
		env?:      #CollectorEnv
		envs?:     #Envs
		build?:    #Build
		version?:  #Version
		publish?:  #Publish
	})

	// Artifact files
	//
	// List of glob patterns to include VCS-ignored files
	#Artifacts: [...string]

	// Build
	//
	// Build configuration
	#Build: matchN(>=1, [{
		"dev-mode-dirs"?: _|_
		...
	}, {
		"dev-mode-exact"?: _|_
		...
	}]) & {
		"ignore-vcs"?: #IgnoreVcs
		include?:      #Include
		exclude?:      #Exclude
		artifacts?:    #Artifacts

		// Excluding files outside packages
		//
		// Whether to only include non-artifact files in packages
		"only-packages"?: bool

		// Sources
		//
		// Rewrite relative paths
		sources?: matchN(>=1, [{
			[string]: string
		}, [...string]])

		// Skip excluded dirs
		//
		// Whether to skip excluded directories (for performance reasons)
		"skip-excluded-dirs"?: bool

		// Reproducible
		//
		// Whether to make the build reproducible
		reproducible?: bool

		// Output directory
		//
		// Directory to write build artifacts to
		directory?: string

		// Dev mode directories
		//
		// List of directories to add to PYTHONPATH in development mode
		"dev-mode-dirs"?: [...string]

		// Exact dev mode
		//
		// Whether to use an exact dev mode that doesn’t add whole
		// directories to PYTHONPATH
		"dev-mode-exact"?: bool
		targets?:          #CustomTargets
		hooks?:            #Hooks
		...
	}

	// CollectorEnv
	//
	// Environment collector plugin configuration
	#CollectorEnv: {
		// Collectors
		//
		// Custom environment collectors
		collectors?: [string]: {
			...
		}

		// Requires
		//
		// Required environment collectors for automatic management
		requires?: [...string]
		...
	}

	// CustomTargets
	//
	// Build targets
	#CustomTargets: [string]: #Target

	// Env
	#Env: {
		// Template
		//
		// Template environment to inherit from. Set to own name to make
		// self referential (disable inheritance from “default”)
		template?: string

		// Detached
		//
		// Make the environment self-referential and skip project install
		detached?: bool

		// Dependencies
		//
		// List of dependencies to install in the environment
		dependencies?: [...string]

		// Extra dependencies
		//
		// List of extra dependencies to install in the environment in
		// addition to the template environment’s dependencies
		"extra-dependencies"?: [...string]

		// Features (extras)
		//
		// List of optional dependency groups (extras) to install
		features?: [...string]

		// Dev mode
		//
		// Whether to install the project in development mode
		"dev-mode"?: bool

		// Skip install
		//
		// Whether to skip installing the project
		"skip-install"?: bool

		// Environment variables
		//
		// Environment variables to set
		"env-vars"?: [string]: string

		// Environment variable include
		//
		// Glob patterns of environment variables to include
		"env-include"?: [...string]

		// Environment variable exclude
		//
		// Glob patterns of environment variables to exclude
		"env-exclude"?: [...string]

		// Scripts
		//
		// Dictionary of scripts to run
		scripts?: [string]: matchN(>=1, [string, [...string]])

		// Pre-install commands
		//
		// List of commands to run before installing the project
		"pre-install-commands"?: [...string]

		// Post-install commands
		//
		// List of commands to run after installing the project
		"post-install-commands"?: [...string]

		// Python version
		//
		// Python version to use or an absolute path to a python
		// interpreter
		python?: string

		// Platforms
		//
		// List of platforms to build for
		platforms?: [...#Platform]

		// Description
		//
		// Description of the environment for the `env show` command
		description?: string

		// Type
		//
		// Type of environment. Without plugins, the only supported type
		// is "virtual"
		type?: string

		// Matrix
		//
		// Matrix of environments
		matrix?: [...{
			[string]: [...string]
		}]

		// Matrix name format
		//
		// Format string for matrix names, supporting {variable} and
		// {value} placeholders
		"matrix-name-format"?: string
		overrides?:            #Overrides

		// Requires
		//
		// Required environment plugins
		requires?: [...string]
		...
	}

	// Envs
	//
	// Dictionary of environments
	#Envs: [string]: #Env

	// Exclude files
	//
	// List of glob patterns to exclude files
	#Exclude: [...string]

	// Format
	//
	// Options for static analysis and formatting
	#Format: {
		// Config-Path
		//
		// Path to default configuration
		"config-path"?: string
		...
	}

	// Build hook
	#Hook: {
		// Dependencies
		//
		// Additional dependencies installed in the build environment
		dependencies?: [...string]

		// Require runtime dependencies
		//
		// Whether to install the project’s runtime dependencies
		"require-runtime-dependencies"?: bool

		// Required runtime features
		//
		// A list of the project’s runtime features to install
		"require-runtime-features"?: [...string]

		// Conditional execution
		//
		// Whether to enable current hook (disable to control activation
		// using environment variables)
		"enable-by-default"?: bool
		...
	}

	// Hooks
	//
	// Build hooks
	#Hooks: [string]: #Hook

	// Ignore VCS in file selection
	//
	// Whether to ignore VCS .*ignore files and include those files by
	// default
	#IgnoreVcs: bool

	// Include files
	//
	// List of glob patterns to include files
	#Include: [...string]

	// Metadata
	//
	// Metadata for the project
	#Metadata: {
		// Allow-Direct-References
		//
		// Whether to allow direct references
		"allow-direct-references"?: bool

		// Allow-Ambiguous-Features
		//
		// Whether to allow ambiguous features
		"allow-ambiguous-features"?: bool
		...
	}

	// Only include specific paths
	//
	// List of relative paths to directories or files to include,
	// preventing directory traversal from project root. This option
	// overrides any include patterns.
	#OnlyInclude: [...string]

	// Override
	//
	// TODO
	#Override: _

	// Overrides
	//
	// Overrides depending on things like platform, matrix variables,
	// or environment variables
	#Overrides: {
		platform?: {
			[#Platform & string]: _
		} & {
			[string]: #Override
		}

		{[=~"env|matrix|name" & !~"^(platform)$"]: [string]: #Override}
		...
	}

	#Platform: "linux" | "windows" | "macos"

	// Publish
	//
	// Publish configuration
	#Publish: {
		index?: #PublishIndex
		...
	}

	// PublishIndex
	//
	// Publishing index configuration
	#PublishIndex: {
		// Confirmation
		//
		// Ask for confirmation when publishing to index
		disable?: bool

		// Repositories
		//
		// Define named repositories to publish to
		repos?: {
			main?: _|_
			test?: _|_
			{[!~"^(main|test)$"]: {
				url?: string, ...
			}}
		}
		...
	}

	// Target
	#Target: {
		"ignore-vcs"?:   #IgnoreVcs
		include?:        #Include
		exclude?:        #Exclude
		artifacts?:      #Artifacts
		"only-include"?: #OnlyInclude

		// Dependencies
		//
		// Additional dependencies to install in the environment
		dependencies?: [...string]

		// Require runtime dependencies
		//
		// Whether to install the project’s runtime dependencies
		"require-runtime-dependencies"?: bool

		// Required runtime features
		//
		// A list of the project’s runtime features to install
		"require-runtime-features"?: [...string]

		// Versions
		//
		// List of versions to build
		versions?: [...string]

		// Packages
		//
		// List of packages to build
		packages?: [...string]

		// Force include
		//
		// Whether to force include files
		"force-include"?: [string]: string

		// Only packages
		//
		// Whether to only include non-artifact files in packages
		"only-packages"?: bool

		// Sources
		//
		// Rewrite relative paths
		sources?: [string]: string
		...
	}

	// Version
	//
	// Version configuration
	#Version: {
		// Path
		//
		// A relative path to a file containing the project version
		path?: string

		// Pattern
		//
		// A regex pattern to extract the version
		pattern?: string

		// Source
		//
		// A source to use for retrieving and updating the version.
		source?: string
		...
	}
}

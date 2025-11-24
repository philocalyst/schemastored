// JSON Schema for JSDoc configuration files
package mypackage

import "list"

#Jsdoc_1_0_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/jsdoc-1.0.0.json")

	// Configuring plugins
	//
	// Enables plugins for JSDoc
	plugins?: [...]

	// Specifying recursion depth
	//
	// Controls recursion depth for source files and tutorials
	recurseDepth?: int

	// Specifying input files
	//
	// Determines the set of input files
	source?: close({
		// Input files paths
		//
		// An array of paths to input files
		include?: [...]

		// Input files exclusion paths
		//
		// An array of paths to exclude from input
		exclude?: [...]

		// Inclusion RegExp
		//
		// Forces input filenames to match regular expression
		includePattern?: string

		// Exclusion RegExp
		//
		// Forces input filenames to match regular expression
		excludePattern?: string
	})

	// Specifying source type
	//
	// Determines how input files are parsed
	sourceType?: "module" | "script"

	// Incorporating CLI options
	//
	// Determines flags that `jsdoc` command will be invoked with
	opts?: close({
		// Symbol access
		//
		// Only display symbols with the given `access` property
		access?: "all" | "private" | "protected" | "public" | "undefined"

		// Log debug info
		//
		// Log information that can help debug issues in JSDoc itself
		debug?: bool

		// Output folder
		//
		// The path to the output folder for the generated documentation
		destination?: string

		// Input files encoding
		//
		// Assume this encoding when reading all source files
		encoding?: string

		// Package
		//
		// The `package.json` file that contains the project name,
		// version, and other details
		package?: string

		// Pedantic
		//
		// Treat errors as fatal errors, and treat warnings as errors
		pedantic?: bool

		// README.md
		//
		// The README.md file to include in the generated documentation
		readme?: string

		// Recurse to subdirectories
		//
		// Recurses to subdirectories when searching input files
		recurse?: bool

		// Output template
		//
		// The path to the template to use for generating output
		template?: string

		// Run tests
		//
		// Run JSDoc's test suite, and print the results to the console
		test?: bool

		// Tutorials path
		//
		// Directory in which JSDoc should search for tutorials
		tutorials?: string
	})

	// Configuring tags and tag dictionaries
	//
	// Controls allowed JSDoc tags and their interpretation
	tags?: close({
		// Unknown tags
		//
		// Determines how to handle unrecognized tags
		allowUnknownTags?: bool | list.UniqueItems() & [...string]

		// JSDoc dictionaries
		//
		// Controls which tags JSDoc recognizes and how they are
		// interpreted
		dictionaries?: [..."jsdoc" | "closure"]
	})

	// Configuring templates
	//
	// Affects the appearance and content of generated documentation
	templates?: {
		// @link URL
		//
		// Controls @link tag text rendering
		cleverLinks?: bool
		default?: null | bool | number | string | [...] | {
			// Showing the current date
			//
			// Controls if current date is displayed in the footer of
			// documentation
			includeDate?: bool

			// Overriding layout file
			//
			// Path to layout file to use for documentation template
			layoutFile?: string

			// Generating pretty-printed source files
			//
			// Disables pretty-printed source files
			outputSourceFiles?: bool

			// Copying static files
			staticFiles?: close({
				// An array of paths that should not be copied to the output
				// directory
				exclude?: [...string]

				// A regular expression indicating which files to skip
				excludePattern?: string

				// An array of paths whose contents should be copied to the output
				// directory
				include?: [...string]

				// A regular expression indicating which files to copy
				includePattern?: string
			})

			// Showing longnames
			//
			// Controls if shortened or longhand version of a symbol will be
			// shown in documentation
			useLongnameInNav?: bool
			...
		}

		// @link text
		//
		// Controls @link tag text rendering
		monospaceLinks?: bool
		...
	}
	...
}

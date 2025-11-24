// Nest CLI configuration
package mypackage

#Nest_cli: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/nest-cli.json")
	language?: string

	// Points at the collection of schematics used to generate
	// components. you generally should not change this value.
	collection?: string

	// Points at the root of the source code for the single project in
	// standard mode structures, or the default project in monorepo
	// mode structures.
	sourceRoot?: string

	// The entry file where 'nest start' work with. Default to 'main'.
	entryFile?: string

	// (monorepo only) For a monorepo mode structure, this value is
	// always true.
	monorepo?: bool

	// (monorepo only) Points at the project root of the default
	// project.
	root?:            string
	compilerOptions?: #CompilerOptions
	generateOptions?: #GenerateOptions
	projects?: [string]: #ProjectConfiguration

	// Default import prefix for newly generated libraries.
	defaultLibraryPrefix?: string

	// For finer control, the element can be object.
	#AssetsOptions: string | close({
		// Glob-like file specifications for the assets to be distributed.
		include?: string

		// Glob-like file specifications for the assets to be excluded
		// from the include list.
		exclude?: string

		// A string specifying the path (relative to the root folder)
		// where the assets should be distributed. Defaults to the same
		// output directory configured for compiler output.
		outDir?: string

		// If true, run in watch mode watching specified assets. Setting
		// watchAssets in a top-level compilerOptions property overrides
		// any watchAssets settings within the assets property.
		watchAssets?: bool
	})

	// A map with keys specifying compiler options and values
	// specifying the option setting. See
	// https://docs.nestjs.com/cli/monorepo#global-compiler-options
	// for details
	#CompilerOptions: close({
		// (monorepo only) Points at the file containing the tsconfig.json
		// settings that will be used when nest build or nest start is
		// called without a project option (e.g., when the default
		// project is built or started). 'nest build' will not work as
		// expected without this file.
		tsConfigPath?: string
		builder?: matchN(>=1, ["tsc" | "webpack" | "swc", {
			// Builder to be used (tsc, webpack, swc). For details on how to
			// configure `SWC` see
			// https://docs.nestjs.com/recipes/swc#getting-started
			type?: "tsc" | "webpack" | "swc"
			options?: {
				// The directory to output files.
				outDir?: string

				// Array of filenames to be included.
				filenames?: [...string]

				// Whether to synchronize files or not.
				sync?: bool

				// Array of file extensions to be considered.
				extensions?: [...string]

				// Whether to copy files or not.
				copyFiles?: bool

				// Whether to include dotfiles or not.
				includeDotfiles?: bool

				// Whether to suppress logs or not.
				quiet?: bool

				// Whether to watch files for changes or not.
				watch?: bool

				// Path to SWC config file to use.
				swcrcPath?: string
				...
			}
			...
		}])

		// If true, enable type checking (when SWC is used). See
		// https://docs.nestjs.com/recipes/swc#type-checking for details.
		typeCheck?: bool

		// If true, use webpack compiler (deprecated option, use `builder`
		// instead). If false or not present, use tsc. In monorepo mode,
		// the default is true (use webpack), in standard mode, the
		// default is false (use tsc). See
		// https://docs.nestjs.com/cli/monorepo#cli-properties for
		// details.
		webpack?: bool

		// Points at a webpack options file. If not specified, Nest looks
		// for the file webpack.config.js.
		webpackConfigPath?: string
		plugins?: [...#PluginItems]

		// Enables automatically distributing non-TypeScript assets
		// whenever a compilation step begins (asset distribution does
		// not happen on incremental compiles in --watch mode). Accept
		// glob-like string and object. See
		// https://docs.nestjs.com/cli/monorepo#assets for details.
		assets?: [...#AssetsOptions]

		// If true, run in watch-mode, watching all non-TypeScript assets.
		// Setting watchAssets in a top-level compilerOptions property
		// overrides any watchAssets settings within the assets property.
		watchAssets?: bool

		// If true, whenever the compiler is invoked, it will first remove
		// the compilation output directory (as configured in
		// tsconfig.json, where the default is ./dist).
		deleteOutDir?: bool

		// If true, enables the shortcut `rs` to manually restart the
		// server.
		manualRestart?: bool
	})

	// Base directory
	#GenerateBaseDirOptions: string

	// If true, all generate commands will generate a flat structure
	#GenerateFlatOptions: bool

	// A map with keys specifying global generate options and values
	// specifying the option setting. See
	// https://docs.nestjs.com/cli/monorepo#global-generate-options
	// for details
	#GenerateOptions: close({
		spec?:    #GenerateSpecOptions
		flat?:    #GenerateFlatOptions
		baseDir?: #GenerateBaseDirOptions
	})

	// If the value is boolean, a value of true enables spec
	// generation by default and a value of false disables it. A flag
	// passed on the CLI command line overrides this setting, as does
	// a project-specific generateOptions setting (more below). If
	// the value is an object, each key represents a schematic name,
	// and the boolean value determines whether the default spec
	// generation is enabled / disabled for that specific schematic.
	// See
	// https://docs.nestjs.com/cli/monorepo#global-generate-options
	// for details.
	#GenerateSpecOptions: bool | close({
		// Generate spec file for application schematics or not.
		application?: bool

		// Disable spec file generation for class schematics.
		class?: bool

		// Alias for class
		cl?: bool

		// Generate spec file for configuration schematics or not.
		configuration?: bool

		// Alias for configuration
		config?: bool

		// Generate spec file for controller schematics or not.
		controller?: bool

		// Alias for controller
		co?: bool

		// Generate spec file for decorator schematics or not.
		decorator?: bool

		// Alias for decorator
		d?: bool

		// Generate spec file for filter schematics or not.
		filter?: bool

		// Alias for filter
		f?: bool

		// Generate spec file for gateway schematics or not.
		gateway?: bool

		// Alias for gateway
		ga?: bool

		// Generate spec file for guard schematics or not.
		guard?: bool

		// Alias for guard
		gu?: bool

		// Generate spec file for interceptor schematics or not.
		interceptor?: bool

		// Alias for interceptor
		in?: bool

		// Generate spec file for interface schematics or not.
		interface?: bool

		// Generate spec file for middleware schematics or not.
		middleware?: bool

		// Alias for middleware
		mi?: bool

		// Generate spec file for module schematics or not.
		module?: bool

		// Alias for module
		mo?: bool

		// Generate spec file for pipe schematics or not.
		pipe?: bool

		// Alias for pipe
		pi?: bool

		// Generate spec file for provider schematics or not.
		provider?: bool

		// Alias for provider
		pr?: bool

		// Generate spec file for resolver schematics or not.
		resolver?: bool

		// Alias for resolver
		r?: bool

		// Generate spec file for service schematics or not.
		service?: bool

		// Alias for resolver
		s?: bool

		// Generate spec file for library schematics or not.
		library?: bool

		// Alias for library
		lib?: bool

		// Generate spec file for sub-app schematics or not.
		"sub-app"?: bool

		// Alias for sub-app
		app?: bool

		// Generate spec file for resource schematics or not.
		resource?: bool

		// Alias for resource
		res?: bool
	})

	#GraphQLPluginOptions: {
		// (GraphQL Only) GraphQL types files suffix. Default value:
		// ['.input.ts', '.args.ts', '.entity.ts', '.model.ts']. See
		// https://docs.nestjs.com/graphql/cli-plugin#using-the-cli-plugin
		// for details.
		typeFileNameSuffix?: [...]
		...
	}

	#PluginItems: string | {
		// The npm package name of the cli plugin, eg @nestjs/swagger.
		name?: string
		options?: matchN(>=1, [#PluginOptions, #GraphQLPluginOptions, #SwaggerPluginOptions])
		...
	}

	#PluginOptions: {
		// If set to true, plugin will generate descriptions and example
		// values for properties based on comments.
		introspectComments?: bool
		...
	}

	#ProjectConfiguration: close({
		type?:            string
		root?:            string
		entryFile?:       string
		sourceRoot?:      string
		compilerOptions?: #CompilerOptions
		generateOptions?: #GenerateOptions
	})

	#SwaggerPluginOptions: {
		// (Swagger Only) DTO (Data Transfer Object) files suffix. Default
		// value: ['.dto.ts', '.entity.ts']. See
		// https://docs.nestjs.com/openapi/cli-plugin#using-the-cli-plugin
		// for details
		dtoFileNameSuffix?: [...string]

		// (Swagger Only) Controller files suffix. See
		// https://docs.nestjs.com/openapi/cli-plugin#using-the-cli-plugin
		// for details
		controllerFileNameSuffix?: string

		// (Swagger Only) If set to true, the module will reuse
		// class-validator validation decorators (e.g. @Max(10) will add
		// max: 10 to schema definition). See
		// https://docs.nestjs.com/openapi/cli-plugin#using-the-cli-plugin
		// for details
		classValidatorShim?: bool

		// (Swagger Only) The property key to set the comment text to on
		// ApiProperty. See
		// https://docs.nestjs.com/openapi/cli-plugin#using-the-cli-plugin
		// for details
		dtoKeyOfComment?: string

		// (Swagger Only) The property key to set the comment text to on
		// ApiOperation. See
		// https://docs.nestjs.com/openapi/cli-plugin#using-the-cli-plugin
		// for details
		controllerKeyOfComment?: string
		...
	}
	...
}

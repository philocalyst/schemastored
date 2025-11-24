package mypackage

#Dart_build: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	#buildConfig

	#: "_listOfGlobs": [...string]

	// On which packages the builder is applied by default
	#autoApply: "none" | "dependents" | "all_packages" | "root_package"

	#buildConfig: close({
		targets?: {
			[#targetKey & string]: _
		} & {
			[string]: #buildTarget
		}
		builders?: {
			[#builderKey & string]: _
		} & {
			[string]: #builderDefinition
		}
		post_process_builders?: [string]: #postProcessBuilderDefinition
		global_options?: [string]:        #globalBuilderOptions
		additional_public_assets?: #."_listOfGlobs"
	})

	#buildTarget: close({
		auto_apply_builders?: bool
		builders?: {
			[#builderKey & string]: _
		} & {
			[string]: #targetBuilderConfig
		}
		dependencies?: [...#targetKey]
		sources?: #inputSet
	})

	// Whether the outputs should be stored in a hidden cache or in
	// the source directory.
	#buildTo: "cache" | "source"

	#builderDefinition: close({
		builder_factories?: [...string]
		import?: string
		build_extensions?: [string]: [...string]
		auto_apply?: #autoApply
		required_inputs?: [...string]
		runs_before?: #runsBefore
		applies_builders?: [...#builderKey]
		is_optional?: bool
		build_to?:    #buildTo
		defaults?:    #targetBuilderConfigDefaults

		// The name of the dart_library target that contains the import
		target?: string @deprecated()
	})

	// An identifier for a builder
	//
	// To construct a key, you join the package name and the builder
	// name with a colon.
	#builderKey: =~"^(?:\\w*:)?\\w+$"

	// Options to apply to a builder
	//
	// An arbitrary Map<String, dynamic> of configuration options
	// exposed by the individual builders. See the documentation for
	// the builder you are configuring for guidance.
	#builderOptions: {
		...
	}

	#globalBuilderOptions: close({
		options?:         #builderOptions
		dev_options?:     #builderOptions
		release_options?: #builderOptions
		runs_before?:     #runsBefore
	})

	#inputSet: matchN(1, [close({
		include?: #."_listOfGlobs"
		exclude?: #."_listOfGlobs"
	}), #."_listOfGlobs"])

	#postProcessBuilderDefinition: close({
		builder_factory?: string
		import?:          string
		input_extensions?: [...string]
		defaults?: #targetBuilderConfigDefaults
	})

	#runsBefore: [...#builderKey]

	#targetBuilderConfig: close({
		enabled?:         bool
		generate_for?:    #inputSet
		options?:         #builderOptions
		dev_options?:     #builderOptions
		release_options?: #builderOptions
	})

	#targetBuilderConfigDefaults: close({
		generate_for?:    #inputSet
		options?:         #builderOptions
		dev_options?:     #builderOptions
		release_options?: #builderOptions
	})

	// An identifier for a target
	//
	// A target key has two parts, a package and a name. They are
	// separated by a colon.
	#targetKey: =~"^(?:\\w+:)?\\w+|\\$default$"
}

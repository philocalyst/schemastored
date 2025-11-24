package mypackage

#Sponge_mixins: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/sponge-mixins.json")

	// The name of a parent configuration that options get inherited
	// from
	parent?: string

	// Target selector. Either the specifies the phase directly or use
	// "@env(PHASE)" separated by '&', '\', or ' '
	target?: string

	// Minimum version of the mixin subsystem required for this
	// configuration
	minVersion?: =~"^(\\d{1,5})(?:\\.(\\d{1,5})(?:\\.(\\d{1,5})(?:\\.(\\d{1,5}))?)?)?(-[a-zA-Z0-9_\\-]+)?$"

	// Minimum compatibility level required for mixins in this set
	compatibilityLevel?: string

	// Determines whether mixin failures in this configuration are
	// considered terminal and stop the game
	required?: bool

	// The priority of this configuration. Will be inherited if
	// smaller than 0
	priority?: int

	// Default mixin priority for this configuration. Will be
	// inherited if smaller than 0
	mixinPriority?: int

	// The target package where the mixin classes reside
	package!: string

	// Mixin classes to load in all environments. Class names get
	// prepended with the specified package
	mixins?: [...#mixin_class]

	// Mixin classes to load ONLY on client. Class names get prepended
	// with the specified package
	client?: [...#mixin_class]

	// Mixin classes to load ONLY on server. Class names get prepended
	// with the specified package
	server?: [...#mixin_class]

	// Sets whether targets' source files will be updated to the mixin
	// source file
	setSourceFile?: bool

	// The path to the reference map resource to use for this
	// configuration
	refmap?: string

	// Increases log detail level from DEBUG to INFO
	verbose?: bool

	// Name of the mixin config plugin to use for this config
	plugin?:     string
	injectors?:  #injector_options
	overwrites?: #overwrite_options

	// Injection options
	#injector_options: {
		// Sets the default minimum of injections that must be
		// successfully applied per injector
		defaultRequire?: int & >=0

		// Sets the default injector group
		defaultGroup?: string

		// Registers injection points for this configuration
		injectionPoints?: [...string]

		// Sets the maximum allowed number of opcodes that can be shifted
		// in @At annotations. This is hard capped at 5
		maxShiftBy?: int & >=0 & <=5
		...
	}

	// The dot-separated path to the mixin class relative to the
	// specified package. The class must be annotated with @Mixin
	#mixin_class: string

	// Overwrite options
	#overwrite_options: {
		// Sets whether the visibility of overwritten methods should be
		// conformed to the target class
		conformVisibility?: bool

		// Sets whether overwriting methods must explicitly be declared
		// through @Overwrite annotations
		requireAnnotations?: bool
		...
	}
	...
}

package mypackage

#Fabric_mod: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/fabric.mod.json")

	// The mod identifier
	id!: =~"^[a-z][a-z0-9-_]{1,63}$"

	// The mod version
	version!: string

	// The version of the fabric.mod.json schema
	schemaVersion!: 1 & int
	environment?:   #environment

	// The entrypoints used by this mod
	entrypoints?: {
		// The entrypoint for all environments (classes must implement
		// ModInitializer)
		main?: [...#entrypoint]

		// The entrypoint for the client environment (classes must
		// implement ClientModInitializer)
		client?: [...#entrypoint]

		// The entrypoint for the server environment (classes must
		// implement DedicatedServerModInitializer)
		server?: [...#entrypoint]

		// The entrypoint called just before the game instance is created
		// (classes must implement PreLaunchEntrypoint)
		preLaunch?: [...#entrypoint]

		// The entrypoint for the data generator environment (classes must
		// implement DataGeneratorEntrypoint)
		"fabric-datagen"?: [...#entrypoint]

		// The entrypoint for the Game Test environment (classes must
		// implement FabricGameTest)
		"fabric-gametest"?: [...#entrypoint]
		{[!~"^(main|client|server|preLaunch|fabric-datagen|fabric-gametest)$"]: [...#entrypoint]}
	}

	// Contains an array of nestedJar objects
	jars?: [...#nestedJar]

	// A string→string dictionary, connecting namespaces to
	// LanguageAdapter implementations
	languageAdapters?: [string]: string
	mixins?: [...matchN(1, [string, {
		// Path to mixin file from the root of the JAR
		config?:      string
		environment?: #environment
		...
	}])]

	// Path to an access widener definition file
	accessWidener?: string

	// id→versionRange map for dependencies. Failure to meet these
	// causes a hard failure
	depends?: [string]: #versionRanges

	// id→versionRange map for dependencies. Failure to meet these
	// causes a soft failure (warning)
	recommends?: [string]: #versionRanges

	// id→versionRange map for dependencies. Are not matched and are
	// mainly used as metadata
	suggests?: [string]: #versionRanges

	// id→versionRange map for dependencies. A successful match causes
	// a soft failure (warning)
	conflicts?: [string]: #versionRanges

	// id→versionRange map for dependencies. A successful match causes
	// a hard failure
	breaks?: [string]: #versionRanges

	// Name of the mod
	name?: string

	// Description of the mod
	description?: string

	// The direct authorship information
	authors?: [...#person]

	// Contributors to this mod
	contributors?: [...#person]
	contact?: #contactInfo

	// The license the mod uses
	license?: matchN(1, [string, [...string]])
	icon?: matchN(1, [string, {
		[=~"^[1-9][0-9]*$"]: _
	} & {
		[string]: string
	}])

	// A map of namespace:id→value for custom data fields.
	custom?: {
		...
	}

	#contactInfo: {
		// Contact e-mail pertaining to the mod
		email?: string

		// IRC channel pertaining to the mod. Must be of a valid URL
		// format
		irc?: string

		// Project or user homepage. Must be a valid HTTP/HTTPS address
		homepage?: string

		// Project issue tracker. Must be a valid HTTP/HTTPS address
		issues?: string

		// Project source code repository. Must be a valid URL
		sources?: string
		{[!~"^(email|irc|homepage|issues|sources)$"]: string}
	}

	#entrypoint: matchN(1, [{
		// The language adapter to use
		adapter?: string

		// The entrypoint function or class
		value!: string
		...
	}, string])

	// The environment where this mod will be loaded
	#environment: "*" | "client" | "server"

	#nestedJar: {
		// A string value pointing to a path from the root of the JAR to a
		// nested JAR which should be loaded alongside the outer mod JAR
		file!: string
		...
	}

	#person: matchN(1, [string, {
		// The name of the person
		name!:    string
		contact?: #contactInfo
		...
	}])

	// A version range that matches versions. The following variants
	// are supported:
	//
	// - A single asterisk matches any version.
	// - Ranges following NPM semver specification including >=, >, =,
	// <, <=, X-ranges (1.x), tilde ranges (fixed minor) and caret
	// ranges (fixed major).
	// - Additionally exact string matches will always be performed.
	#versionRange: string

	#versionRanges: matchN(1, [#versionRange, [...#versionRange]])
	...
}

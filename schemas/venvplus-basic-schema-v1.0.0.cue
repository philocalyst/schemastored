package mypackage

#Venvplus_basic_schema_v1_0_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	_#defs."/definitions/ac0b4/full"

	// Offline config
	//
	// Settings for offline mode
	_#defs: "/definitions/29dc9/full": close({
		// List of offline source files. A reference to a channel mapping
		// set can be specified.
		"source-files"!: [..._#defs."/definitions/908d2/full"]

		// Processing sequence of the offline sources.
		// "timestamp-only": The offline sources are processed according
		// to their timestamp, date and time are irrelevant.
		// "date-and-time": The offline sources are processed according to
		// date/time and the time stamp. Only available if all sources
		// have absolute time stamps.
		// "source-file-sequence": The offline sources are replayed in the
		// order in which they are given in "source-files".
		"processing-sequence"?: "timestamp-only" | "date-and-time" | "source-file-sequence"
	})

	_#defs: "/definitions/908d2/full": close({
		"file-path"!: matchN(1, [_#defs."/definitions/e0f9d/full", [..._#defs."/definitions/e0f9d/full"]])
	})

	// Version
	//
	// Json schema version for the venvplus-basic configuration file.
	// Acceptance criteria: equal major version, less/equal minor and
	// patch version.
	_#defs: "/definitions/ab738/full": "1.0.0"

	// venvplus-basic schema
	_#defs: "/definitions/ac0b4/full": close({
		version!:          _#defs."/definitions/ab738/full"
		"offline-config"?: _#defs."/definitions/29dc9/full"
	})

	// Absolute or relative path to a logging file (.blf). Relative
	// path specifications are resolved relative to the configuration
	// file.
	_#defs: "/definitions/e0f9d/full": =~"^.*\\.[bB][lL][fF]$" & string
}

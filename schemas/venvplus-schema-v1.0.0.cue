package mypackage

#Venvplus_schema_v1_0_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	_#defs."/definitions/92ca5/full"

	_#defs: "/definitions/1b26c/full": =~"^((LIN)([1-9]|[1-9][0-9]|1[0-9][0-9]|2[0-4][0-9]|25[0-5]))$"

	// Channel mappings
	//
	// List of channel mappings.
	_#defs: "/definitions/54ff4/full": [..._#defs."/definitions/fe601/full"]

	_#defs: "/definitions/56e73/full": =~"^((Eth)([1-9]|[12][0-9]|3[0-2]))$"

	// venvplus schema
	_#defs: "/definitions/92ca5/full": close({
		version!:          _#defs."/definitions/f427d/full"
		"offline-config"?: _#defs."/definitions/f631a/full"
	})

	_#defs: "/definitions/9a523/full": =~"^[a-zA-Z_][a-zA-Z0-9_]*$"

	_#defs: "/definitions/a8944/full": =~"^((FlexRay)([1-9]|[12][0-9]|3[0-2]))$"

	_#defs: "/definitions/a91e9/full": close({
		"file-path"!: matchN(1, [_#defs."/definitions/e0f9d/full", [..._#defs."/definitions/e0f9d/full"]])
		"channel-mapping"?: _#defs."/definitions/9a523/full"
	})

	_#defs: "/definitions/d9e2f/full": =~"^((CAN)([1-9]|[1-9][0-9]|1[0-9][0-9]|2[0-4][0-9]|25[0-5]))$"

	// Absolute or relative path to a logging file (.blf). Relative
	// path specifications are resolved relative to the configuration
	// file.
	_#defs: "/definitions/e0f9d/full": =~"^.*\\.[bB][lL][fF]$" & string

	// Version
	//
	// Json schema version for the venvplus configuration file.
	// Acceptance criteria: equal major version, less/equal minor and
	// patch version.
	_#defs: "/definitions/f427d/full": "1.0.0"

	// Offline config
	//
	// Settings for offline mode
	_#defs: "/definitions/f631a/full": close({
		// List of offline source files. A reference to a channel mapping
		// set can be specified.
		"source-files"!: [..._#defs."/definitions/a91e9/full"]

		// Processing sequence of the offline sources.
		// "timestamp-only": The offline sources are processed according
		// to their timestamp, date and time are irrelevant.
		// "date-and-time": The offline sources are processed according to
		// date/time and the time stamp. Only available if all sources
		// have absolute time stamps.
		// "source-file-sequence": The offline sources are replayed in the
		// order in which they are given in "source-files".
		"processing-sequence"?:     "timestamp-only" | "date-and-time" | "source-file-sequence"
		"channel-mappings"?:        _#defs."/definitions/54ff4/full"
		"default-channel-mapping"?: _#defs."/definitions/9a523/full"
	})

	// Channel mapping
	//
	// A channel mapping for one or more offline sources.
	_#defs: "/definitions/fe601/full": close({
		name!: _#defs."/definitions/9a523/full"

		// The default mapping of a channel if not explicitly mapped.
		"default-mapping"?: matchN(1, ["as-in-original", "ignore-all"])

		// Explicit mappings
		//
		// The explicitly mapped channels. Overwrites the default mapping
		// for the source.
		mappings?: [...matchN(>=1, [close({
			// The source application channel for a given network type from
			// the replayed file.
			"source-channel"!: matchN(>=1, [_#defs."/definitions/d9e2f/full", _#defs."/definitions/1b26c/full", _#defs."/definitions/a8944/full"])
			"target-network"!: _#defs."/definitions/9a523/full"
		}), close({
			"source-channel"!: _#defs."/definitions/56e73/full"
			"target-network"!: _#defs."/definitions/9a523/full"
			"target-port"?:    _#defs."/definitions/9a523/full"
		}), close({
			// The source network name. Only works if the replay file was
			// created by CANoe and contains the relevant metadata.
			"source-network"!: string

			// The target network name.
			"target-network"!: _#defs."/definitions/9a523/full"
			"target-port"?:    _#defs."/definitions/9a523/full"
		}), close({
			// The ignored source channel
			"ignore-source-channel"!: matchN(1, [_#defs."/definitions/d9e2f/full", _#defs."/definitions/1b26c/full", _#defs."/definitions/a8944/full", _#defs."/definitions/56e73/full"])
		}), close({
			// The ignored source network name. Only works if the replay file
			// was created by CANoe and contains the relevant metadata.
			"ignore-source-network"!: string
		})])]
	})
}

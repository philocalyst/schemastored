package mypackage

#Venvironment_basic_schema_v2_1_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	_#defs."/definitions/7676f/full"

	// User files
	//
	// Absolute or relative path to user files that can be
	// read/written by CAPL/.NET Scripts. Relative path
	// specifications are resolved relative to the defining
	// configuration file.
	_#defs: "/definitions/07a14/full": close({
		"file-path"!: matchN(>=1, [string, [...string]])
	})

	// Absolute or relative path to a SIL Kit config file (.yaml or
	// .json). Relative path specifications are resolved relative to
	// the configuration file.
	_#defs: "/definitions/0a5c9/full": matchN(>=1, [=~"^.*\\.[yY][aA][mM][lL]$", =~"^.*\\.[jJ][sS][oO][nN]$"])

	// Global Settings
	//
	// Global settings for all scenarios.
	_#defs: "/definitions/11d8e/full": close({
		// Time source for the simulation. Operate without hardware and
		// simulate all buses completely.
		// 'internal-realtime': The time response of the measurement (time
		// basis) is controlled internally.
		// 'external-software': The time response of the measurement (time
		// basis) is controlled by an external program.
		"time-source"?: "internal-realtime" | "external-software"
	})

	// Reference to external datasource files (.vcdl/.vcodm). Absolute
	// or relative path. Relative path specifications are resolved
	// relative to the defining configuration file.
	_#defs: "/definitions/1440f/full": matchN(>=1, [=~"^.*\\.[vV][cC][dD][lL]$", =~"^.*\\.[vV][cC][oO][dD][mM]$"])

	// Advanced logging configurations.
	_#defs: "/definitions/17c8c/full": close({
		"warn-overwritten-log-file"?: bool
		"show-error-on-data-loss"?:   bool
	})

	// Absolute or relative path to a source file of a functional
	// mockup unit (.fmu). Relative path specifications are resolved
	// relative to the defining configuration file.
	_#defs: "/definitions/503be/full": =~"^.*\\.[Ff][Mm][Uu]$" & string

	_#defs: "/definitions/59271/full": matchN(>=1, [_#defs."/definitions/1440f/full", [..._#defs."/definitions/1440f/full"]])

	// SIL Kit
	//
	// SIL Kit settings.
	_#defs: "/definitions/5d5f2/full": close({
		// The URI of the registry.
		"registry-uri"?: =~"^[^:]+://[^:/]+(:[0-9]+)?(/[^?#/]+)*(\\?([^=#&]+=[^=#&]+)(&([^=#&]+=[^=#&]+))*)?(#.+)?" & string

		// Name used by the simulation tool to join a simulation as a
		// participant at the start of a measurement.
		"participant-name"!: string
		"config-file-path"?: _#defs."/definitions/0a5c9/full"

		// Time length of a single simulation step. Valid only for the
		// time-source "external-software".
		"simulation-step-in-micro-sec"?: int & >=0 & <=9223372036854775

		// Maximum waiting time for the other simulation participants.
		// Valid only for the time-source "external-software".
		"life-cycle-event-timeout-in-sec"?: int & >=0 & <=9223372036
	})

	// Datasources
	//
	// The definition of datasources used by application models.
	_#defs: "/definitions/63f09/full": close({
		"input-files"?: [...close({
			"file-path"!: _#defs."/definitions/59271/full"
		})]
	})

	// User Files
	//
	// List of user files.
	_#defs: "/definitions/67623/full": [..._#defs."/definitions/07a14/full"]

	// venvironment-basic schema
	_#defs: "/definitions/7676f/full": close({
		version!:                   _#defs."/definitions/be664/full"
		includes?:                  _#defs."/definitions/85495/full"
		"global-settings"?:         _#defs."/definitions/11d8e/full"
		"system-variables"?:        _#defs."/definitions/b6d06/full"
		datasources?:               _#defs."/definitions/63f09/full"
		"user-files"?:              _#defs."/definitions/67623/full"
		"functional-mockup-units"?: _#defs."/definitions/f9c04/full"
		"sil-kit"?:                 _#defs."/definitions/5d5f2/full"
		logging?:                   _#defs."/definitions/7b0d8/full"
	})

	// Logging Block
	//
	// Configuration of the logging for the environment.
	_#defs: "/definitions/7b0d8/full": close({
		"file-name"!: _#defs."/definitions/b8ec5/full"
		"logging-events"?: [..."application-layer" | "bus" | "diagnostic" | "internal" | "statistic" | "system-variable" | "test"]
		advanced?: _#defs."/definitions/17c8c/full"
	})

	// Include files
	//
	// Include a different file (similar to #include of the c
	// preprocessor). The order of includes does not matter. Circular
	// / multiple includes are resolved correctly.
	_#defs: "/definitions/85495/full": matchN(1, [_#defs."/definitions/85495/local/one", [..._#defs."/definitions/85495/local/one"]])

	_#defs: "/definitions/85495/local/one": =~"\\.([Yy][Aa]?[Mm][Ll]|[Jj][Ss][Oo][Nn])$"

	// Absolute or relative path to a vsysvar file. Relative path
	// specifications are resolved relative to the configuration
	// file.
	_#defs: "/definitions/94751/full": =~"^.*\\.[vV][sS][yY][sS][vV][aA][rR]$" & string

	// Functional mockup unit
	//
	// Represents a functional mockup unit used in a scenario.
	_#defs: "/definitions/9652c/full": matchN(>=1, [close({
		"file-path"!:       _#defs."/definitions/503be/full"
		"stepsize-in-sec"!: _#defs."/definitions/9652c/local/stepsize-in-sec"
		"debug-output"?:    _#defs."/definitions/9652c/local/debug-output"
	}), close({
		"file-path"!:              _#defs."/definitions/503be/full"
		"stepsize-in-sec"!:        _#defs."/definitions/9652c/local/stepsize-in-sec"
		"debug-output"?:           _#defs."/definitions/9652c/local/debug-output"
		"active-model-variables"!: _#defs."/definitions/9652c/local/active-model-variables"
	}), close({
		"file-path"!:                _#defs."/definitions/503be/full"
		"stepsize-in-sec"!:          _#defs."/definitions/9652c/local/stepsize-in-sec"
		"debug-output"?:             _#defs."/definitions/9652c/local/debug-output"
		"inactive-model-variables"!: _#defs."/definitions/9652c/local/inactive-model-variables"
	})])

	// List of the FMU variables which should be exported
	_#defs: "/definitions/9652c/local/active-model-variables": [...string]

	// Is the debug output active.
	_#defs: "/definitions/9652c/local/debug-output": bool

	// List of the FMU variables which should be excluded from the
	// export
	_#defs: "/definitions/9652c/local/inactive-model-variables": [...string]

	// Step size in seconds.
	_#defs: "/definitions/9652c/local/stepsize-in-sec": >=0 & <=10000

	// System variables
	//
	// Absolute or relative path to an external file containing system
	// variables. Relative path specifications are resolved relative
	// to the defining configuration file.
	_#defs: "/definitions/9f6ed/full": close({
		"file-path"!: matchN(>=1, [_#defs."/definitions/94751/full", [..._#defs."/definitions/94751/full"]])
	})

	// System Variables
	//
	// A lists of system variables to be used by the simulation.
	_#defs: "/definitions/b6d06/full": [..._#defs."/definitions/9f6ed/full"]

	// Name of a blf file, supporting the field codes: {ComputerName},
	// {LocalTime}, {MeasurementIndex}, {MeasurementStart},
	// {IncSize|001|100MB} and {IncTime|001|01h00m}.
	_#defs: "/definitions/b8ec5/full": string & string

	// Version
	//
	// Json schema version for the vEnvironment-Basic configuration
	// file. Acceptance criteria: equal major version, less/equal
	// minor and patch version.
	_#defs: "/definitions/be664/full": "2.1.0"

	// Functional mockup units
	//
	// List of functional mockup units.
	_#defs: "/definitions/f9c04/full": [..._#defs."/definitions/9652c/full"]
}

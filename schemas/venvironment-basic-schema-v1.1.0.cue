package mypackage

#Venvironment_basic_schema_v1_1_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	_#defs."/definitions/aab8d/full"

	// Absolute or relative path to a SIL Kit config file (.yaml or
	// .json). Relative path specifications are resolved relative to
	// the configuration file.
	_#defs: "/definitions/0a5c9/full": matchN(>=1, [=~"^.*\\.[yY][aA][mM][lL]$", =~"^.*\\.[jJ][sS][oO][nN]$"])

	// Reference to external datasource files (.vcdl/.vcodm). Absolute
	// or relative path. Relative path specifications are resolved
	// relative to the defining configuration file.
	_#defs: "/definitions/1440f/full": matchN(>=1, [=~"^.*\\.[vV][cC][dD][lL]$", =~"^.*\\.[vV][cC][oO][dD][mM]$"])

	// Functional mockup units
	//
	// List of functional mockup units.
	_#defs: "/definitions/28dd9/full": [..._#defs."/definitions/5e98c/full"]

	// Absolute or relative path to a source file of a functional
	// mockup unit (.fmu). Relative path specifications are resolved
	// relative to the defining configuration file.
	_#defs: "/definitions/503be/full": =~"^.*\\.[Ff][Mm][Uu]$" & string

	_#defs: "/definitions/59271/full": matchN(>=1, [_#defs."/definitions/1440f/full", [..._#defs."/definitions/1440f/full"]])

	// Functional mockup unit
	//
	// Represents a functional mockup unit used in a scenario
	_#defs: "/definitions/5e98c/full": matchN(>=1, [close({
		"file-path"!:       _#defs."/definitions/503be/full"
		"stepsize-in-sec"!: _#defs."/definitions/5e98c/local/stepsize-in-sec"
		"debug-output"?:    _#defs."/definitions/5e98c/local/debug-output"
	}), close({
		"file-path"!:              _#defs."/definitions/503be/full"
		"stepsize-in-sec"!:        _#defs."/definitions/5e98c/local/stepsize-in-sec"
		"debug-output"?:           _#defs."/definitions/5e98c/local/debug-output"
		"active-model-variables"!: _#defs."/definitions/5e98c/local/active-model-variables"
	}), close({
		"file-path"!:                _#defs."/definitions/503be/full"
		"stepsize-in-sec"!:          _#defs."/definitions/5e98c/local/stepsize-in-sec"
		"debug-output"?:             _#defs."/definitions/5e98c/local/debug-output"
		"inactive-model-variables"!: _#defs."/definitions/5e98c/local/inactive-model-variables"
	})])

	// List of the FMU variables which should be exported
	_#defs: "/definitions/5e98c/local/active-model-variables": [...string]

	// Are the debug outputs on
	_#defs: "/definitions/5e98c/local/debug-output": bool

	// List of the FMU variables which should be excluded from the
	// export
	_#defs: "/definitions/5e98c/local/inactive-model-variables": [...string]

	// step size in seconds
	_#defs: "/definitions/5e98c/local/stepsize-in-sec": >=0 & <=1.79769e+308

	// Version
	//
	// Json schema version for the vEnvironment-Basic configuration
	// file. Acceptance criteria: equal major version, less/equal
	// minor and patch version.
	_#defs: "/definitions/61417/full": "1.1.0"

	// Datasources
	//
	// The definition of datasources used by application models.
	_#defs: "/definitions/63f09/full": close({
		"input-files"?: [...close({
			"file-path"!: _#defs."/definitions/59271/full"
		})]
	})

	// Include files
	//
	// Include a different file (similar to #include of the c
	// preprocessor). The order of includes does not matter. Circular
	// / multiple includes are resolved correctly.
	_#defs: "/definitions/85495/full": matchN(1, [_#defs."/definitions/85495/local/one", [..._#defs."/definitions/85495/local/one"]])

	_#defs: "/definitions/85495/local/one": =~"\\.([Yy][Aa]?[Mm][Ll]|[Jj][Ss][Oo][Nn])$"

	// SIL Kit
	//
	// SIL Kit settings.
	_#defs: "/definitions/913f7/full": close({
		// registry URI
		"registry-uri"?: =~"^[^:]+://[^:/]+(:[0-9]+)?(/[^?#/]+)*(\\?([^=#&]+=[^=#&]+)(&([^=#&]+=[^=#&]+))*)?(#.+)?" & string

		// Name used by CANoe4SW to join a simulation as a participant at
		// the start of a measurement.
		"participant-name"!: string
		"config-file-path"?: _#defs."/definitions/0a5c9/full"
	})

	// Absolute or relative path to a vsysvar file. Relative path
	// specifications are resolved relative to the configuration
	// file.
	_#defs: "/definitions/94751/full": =~"^.*\\.[vV][sS][yY][sS][vV][aA][rR]$" & string

	// System variables
	//
	// Absolute or relative path to an external file containing system
	// variables. Relative path specifications are resolved relative
	// to the defining configuration file.
	_#defs: "/definitions/9f6ed/full": close({
		"file-path"!: matchN(>=1, [_#defs."/definitions/94751/full", [..._#defs."/definitions/94751/full"]])
	})

	// venvironment-basic schema
	_#defs: "/definitions/aab8d/full": close({
		version!:                   _#defs."/definitions/61417/full"
		includes?:                  _#defs."/definitions/85495/full"
		datasources?:               _#defs."/definitions/63f09/full"
		"functional-mockup-units"?: _#defs."/definitions/28dd9/full"
		"sil-kit"?:                 _#defs."/definitions/913f7/full"
		"system-variables"?:        _#defs."/definitions/b6d06/full"
		logging?:                   _#defs."/definitions/d3026/full"
	})

	// System Variables
	//
	// A lists of system variables to be used by the simulation.
	_#defs: "/definitions/b6d06/full": [..._#defs."/definitions/9f6ed/full"]

	// Name of a blf file, supporting the field codes: {ComputerName},
	// {LocalTime}, {MeasurementIndex}, {MeasurementStart},
	// {IncSize|001|100MB} and {IncTime|001|01h00m}.
	_#defs: "/definitions/b8ec5/full": string & string

	// Advanced logging configurations
	_#defs: "/definitions/cb820/full": close({
		"warn-overwritten-log-file"?: bool
		"show-error-on-data-loss"?:   bool
	})

	// Logging Block
	//
	// Configuration of the standalone logging block.
	_#defs: "/definitions/d3026/full": close({
		"file-name"!: _#defs."/definitions/b8ec5/full"
		"logging-events"?: [..."bus" | "diagnostic" | "internal" | "statistic" | "system-variable" | "test"]
		advanced?: _#defs."/definitions/cb820/full"
	})
}

package mypackage

import "math"

#Venvironment_basic_schema_v3_2_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	_#defs."/definitions/b5051/full"

	// User Files
	//
	// List of user files.
	_#defs: "/definitions/00ea9/full": [..._#defs."/definitions/f05e7/full"]

	// Logging Block
	//
	// Configuration of the logging.
	_#defs: "/definitions/031ab/full": close({
		"file-name"!: _#defs."/definitions/bd3f9/full"

		// List of event types to be logged.
		"logging-events"?: [..."application-layer" | "bus" | "diagnostic" | "internal" | "statistic" | "system-variable" | "test"]
		advanced?:       _#defs."/definitions/186fc/full"
		"test-trigger"?: _#defs."/definitions/51fe4/full"
	})

	// Absolute or relative path to a system variable file
	// (.vsysvar/.xml). Relative path specifications are resolved
	// relative to the configuration file.
	_#defs: "/definitions/13681/full": matchN(>=1, [=~"^.*\\.[vV][sS][yY][sS][vV][aA][rR]$", =~"^.*\\.[xX][mM][lL]$"])

	// Absolute or relative path to a symbol mapping file (.vmap).
	// Relative path specifications are resolved relative to the
	// configuration file.
	_#defs: "/definitions/15ac2/full": =~"^.*\\.[vV][mM][aA][pP]$" & string

	// Advanced logging configurations.
	_#defs: "/definitions/186fc/full": close({
		// Specifies whether a warning is shown at the start of
		// measurement before overwriting an existing logging file.
		"warn-overwritten-log-file"?: bool

		// Specifies whether an error is shown after the measurement if
		// data loss occurred during the measurement. Lines in the
		// logging file marked with a * as a special symbol have
		// corrupted lines around them.
		"show-error-on-data-loss"?: bool
	})

	// Absolute or relative path to a datasource file (.vcdl/.vcodm).
	// Relative path specifications are resolved relative to the
	// configuration file.
	_#defs: "/definitions/196f6/full": matchN(>=1, [=~"^.*\\.[vV][cC][dD][lL]$", =~"^.*\\.[vV][cC][oO][dD][mM]$"])

	_#defs: "/definitions/1b880/full": matchN(1, [_#defs."/definitions/196f6/full", [..._#defs."/definitions/196f6/full"]])

	// Version
	//
	// Schema version for the venvironment.yaml configuration file.
	// Acceptance criteria: equal major version, less/equal minor and
	// patch version.
	_#defs: "/definitions/3316c/full": "3.2.0"

	// System variables
	//
	// Describes a system variable file (.vsysvar/.xml).
	_#defs: "/definitions/4839f/full": close({
		"file-path"!: matchN(1, [_#defs."/definitions/13681/full", [..._#defs."/definitions/13681/full"]])
	})

	// System Variables
	//
	// A list of system variable files.
	_#defs: "/definitions/4c5be/full": [..._#defs."/definitions/4839f/full"]

	// Test trigger settings. The execution period of test elements
	// controls the start and stop of logging.
	_#defs: "/definitions/51fe4/full": close({
		// Scope of the test trigger, for each a logging file is created.
		scope!: "test-unit" | "test-implementation-entity" | "test-case"

		// List of test verdicts for which logging files will remain
		// stored.
		verdict?: [..."none" | "pass" | "inconclusive" | "fail" | "error-in-test-system"]

		// Time before triggering that should also be logged.
		"pre-trigger-time-ms"?: int & >=0 & <=21000000

		// Time after the triggered stopped that should also be logged.
		"post-trigger-time-ms"?: int & >=0 & <=21000000

		// Event buffer size for events pre-trigger-time-ms
		"buffer-size"?: int & >=1 & <=2097152
	})

	// Global Settings
	//
	// Global settings for all scenarios.
	_#defs: "/definitions/52870/full": close({
		"working-mode"?: _#defs."/definitions/99f4b/full"
	})

	// Functional mockup unit
	//
	// Defines a functional mockup unit (.fmu). By default, all the
	// fmu variables are activated.
	_#defs: "/definitions/5e57d/full": matchN(1, [close({
		"file-path"!:       _#defs."/definitions/b8dca/full"
		"stepsize-in-sec"!: _#defs."/definitions/5e57d/local/stepsize-in-sec"
		"debug-output"?:    _#defs."/definitions/5e57d/local/debug-output"
	}), close({
		"file-path"!:              _#defs."/definitions/b8dca/full"
		"stepsize-in-sec"!:        _#defs."/definitions/5e57d/local/stepsize-in-sec"
		"debug-output"?:           _#defs."/definitions/5e57d/local/debug-output"
		"active-model-variables"!: _#defs."/definitions/5e57d/local/active-model-variables"
	}), close({
		"file-path"!:                _#defs."/definitions/b8dca/full"
		"stepsize-in-sec"!:          _#defs."/definitions/5e57d/local/stepsize-in-sec"
		"debug-output"?:             _#defs."/definitions/5e57d/local/debug-output"
		"inactive-model-variables"!: _#defs."/definitions/5e57d/local/inactive-model-variables"
	})])

	// List of the FMU variables which should be exported
	_#defs: "/definitions/5e57d/local/active-model-variables": [...string]

	// Is the debug output active.
	_#defs: "/definitions/5e57d/local/debug-output": bool

	// List of the FMU variables which should be excluded from the
	// export
	_#defs: "/definitions/5e57d/local/inactive-model-variables": [...string]

	// Step size in seconds.
	_#defs: "/definitions/5e57d/local/stepsize-in-sec": >0 & math.MultipleOf(0.00001) & <=10000

	// SIL Kit
	//
	// SIL Kit settings.
	_#defs: "/definitions/647f7/full": close({
		// The URI of the registry.
		"registry-uri"?: =~"^[^:]+://[^:/]+(:[0-9]+)?(/[^?#/]+)*(\\?([^=#&]+=[^=#&]+)(&([^=#&]+=[^=#&]+))*)?(#.+)?" & string

		// Name used by the simulation tool to join a simulation as a
		// participant at the start of a measurement.
		"participant-name"!: string
		"config-file-path"?: _#defs."/definitions/a63a9/full"

		// Time length of a single simulation step. Valid only when
		// "time-source" is set to "external-software".
		"simulation-step-in-micro-sec"?: int & >=0 & <=9223372036854775

		// Maximum waiting time for the other simulation participants.
		// Valid only when "time-source" is set to "external-software".
		"life-cycle-event-timeout-in-sec"?: int & >=0 & <=9223372036
	})

	// Include files
	//
	// Include a different file (similar to #include of the c
	// preprocessor). The order of includes does not matter.
	// Circular/multiple includes are resolved correctly.
	_#defs: "/definitions/8e88e/full": matchN(1, [_#defs."/definitions/8e88e/local/one", [..._#defs."/definitions/8e88e/local/one"]])

	_#defs: "/definitions/8e88e/local/one": =~"\\.([Yy][Aa]?[Mm][Ll]|[Jj][Ss][Oo][Nn])$"

	// Global settings for the simulation working mode.
	//
	// Global settings for the simulation working mode.
	_#defs: "/definitions/99f4b/full": close({
		// Time source for the simulation.
		// "internal-realtime": The time response of the measurement (time
		// basis) is controlled internally.
		// "external-software": The time response of the measurement (time
		// basis) is controlled by an external program.
		"time-source"?: "internal-realtime" | "external-software"
	})

	// Absolute or relative path to a SIL Kit config file
	// (.yaml/.json). Relative path specifications are resolved
	// relative to the configuration file.
	_#defs: "/definitions/a63a9/full": matchN(>=1, [=~"^.*\\.[yY][aA][mM][lL]$", =~"^.*\\.[jJ][sS][oO][nN]$"])

	// Functional mockup units
	//
	// List of functional mockup units.
	_#defs: "/definitions/aa92d/full": [..._#defs."/definitions/5e57d/full"]

	// venvironment-basic schema
	_#defs: "/definitions/b5051/full": close({
		version!:                   _#defs."/definitions/3316c/full"
		datasources?:               _#defs."/definitions/dddd9/full"
		"functional-mockup-units"?: _#defs."/definitions/aa92d/full"
		"global-settings"?:         _#defs."/definitions/52870/full"
		includes?:                  _#defs."/definitions/8e88e/full"
		logging?:                   _#defs."/definitions/031ab/full"
		"sil-kit"?:                 _#defs."/definitions/647f7/full"
		"symbol-mappings"?:         _#defs."/definitions/d86e6/full"
		"system-variables"?:        _#defs."/definitions/4c5be/full"
		"user-files"?:              _#defs."/definitions/00ea9/full"
	})

	// Absolute or relative path to a functional mockup unit file
	// (.fmu). Relative path specifications are resolved relative to
	// the configuration file.
	_#defs: "/definitions/b8dca/full": =~"^.*\\.[Ff][Mm][Uu]$" & string

	// Name of a .blf file, supporting the field codes:
	// {ComputerName}, {LocalTime}, {MeasurementIndex},
	// {MeasurementStart}, {IncSize|001|100MB}, {IncTime|001|01h00m},
	// {IncTrigger|001}, {TriggerCondition} and
	// {IncTrigger|001}_{TriggerCondition}
	_#defs: "/definitions/bd3f9/full": string & string

	// System variables
	//
	// Describes a symbol mapping file (.vmap). Please ensure that the
	// mappings are valid for the environment. No symbol validation
	// will be performed.
	_#defs: "/definitions/c4c02/full": close({
		"file-path"!: matchN(1, [_#defs."/definitions/15ac2/full", [..._#defs."/definitions/15ac2/full"]])
	})

	// Symbol mappings
	//
	// List of symbol mapping files. Please ensure that the mappings
	// are valid for the environment. No symbol validation will be
	// performed.
	_#defs: "/definitions/d86e6/full": [..._#defs."/definitions/c4c02/full"]

	// Datasources
	//
	// List of datasources.
	_#defs: "/definitions/dddd9/full": [..._#defs."/definitions/f6303/full"]

	// User files
	//
	// Describes a user file that can be read/written by CAPL/.NET
	// scripts.
	_#defs: "/definitions/f05e7/full": close({
		// Absolute or relative path to a user file. Relative path
		// specifications are resolved relative to the configuration
		// file.
		"file-path"!: matchN(1, [string, [...string]])
	})

	// Datasources
	//
	// Defines datasources used by the application models
	// (.vcdl/.vcodm).
	_#defs: "/definitions/f6303/full": close({
		"file-path"!: _#defs."/definitions/1b880/full"
	})
}

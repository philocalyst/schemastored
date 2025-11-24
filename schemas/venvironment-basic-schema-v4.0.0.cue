package mypackage

import "math"

#Venvironment_basic_schema_v4_0_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	_#defs."/definitions/85afc/full"

	// User Files
	//
	// List of user files.
	_#defs: "/definitions/00ea9/full": [..._#defs."/definitions/f05e7/full"]

	// Version
	//
	// Schema version for the venvironment.yaml configuration file.
	// Acceptance criteria: equal major version, less/equal minor and
	// patch version.
	_#defs: "/definitions/02120/full": "4.0.0"

	// VIO System
	//
	// VIO System settings.
	_#defs: "/definitions/021c7/full": close({
		"file-path"!: _#defs."/definitions/9ff0e/full"

		// Absolute or relative path to the folder containing the Card
		// Capability Description files (.ccd) of the I/O cards. Relative
		// path specifications are resolved relative to the configuration
		// file.
		"ccd-folder"!: string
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

	// Global settings for the simulation working mode.
	//
	// Global settings for the simulation working mode.
	_#defs: "/definitions/2f0df/full": close({
		// Time source for the simulation.
		// "internal-realtime": The time response of the measurement (time
		// basis) is controlled internally.
		// "external-sil-kit" : The time response of the measurement (time
		// basis) is controlled by Vector SIL Kit.
		// "external-hardware": The time response of the measurement (time
		// basis) is controlled by external hardware.
		"time-source"?: "internal-realtime" | "external-sil-kit" | "external-hardware"
	})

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

	// Functional mockup units
	//
	// List of functional mockup units.
	_#defs: "/definitions/536be/full": [..._#defs."/definitions/8fe77/full"]

	// Global settings for .NET
	//
	// Global settings for .NET
	_#defs: "/definitions/62fe0/full": close({
		// The .NET target version.
		"target-version"?: "dotnet-8" | "dotnet-4.7"
	})

	// Logging Block
	//
	// Configuration of the logging.
	_#defs: "/definitions/67ba6/full": matchN(1, [close({
		"file-name"!:      _#defs."/definitions/bd3f9/full"
		"logging-events"?: _#defs."/definitions/e89c6/full"
		advanced?:         _#defs."/definitions/186fc/full"
	}), close({
		"file-name"!:      _#defs."/definitions/bd3f9/full"
		"logging-events"?: _#defs."/definitions/e89c6/full"
		advanced?:         _#defs."/definitions/186fc/full"
		"test-trigger"!:   _#defs."/definitions/51fe4/full"
	})])

	// Global settings for Python
	//
	// Global settings for Python
	_#defs: "/definitions/8430a/full": close({
		// The Python interpreter version. If no interpreter is specified,
		// one is selected automatically. Version greater than or equal
		// to 3.10.0 are supported.
		interpreter?: =~"^(3)\\.([1-9][0-9]{1,3})\\.([0-9]{1,4})$"
	})

	// venvironment-basic schema
	_#defs: "/definitions/85afc/full": close({
		version!:                   _#defs."/definitions/02120/full"
		datasources?:               _#defs."/definitions/dddd9/full"
		"functional-mockup-units"?: _#defs."/definitions/536be/full"
		"global-settings"?:         _#defs."/definitions/8a258/full"
		includes?:                  _#defs."/definitions/8e88e/full"
		logging?:                   _#defs."/definitions/67ba6/full"
		"sil-kit"?:                 _#defs."/definitions/936d0/full"
		"symbol-mappings"?:         _#defs."/definitions/d86e6/full"
		"system-variables"?:        _#defs."/definitions/4c5be/full"
		"user-files"?:              _#defs."/definitions/00ea9/full"
		"vio-system"?:              _#defs."/definitions/021c7/full"
		"vt-system"?:               _#defs."/definitions/f8f25/full"
	})

	// Global Settings
	//
	// Global settings for all scenarios.
	_#defs: "/definitions/8a258/full": close({
		dotnet?:         _#defs."/definitions/62fe0/full"
		"working-mode"?: _#defs."/definitions/2f0df/full"
		python?:         _#defs."/definitions/8430a/full"
	})

	// Include files
	//
	// Include a different file (similar to #include of the c
	// preprocessor). The order of includes does not matter.
	// Circular/multiple includes are resolved correctly.
	_#defs: "/definitions/8e88e/full": matchN(1, [_#defs."/definitions/8e88e/local/one", [..._#defs."/definitions/8e88e/local/one"]])

	_#defs: "/definitions/8e88e/local/one": =~"\\.([Yy][Aa]?[Mm][Ll]|[Jj][Ss][Oo][Nn])$"

	// Functional mockup unit
	//
	// Defines a functional mockup unit (.fmu). By default, all the
	// fmu variables are activated.
	_#defs: "/definitions/8fe77/full": matchN(1, [close({
		"file-path"!:       _#defs."/definitions/b8dca/full"
		"stepsize-in-sec"!: _#defs."/definitions/8fe77/local/stepsize-in-sec"
		"debug-output"?:    _#defs."/definitions/8fe77/local/debug-output"
	}), close({
		"file-path"!:              _#defs."/definitions/b8dca/full"
		"stepsize-in-sec"!:        _#defs."/definitions/8fe77/local/stepsize-in-sec"
		"debug-output"?:           _#defs."/definitions/8fe77/local/debug-output"
		"active-model-variables"!: _#defs."/definitions/8fe77/local/active-model-variables"
	}), close({
		"file-path"!:                _#defs."/definitions/b8dca/full"
		"stepsize-in-sec"!:          _#defs."/definitions/8fe77/local/stepsize-in-sec"
		"debug-output"?:             _#defs."/definitions/8fe77/local/debug-output"
		"inactive-model-variables"!: _#defs."/definitions/8fe77/local/inactive-model-variables"
	})])

	// List of FMU model variables to be considered during the
	// simulation.
	_#defs: "/definitions/8fe77/local/active-model-variables": [...string]

	// Is the debug output active.
	_#defs: "/definitions/8fe77/local/debug-output": bool

	// List of FMU model variables to be ignored during the
	// simulation.
	_#defs: "/definitions/8fe77/local/inactive-model-variables": [...string]

	// Step size in seconds.
	_#defs: "/definitions/8fe77/local/stepsize-in-sec": >0 & math.MultipleOf(0.00001) & <=10000

	// SIL Kit
	//
	// SIL Kit settings.
	_#defs: "/definitions/936d0/full": close({
		// The URI of the registry.
		"registry-uri"?: =~"^[^:]+://[^:/]+(:[0-9]+)?(/[^?#/]+)*(\\?([^=#&]+=[^=#&]+)(&([^=#&]+=[^=#&]+))*)?(#.+)?" & string

		// Name used by the simulation tool to join a simulation as a
		// participant at the start of a measurement.
		"participant-name"!: string
		"config-file-path"?: _#defs."/definitions/a63a9/full"

		// Time length of a single simulation step. Valid only when
		// "time-source" is set to "external-sil-kit".
		"simulation-step-in-micro-sec"?: int & >=0 & <=9223372036854775

		// Maximum waiting time for the other simulation participants.
		// Valid only when "time-source" is set to "external-sil-kit".
		"life-cycle-event-timeout-in-sec"?: int & >=0 & <=9223372036
	})

	// Absolute or relative path to a VIO System configuration file
	// (.viocfg). Relative path specifications are resolved relative
	// to the configuration file.
	_#defs: "/definitions/9ff0e/full": =~"^.*\\.[vV][iI][oO][cC][fF][gG]$" & string

	// Absolute or relative path to a SIL Kit config file
	// (.yaml/.json). Relative path specifications are resolved
	// relative to the configuration file.
	_#defs: "/definitions/a63a9/full": matchN(>=1, [=~"^.*\\.[yY][aA][mM][lL]$", =~"^.*\\.[jJ][sS][oO][nN]$"])

	// Absolute or relative path to a VT System configuration file
	// (.vtcfg). Relative path specifications are resolved relative
	// to the configuration file.
	_#defs: "/definitions/a7855/full": =~"^.*\\.[vV][tT][cC][fF][gG]$" & string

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

	// List of event types to be logged.
	_#defs: "/definitions/e89c6/full": [..."application-layer" | "bus" | "diagnostic" | "internal" | "statistic" | "system-variable" | "test" | "trigger"]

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

	// VT System
	//
	// VT System settings.
	_#defs: "/definitions/f8f25/full": close({
		"file-path"!: _#defs."/definitions/a7855/full"

		// Absolute or relative path to the folder containing the VT
		// System module description files. Relative path specifications
		// are resolved relative to the configuration file.
		"module-description-folder"!: string
	})
}

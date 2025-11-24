package mypackage

#Venvironment_basic_schema_v1_0_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	_#defs."/definitions/e0721/full"

	// Reference to external datasource files (.vcdl/.vcodm). Absolute
	// or relative path. Relative path specifications are resolved
	// relative to the defining configuration file.
	_#defs: "/definitions/1440f/full": matchN(>=1, [=~"^.*\\.[vV][cC][dD][lL]$", =~"^.*\\.[vV][cC][oO][dD][mM]$"])

	_#defs: "/definitions/59271/full": matchN(>=1, [_#defs."/definitions/1440f/full", [..._#defs."/definitions/1440f/full"]])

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
	_#defs: "/definitions/6c391/full": matchN(1, [_#defs."/definitions/6c391/local/one", [..._#defs."/definitions/6c391/local/one"]])

	_#defs: "/definitions/6c391/local/one": =~"\\.([Yy][Aa][Mm][Ll]|[Jj][Ss][Oo][Nn])$"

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

	// Version
	//
	// Json schema version for the vEnvironment-Basic configuration
	// file. Acceptance criteria: equal major version, less/equal
	// minor and patch version.
	_#defs: "/definitions/ac6e5/full": "1.0.0"

	// System Variables
	//
	// A lists of system variables to be used by the simulation.
	_#defs: "/definitions/b6d06/full": [..._#defs."/definitions/9f6ed/full"]

	// venvironment-basic schema
	_#defs: "/definitions/e0721/full": close({
		version!:            _#defs."/definitions/ac6e5/full"
		includes?:           _#defs."/definitions/6c391/full"
		datasources?:        _#defs."/definitions/63f09/full"
		"system-variables"?: _#defs."/definitions/b6d06/full"
	})
}

package mypackage

#Venvironment_schema_v1_0_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	_#defs."/definitions/b4889/full"

	// CAN network
	//
	// A Network using the CAN protocol taking part in a simulation.
	_#defs: "/definitions/00571/full": close({
		name!:      _#defs."/definitions/038dc/full"
		when?:      _#defs."/definitions/09e40/full"
		databases?: _#defs."/definitions/c2452/full"

		// Baudrate in Baud.
		baudrate?: matchN(>=1, [int & >=0 & <=9223372036854775807, _#defs."/definitions/779cd/full"])

		// Index of the Application Channel. Each busytype should provide
		// consecutive indices. Starts counting at 1. Value between 1 and
		// 255. Value '0' is not allowed. Caution: CAN and CANFD share
		// the Application Channels!
		"application-channel"?: matchN(>=1, [int & >=1 & <=255, _#defs."/definitions/779cd/full"])
	})

	// Datasources
	//
	// The definition of datasources used by application models. Input
	// files can be deactivated with when.
	_#defs: "/definitions/015cb/full": close({
		"input-files"?: [...close({
			when?:        _#defs."/definitions/09e40/full"
			"file-path"!: _#defs."/definitions/b88a6/full"
		})]
	})

	// A C-identifier for this element (case sensitive)
	_#defs: "/definitions/038dc/full": =~"^[a-zA-Z_][a-zA-Z0-9_]*$"

	// Variable
	//
	// This variable can be used in any other node and overwritten by
	// a scenario.
	_#defs: "/definitions/03ea7/full": matchN(1, [close({
		name?:               _#defs."/definitions/03ea7/local/name"
		"from-environment"?: _#defs."/definitions/03ea7/local/from-environment"
		value!:              bool | number | string
	}), close({
		name?:               _#defs."/definitions/03ea7/local/name"
		"from-environment"?: _#defs."/definitions/03ea7/local/from-environment"
		value?:              int & >=-9223372036854775808 & <=9223372036854775807
		type!:               "int"
		options?: [...int & >=-9223372036854775808 & <=9223372036854775807]
	}), close({
		name?:               _#defs."/definitions/03ea7/local/name"
		"from-environment"?: _#defs."/definitions/03ea7/local/from-environment"
		value?:              int & >=0 & <=18446744073709551616
		type!:               "uint"
		options?: [...int & >=0 & <=18446744073709551616]
	}), close({
		name?:               _#defs."/definitions/03ea7/local/name"
		"from-environment"?: _#defs."/definitions/03ea7/local/from-environment"
		value?:              string
		type!:               "string" | "path"
		options?: [...string]
	}), close({
		name?:               _#defs."/definitions/03ea7/local/name"
		"from-environment"?: _#defs."/definitions/03ea7/local/from-environment"
		value?:              bool
		type!:               "bool"
		options?: [...bool]
	}), close({
		name?:               _#defs."/definitions/03ea7/local/name"
		"from-environment"?: _#defs."/definitions/03ea7/local/from-environment"
		value?:              >=-1.79769e+308 & <=1.79769e+308
		type!:               "float"
		options?: [...>=-1.79769e+308 & <=1.79769e+308]
	})]) & {
		name!: _
		...
	}

	_#defs: "/definitions/03ea7/local/from-environment": bool

	_#defs: "/definitions/03ea7/local/name": matchN(48, [matchN(0, [null | bool | number | =~"^[cC][aA][nN][oO][eE]_.*$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[aA][nN][dD]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[aA][sS]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[aA][sS][sS][eE][rR][tT]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[bB][oO][oO][lL]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[bB][rR][eE][aA][kK]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[cC][aA][sS][eE]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[cC][aA][tT][cC][hH]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[cC][lL][aA][sS][sS]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[cC][oO][nN][tT][iI][nN][uU][eE]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[dD][eE][fF]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[dD][eE][lL][eE][tT][eE]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[eE][lL][iI][fF]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[eE][lL][sS][eE]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[eE][xX][cC][eE][pP][tT]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[fF][aA][lL][sS][eE]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[fF][iI][nN][aA][lL][lL][yY]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[fF][lL][oO][aA][tT]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[fF][oO][rR]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[fF][rR][oO][mM]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[gG][lL][oO][bB][aA][lL]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[iI][fF]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[iI][mM][pP][oO][rR][tT]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[iI][nN]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[iI][nN][tT]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[iI][nN][tT][eE][gG][eE][rR]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[iI][sS]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[lL][oO][nN][gG]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[nN][oO][nN][eE]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[nN][oO][tT]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[oO][rR]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[pP][aA][sS][sS]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[rR][aA][iI][sS][eE]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[rR][eE][tT][uU][rR][nN]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[sS][cC][eE][nN][aA][rR][iI][oO]_[nN][aA][mM][eE]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[sS][eE][lL][fF]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[sS][tT][rR][uU][cC][tT]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[sS][wW][iI][tT][cC][hH]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[tT][hH][iI][sS]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[tT][rR][uU][eE]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[tT][rR][yY]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[uU][iI][nN][tT]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[uU][nN][sS][iI][gG][nN][eE][dD]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[vV][oO][iI][dD]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[wW][hH][iI][lL][eE]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[wW][iI][tT][hH]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[xX][oO][rR]$" | [...] | {
		...
	}]) & string, matchN(0, [null | bool | number | =~"^[yY][iI][eE][lL][dD]$" | [...] | {
		...
	}]) & string]) & =~"^[a-zA-Z_][a-zA-Z0-9_]*$"

	// Declares when to add this node.
	_#defs: "/definitions/09e40/full": matchN(>=1, [string, bool])

	// Version
	//
	// Json schema version for the vEnvironment configuration file.
	// Acceptance criteria: equal major version, less/equal minor and
	// patch version.
	_#defs: "/definitions/0e921/full": "1.0.0"

	// Databases
	//
	// List of databases. Entries can be deactivated with when.
	_#defs: "/definitions/13e53/full": [..._#defs."/definitions/3071b/full"]

	// Defines
	//
	// List of defines to be passed to capl / vcdl. Entries can be
	// deactivated with when.
	_#defs: "/definitions/16f14/full": [..._#defs."/definitions/cd5c2/full"]

	// Role of a node in a LIN network.
	_#defs: "/definitions/183d9/full": "master" | "slave" | "config-tester"

	// System variables
	//
	// Absolute or relative path to an external file containing system
	// variables. Relative path specifications are resolved relative
	// to the defining configuration file.
	_#defs: "/definitions/21f87/full": close({
		when?: _#defs."/definitions/09e40/full"
		"file-path"!: matchN(>=1, [_#defs."/definitions/dc7e6/full", [..._#defs."/definitions/dc7e6/full"]])
	})

	// CANFD Networks
	//
	// List of CANFD networks. Entries can be deactivated with when.
	_#defs: "/definitions/252f0/full": [..._#defs."/definitions/b0b65/full"]

	// Database
	//
	// Absolute or relative path to an external database file (.dbc /
	// .ldf / ...). Relative path specifications are resolved
	// relative to the defining configuration file.
	_#defs: "/definitions/3071b/full": close({
		name!:           _#defs."/definitions/038dc/full"
		when?:           _#defs."/definitions/09e40/full"
		"network-name"?: string
		"file-path"!: matchN(>=1, [=~"^.*\\.[Aa][Rr][Xx][Mm][Ll]$", =~"^.*\\.[Xx][Mm][Ll]$", =~"^.*\\.[Dd][Bb][Cc]$", =~"^.*\\.[Ll][Dd][Ff]$", =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])
	})

	// List of network nodes represented by this application
	_#defs: "/definitions/34322/full": [..._#defs."/definitions/b2479/full"]

	// System Variables
	//
	// A lists of system variables to be used by the simulation.
	// Entries can be deactivated with when.
	_#defs: "/definitions/3eaba/full": [..._#defs."/definitions/21f87/full"]

	// Application Models
	//
	// List of application models representing some program. Entries
	// can be deactivated with when.
	_#defs: "/definitions/497d3/full": [..._#defs."/definitions/51b90/full"]

	// Reference to external datasource files (.vcdl/.vcodm). Absolute
	// or relative path. Relative path specifications are resolved
	// relative to the defining configuration file.
	_#defs: "/definitions/4de3d/full": matchN(>=1, [=~"^.*\\.[vV][cC][dD][lL]$", =~"^.*\\.[vV][cC][oO][dD][mM]$", =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// Application Model
	//
	// Represents an application used in a scenario
	_#defs: "/definitions/51b90/full": close({
		when?:        _#defs."/definitions/09e40/full"
		"file-path"!: _#defs."/definitions/619f7/full"
		defines?:     _#defs."/definitions/883aa/full"
	})

	// Absolute or relative path to a source file of an application
	// model (can/cs/sln/py/vmodule). Relative path specifications
	// are resolved relative to the defining configuration file.
	_#defs: "/definitions/619f7/full": matchN(>=1, [=~"^.*\\.[Cc][Ss]$", =~"^.*\\.[Pp][Yy]$", =~"^.*\\.[Ss][Ll][Nn]$", =~"^.*\\.[Cc][Aa][Nn]$", =~"^.*\\.[vV][mM][oO][dD][uU][lL][eE]$", =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// Include files
	//
	// Include a different file (similar to #include of the c
	// preprocessor). The order of includes does not matter. Circular
	// / multiple includes are resolved correctly.
	_#defs: "/definitions/6c391/full": matchN(1, [_#defs."/definitions/6c391/local/one", [..._#defs."/definitions/6c391/local/one"]])

	_#defs: "/definitions/6c391/local/one": =~"\\.([Yy][Aa][Mm][Ll]|[Jj][Ss][Oo][Nn])$"

	_#defs: "/definitions/779cd/full": =~"\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}"

	// Scenarios
	//
	// List of scenarios with the option to define / override
	// variables or defines.
	_#defs: "/definitions/79a89/full": [..._#defs."/definitions/d12ef/full"]

	// CAN Networks
	//
	// List of CAN networks. Entries can be deactivated with when.
	_#defs: "/definitions/79d04/full": [..._#defs."/definitions/00571/full"]

	// Simulation Node
	//
	// Represents a simulation node used in a simulation
	_#defs: "/definitions/86b88/full": close({
		name!:                  _#defs."/definitions/038dc/full"
		when?:                  _#defs."/definitions/09e40/full"
		"file-path"?:           _#defs."/definitions/a10be/full"
		"network-assignments"!: _#defs."/definitions/34322/full"
		defines?:               _#defs."/definitions/883aa/full"

		// For assignment of modeling libraries to this simulation node
		"modeling-libraries"?: [..._#defs."/definitions/ee1ae/full"]
	})

	// List of defines to be passed to capl / vcdl.
	_#defs: "/definitions/883aa/full": [..._#defs."/definitions/a8440/full"]

	// Reference to a certain node from a database
	_#defs: "/definitions/9acfe/full": close({
		// The node from the database
		node!:     string
		database!: _#defs."/definitions/e4921/full"
	})

	// Absolute or relative path to a source file of a simulation
	// node. Relative path specifications are resolved relative to
	// the defining configuration file.
	_#defs: "/definitions/a10be/full": matchN(>=1, [=~"^.*\\.[Cc][Aa][Nn]$", =~"^.*\\.[Cc][Ss]$", =~"^.*\\.[Ss][Ll][Nn]$", =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// Define to be passed to capl / vcdl.
	_#defs: "/definitions/a8440/full": =~"^([a-zA-Z_]|([a-zA-Z_][a-zA-Z0-9_]*)?\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\})[a-zA-Z0-9_]*(=((0|[1-9][0-9]*)|(\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\})|(\"([^\"\\\\]|\\\\\"|\\\\\\\\)*\")|[Tt]rue|[Ff]alse))?$"

	// CANFD network
	//
	// A Network using the CANFD protocol taking part in a simulation.
	_#defs: "/definitions/b0b65/full": close({
		name!:      _#defs."/definitions/038dc/full"
		when?:      _#defs."/definitions/09e40/full"
		databases?: _#defs."/definitions/c2452/full"

		// Operation Mode setting (iso or non-iso Mode).
		mode?: matchN(>=1, ["iso" | "non-iso", _#defs."/definitions/779cd/full"])

		// Baudrate for the arbitration phase of CAN FD in Baud.
		"arbitration-baudrate"?: matchN(>=1, [int & >=0 & <=9223372036854775807, _#defs."/definitions/779cd/full"])

		// Baudrate for the data phase of CAN FD in Baud.
		"data-baudrate"?: matchN(>=1, [int & >=0 & <=9223372036854775807, _#defs."/definitions/779cd/full"])

		// Index of the Application Channel. Each busytype should provide
		// consecutive indices. Starts counting at 1. Value between 1 and
		// 255. Value '0' is not allowed. Caution: CAN and CANFD share
		// the Application Channels!
		"application-channel"?: matchN(>=1, [int & >=1 & <=255, _#defs."/definitions/779cd/full"])
	})

	// A network node represented by this application.
	_#defs: "/definitions/b2479/full": close({
		// For assignment of this NetworkNode to a Network.
		network!: string

		// For assignment of modeling libraries to this NetworkNode
		"modeling-libraries"?: [..._#defs."/definitions/ee1ae/full"]
		"database-node"?: _#defs."/definitions/9acfe/full"
		"lin-role"?: matchN(>=1, [_#defs."/definitions/183d9/full", [..._#defs."/definitions/183d9/full"]])
	})

	// venvironment schema
	_#defs: "/definitions/b4889/full": close({
		version!:              _#defs."/definitions/0e921/full"
		includes?:             _#defs."/definitions/6c391/full"
		variables?:            _#defs."/definitions/f9fcb/full"
		"application-models"?: _#defs."/definitions/497d3/full"
		datasources?:          _#defs."/definitions/015cb/full"
		defines?:              _#defs."/definitions/16f14/full"
		"system-variables"?:   _#defs."/definitions/3eaba/full"
		"simulation-nodes"?:   _#defs."/definitions/c706a/full"
		databases?:            _#defs."/definitions/13e53/full"
		"can-networks"?:       _#defs."/definitions/79d04/full"
		"canfd-networks"?:     _#defs."/definitions/252f0/full"
		scenarios?:            _#defs."/definitions/79a89/full"
	})

	_#defs: "/definitions/b88a6/full": matchN(>=1, [_#defs."/definitions/4de3d/full", [..._#defs."/definitions/4de3d/full"]])

	// A list of C-identifiers for referenced elements (case
	// sensitive)
	_#defs: "/definitions/c2452/full": [..._#defs."/definitions/e4921/full"]

	// Simulation Nodes
	//
	// A list of simulation nodes used in a simulation. Entries can be
	// deactivated with when.
	_#defs: "/definitions/c706a/full": [..._#defs."/definitions/86b88/full"]

	// Define
	//
	// Defines to be passed to capl / vcdl.
	_#defs: "/definitions/cd5c2/full": close({
		when?: _#defs."/definitions/09e40/full"
		define!: matchN(>=1, [_#defs."/definitions/a8440/full", _#defs."/definitions/883aa/full"])
	})

	// Scenario
	//
	// A scenario with the option to define / override variables or
	// defines
	_#defs: "/definitions/d12ef/full": close({
		name!: matchN(0, ["Default"]) & =~"^[a-zA-Z_][a-zA-Z0-9_]*$"
		variables?: _#defs."/definitions/f9fcb/full"
		defines?:   _#defs."/definitions/883aa/full"
	})

	// Absolute or relative path to a vsysvar file. Relative path
	// specifications are resolved relative to the configuration
	// file.
	_#defs: "/definitions/dc7e6/full": matchN(>=1, [=~"^.*\\.[vV][sS][yY][sS][vV][aA][rR]$", =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// A C-identifier for a referenced element (case sensitive)
	_#defs: "/definitions/e4921/full": matchN(>=1, [=~"^[a-zA-Z_][a-zA-Z0-9_]*$", =~"^([a-zA-Z_][a-zA-Z0-9_]*)?\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}[a-zA-Z0-9_]*$"])

	// Absolute or relative path to a dll or vmodule file. Relative
	// path specifications are resolved relative to the configuration
	// file.
	_#defs: "/definitions/ee1ae/full": matchN(>=1, [=~"^.*\\.[Dd][Ll]{2}$", =~"^.*\\.[vV][mM][oO][dD][uU][lL][eE]$", =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// Variables
	//
	// List of variables to be used in this configuration file.
	_#defs: "/definitions/f9fcb/full": [..._#defs."/definitions/03ea7/full"]
}

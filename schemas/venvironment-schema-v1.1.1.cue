package mypackage

import "list"

#Venvironment_schema_v1_1_1: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	_#defs."/definitions/fdb66/full"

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

	// A list of C-identifiers for referenced elements (case
	// sensitive)
	_#defs: "/definitions/01ff2/full": [..._#defs."/definitions/17e6a/full"]

	// Ethernet network
	//
	// A Network using the Ethernet protocol taking part in a
	// simulation.
	_#defs: "/definitions/03439/full": close({
		name!:                   _#defs."/definitions/038dc/full"
		when?:                   _#defs."/definitions/09e40/full"
		databases?:              _#defs."/definitions/01ff2/full"
		"tcp-ip-stack-adapter"?: _#defs."/definitions/907df/full"
		mapping?:                _#defs."/definitions/0f9b3/full"

		// Index of the Application Channel. Each busytype should provide
		// consecutive indices. Starts counting at 1. Value between 1 and
		// 32. Value '0' is not allowed.
		"application-channel"?: matchN(>=1, [_#defs."/definitions/779cd/full", int & >=1 & <=32])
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

	// MAC-Address of the current TcpIpStack. (Can't be a multicast
	// address.)
	_#defs: "/definitions/04e4b/full": matchN(>=1, [=~"[0-9a-fA-F][02468aceACE](:[0-9a-fA-F]{2}){5}", _#defs."/definitions/779cd/full" & string])

	// XCP files
	//
	// List of XCP configuration files (entries can be deactivated
	// with when)
	_#defs: "/definitions/05c88/full": [..._#defs."/definitions/31be0/full"]

	// Maximum Transmission Unit.
	_#defs: "/definitions/06c1d/full": matchN(>=1, [int & >=1 & <=1500, _#defs."/definitions/779cd/full"])

	// Declares when to add this node.
	_#defs: "/definitions/09e40/full": matchN(>=1, [string, bool])

	// A list of VLANs with their relevant settings.
	_#defs: "/definitions/0b970/full": list.MaxItems(4094) & [..._#defs."/definitions/0b970/local/vlan-settings"]

	// Defines a VLAN with its relevant settings.
	_#defs: "/definitions/0b970/local/vlan-settings": close({
		// Id of the current VLAN.
		id!: matchN(>=1, [int & >=1 & <=4094, _#defs."/definitions/779cd/full"])

		// Priority of the current VLAN.
		priority!: matchN(>=1, [int & >=0 & <=7, _#defs."/definitions/779cd/full"])
		"ipv4-settings"?: _#defs."/definitions/952c9/full"
		"ipv6-settings"?: _#defs."/definitions/0cca7/full"
	})

	// Configurations for IPv6.
	_#defs: "/definitions/0cca7/full": matchN(>=1, [close({
		// Defines how the addresses are configured. Use 'static' to
		// configure them manually with the 'addresses' property or use
		// 'dhcp' for automatic configuration.
		"address-configuration"!: matchN(>=1, ["dhcp" | "linked-local", _#defs."/definitions/779cd/full"])
	}), close({
		addresses!: _#defs."/definitions/66666/full"

		// Defines how the addresses are configured. Use 'static' to
		// configure them manually with the 'addresses' property or use
		// 'dhcp' for automatic configuration.
		"address-configuration"!: matchN(>=1, ["static", _#defs."/definitions/779cd/full"])
	})])

	// Define the mapping of application channels to an underlying
	// layer
	_#defs: "/definitions/0f9b3/full": matchN(>=1, [_#defs."/definitions/779cd/full", "internal-simulator", "external-sil-kit"])

	// Databases
	//
	// List of databases. Entries can be deactivated with when.
	_#defs: "/definitions/13e53/full": [..._#defs."/definitions/3071b/full"]

	// List of network nodes represented by this application
	_#defs: "/definitions/14a7c/full": [..._#defs."/definitions/d4ffb/full"]

	// Ethernet Replay Blocks
	//
	// List of ethernet replay blocks. Entries can be deactivated with
	// when.
	_#defs: "/definitions/159ba/full": [..._#defs."/definitions/7965a/full"]

	_#defs: "/definitions/17e6a/full": matchN(>=1, [=~"^[a-zA-Z_][a-zA-Z0-9_]*$", =~"^([a-zA-Z_][a-zA-Z0-9_]*)?\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}[a-zA-Z0-9_]*$"])

	// Role of a node in a LIN network.
	_#defs: "/definitions/183d9/full": "master" | "slave" | "config-tester"

	// Reference to a certain node from a database
	_#defs: "/definitions/21023/full": close({
		// The node from the database
		node!:     string
		database!: _#defs."/definitions/17e6a/full"
	})

	// System variables
	//
	// Absolute or relative path to an external file containing system
	// variables. Relative path specifications are resolved relative
	// to the defining configuration file.
	_#defs: "/definitions/21f87/full": close({
		when?: _#defs."/definitions/09e40/full"
		"file-path"!: matchN(>=1, [_#defs."/definitions/dc7e6/full", [..._#defs."/definitions/dc7e6/full"]])
	})

	// Version
	//
	// Json schema version for the vEnvironment configuration file.
	// Acceptance criteria: equal major version, less/equal minor and
	// patch version.
	_#defs: "/definitions/29b8a/full": "1.1.1"

	// Channel mapping
	//
	// The channel mapping for a replay block.
	_#defs: "/definitions/300bd/full": close({
		// The default mapping of a channel if it is not explicitly
		// mapped.
		"default-mapping"?: matchN(>=1, ["as-in-original", "ignore-all", _#defs."/definitions/779cd/full"])

		// Explicit mappings
		//
		// The explicitly mapped channels. Overwrites the default mapping
		// for the source.
		mappings?: [...matchN(>=1, [close({
			// The source application channel from the replayed file.
			"source-channel"!: matchN(>=1, [int & >=0 & <=65535, _#defs."/definitions/779cd/full"])

			// The target network name.
			"target-network"!: matchN(>=1, [_#defs."/definitions/038dc/full", _#defs."/definitions/779cd/full"])
		}), close({
			// The source network name. Only works if the replay file was
			// created by CANoe and contains the relevant metadata.
			"source-network"!: string

			// The target network name.
			"target-network"!: matchN(>=1, [_#defs."/definitions/038dc/full", _#defs."/definitions/779cd/full"])
		}), close({
			// The ignored source channel.
			"ignore-source-channel"!: matchN(>=1, [int & >=0 & <=65535, _#defs."/definitions/779cd/full"])
		}), close({
			// The ignored source network name. Only works if the replay file
			// was created by CANoe and contains the relevant metadata.
			"ignore-source-network"!: string
		})])]
	})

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

	// Timestamp Option for TCP (RFC1323).
	_#defs: "/definitions/31725/full": matchN(>=1, [_#defs."/definitions/779cd/full", bool])

	// XCP files
	//
	// Absolute or relative path to an external xcpcfg file. Relative
	// path specifications are resolved relative to the defining
	// configuration file.
	_#defs: "/definitions/31be0/full": close({
		when?: _#defs."/definitions/09e40/full"
		"file-path"!: matchN(>=1, [_#defs."/definitions/568cc/full", [..._#defs."/definitions/568cc/full"]])
	})

	// Functional mockup unit
	//
	// Represents a functional mockup unit used in a scenario
	_#defs: "/definitions/37850/full": matchN(>=1, [close({
		when?:              _#defs."/definitions/09e40/full"
		"file-path"!:       _#defs."/definitions/8af01/full"
		"stepsize-in-sec"!: _#defs."/definitions/37850/local/stepsize-in-sec"
		"debug-output"?:    _#defs."/definitions/37850/local/debug-output"
	}), close({
		when?:                     _#defs."/definitions/09e40/full"
		"file-path"!:              _#defs."/definitions/8af01/full"
		"stepsize-in-sec"!:        _#defs."/definitions/37850/local/stepsize-in-sec"
		"debug-output"?:           _#defs."/definitions/37850/local/debug-output"
		"active-model-variables"!: _#defs."/definitions/37850/local/active-model-variables"
	}), close({
		when?:                       _#defs."/definitions/09e40/full"
		"file-path"!:                _#defs."/definitions/8af01/full"
		"stepsize-in-sec"!:          _#defs."/definitions/37850/local/stepsize-in-sec"
		"debug-output"?:             _#defs."/definitions/37850/local/debug-output"
		"inactive-model-variables"!: _#defs."/definitions/37850/local/inactive-model-variables"
	})])

	// List of the FMU variables which should be exported
	_#defs: "/definitions/37850/local/active-model-variables": [...matchN(>=1, [string, _#defs."/definitions/779cd/full"])]

	// Are the debug outputs on
	_#defs: "/definitions/37850/local/debug-output": matchN(>=1, [bool, _#defs."/definitions/779cd/full"])

	// List of the FMU variables which should be excluded from the
	// export
	_#defs: "/definitions/37850/local/inactive-model-variables": [...matchN(>=1, [string, _#defs."/definitions/779cd/full"])]

	// step size in seconds
	_#defs: "/definitions/37850/local/stepsize-in-sec": matchN(>=1, [>=0 & <=1.79769e+308, _#defs."/definitions/779cd/full"])

	// SIL Kit
	//
	// SIL Kit settings. Entry can be deactivated with when.
	_#defs: "/definitions/37df6/full": close({
		when?: _#defs."/definitions/09e40/full"

		// registry URI
		"registry-uri"?: matchN(>=1, [=~"^[^:]+://[^:/]+(:[0-9]+)?(/[^?#/]+)*(\\?([^=#&]+=[^=#&]+)(&([^=#&]+=[^=#&]+))*)?(#.+)?", _#defs."/definitions/779cd/full" & string])

		// Name used by CANoe4SW to join a simulation as a participant at
		// the start of a measurement.
		"participant-name"!: matchN(>=1, [string, _#defs."/definitions/779cd/full"])
		"config-file-path"?: _#defs."/definitions/c9f2a/full"

		// Time length of a single simulation step. Valid only for the
		// time-source "external-software". Default: 100 us.
		"simulation-step-in-micro-sec"?: matchN(>=1, [int & >=0 & <=9223372036854775807, _#defs."/definitions/779cd/full"])

		// Maximum waiting time for the other simulation participants.
		// Valid only for the time-source "external-software". Default:
		// 30s.
		"life-cycle-event-timeout-in-sec"?: matchN(>=1, [int & >=0 & <=9223372036854775807, _#defs."/definitions/779cd/full"])
	})

	// Simulation Node
	//
	// Represents a simulation node used in a simulation
	_#defs: "/definitions/39ec1/full": close({
		name!:                  _#defs."/definitions/038dc/full"
		when?:                  _#defs."/definitions/09e40/full"
		"file-path"?:           _#defs."/definitions/a10be/full"
		"network-assignments"!: _#defs."/definitions/14a7c/full"
		defines?:               _#defs."/definitions/f52d1/full"

		// For assignment of modeling libraries to this simulation node
		"modeling-libraries"?: [..._#defs."/definitions/b1f6d/full"]
		"tcp-ip-stack"?: _#defs."/definitions/dfa4a/full"
	})

	// System Variables
	//
	// A lists of system variables to be used by the simulation.
	// Entries can be deactivated with when.
	_#defs: "/definitions/3eaba/full": [..._#defs."/definitions/21f87/full"]

	// Defines
	//
	// List of defines to be passed to capl / vcdl. Entries can be
	// deactivated with when.
	_#defs: "/definitions/405a8/full": [..._#defs."/definitions/9d23c/full"]

	// Absolute or relative path to a FDX description file. Relative
	// path specifications are resolved relative to the configuration
	// file.
	_#defs: "/definitions/42d39/full": matchN(>=1, [=~"^.*\\.[xX][mM][lL]$", =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// Scenario
	//
	// A scenario with the option to define / override variables or
	// defines
	_#defs: "/definitions/4909e/full": close({
		name!: matchN(0, ["Default"]) & =~"^[a-zA-Z_][a-zA-Z0-9_]*$"
		variables?: _#defs."/definitions/f9fcb/full"
		defines?:   _#defs."/definitions/f52d1/full"
	})

	// Reference to external datasource files (.vcdl/.vcodm). Absolute
	// or relative path. Relative path specifications are resolved
	// relative to the defining configuration file.
	_#defs: "/definitions/4de3d/full": matchN(>=1, [=~"^.*\\.[vV][cC][dD][lL]$", =~"^.*\\.[vV][cC][oO][dD][mM]$", =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// Absolute or relative path to a xcpcfg file. Relative path
	// specifications are resolved relative to the configuration
	// file.
	_#defs: "/definitions/568cc/full": matchN(>=1, [=~"^.*\\.[xX][cC][pP][cC][fF][gG]$", =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// Absolute or relative path to a source file of an application
	// model (can/cs/sln/py/vmodule). Relative path specifications
	// are resolved relative to the defining configuration file.
	_#defs: "/definitions/619f7/full": matchN(>=1, [=~"^.*\\.[Cc][Ss]$", =~"^.*\\.[Pp][Yy]$", =~"^.*\\.[Ss][Ll][Nn]$", =~"^.*\\.[Cc][Aa][Nn]$", =~"^.*\\.[vV][mM][oO][dD][uU][lL][eE]$", =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// List of IPv6 addresses with their subnet definition
	_#defs: "/definitions/66666/full": [...close({
		address!: _#defs."/definitions/bbbd7/full"

		// Subnetprefix of an IPv6 Address
		"subnet-prefix-length"!: matchN(>=1, [int & >=0 & <=128, _#defs."/definitions/779cd/full"])
	})]

	// Simulation Nodes
	//
	// A list of simulation nodes used in a simulation. Entries can be
	// deactivated with when.
	_#defs: "/definitions/68979/full": [..._#defs."/definitions/39ec1/full"]

	// Activates TCP Routing
	_#defs: "/definitions/6d6c1/full": matchN(>=1, [bool, _#defs."/definitions/779cd/full"])

	_#defs: "/definitions/779cd/full": =~"\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}"

	// Absolute or relative path to a replay file. Relative path
	// specifications are resolved relative to the configuration
	// file.
	_#defs: "/definitions/79394/full": matchN(>=1, [=~"^.*\\.[bB][lL][fF]$", =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// Ethernet replay block
	//
	// A replay block for the ethernet protocol.
	_#defs: "/definitions/7965a/full": close({
		name!:        _#defs."/definitions/038dc/full"
		when?:        _#defs."/definitions/09e40/full"
		"file-path"!: _#defs."/definitions/79394/full"

		// Replay starts with measurement start
		"replay-on-measurement-start"?: matchN(>=1, [bool, _#defs."/definitions/779cd/full"])

		// Send system variable values.
		"send-system-variables"?: matchN(>=1, [bool, _#defs."/definitions/779cd/full"])
		"start-timing-condition"?: _#defs."/definitions/b8d33/full"
		"channel-mapping"?:        _#defs."/definitions/300bd/full"
	})

	// Name of a blf file, supporting the field codes: {ComputerName},
	// {LocalTime}, {MeasurementIndex}, {MeasurementStart},
	// {IncSize|001|100MB} and {IncTime|001|01h00m}.
	_#defs: "/definitions/799e1/full": matchN(>=1, [string, =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// CAN Networks
	//
	// List of Ethernet networks. Entries can be deactivated with
	// when.
	_#defs: "/definitions/7d2f0/full": [..._#defs."/definitions/03439/full"]

	// CAN Networks
	//
	// List of CAN networks. Entries can be deactivated with when.
	_#defs: "/definitions/828be/full": [..._#defs."/definitions/fe7b6/full"]

	// Global settings for Ethernet
	_#defs: "/definitions/843bf/full": close({
		// Mode of the underlying Ethernet bus. Classic approach is the
		// 'Channel-based' setup. More recent and recommended mode is the
		// switched 'Network-based' mode (port based).
		"access-mode"?: matchN(>=1, [_#defs."/definitions/779cd/full", "network-based" | "channel-based"])

		// Specifies how signals are updated on Network-based access. Will
		// be ignored on Channel-based setups. Always: Events of all
		// ports are used to update a signal without qualified ethernet
		// port. rx-only: Only packets received by the interface are
		// used, which leads to less duplicated updates. never: Signals
		// without qualified ethernet ports are not updated.
		"signal-updates"?: matchN(>=1, [_#defs."/definitions/779cd/full", "always", "rx-only", "never"])
		"tcp-ip-stack"?: _#defs."/definitions/b73a4/full"
	})

	// Include files
	//
	// Include a different file (similar to #include of the c
	// preprocessor). The order of includes does not matter. Circular
	// / multiple includes are resolved correctly.
	_#defs: "/definitions/85495/full": matchN(1, [_#defs."/definitions/85495/local/one", [..._#defs."/definitions/85495/local/one"]])

	_#defs: "/definitions/85495/local/one": =~"\\.([Yy][Aa]?[Mm][Ll]|[Jj][Ss][Oo][Nn])$"

	// Absolute or relative path to a source file of a functional
	// mockup unit (.fmu). Relative path specifications are resolved
	// relative to the defining configuration file.
	_#defs: "/definitions/8af01/full": matchN(>=1, [=~"^.*\\.[Ff][Mm][Uu]$", =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// Application Model
	//
	// Represents an application used in a scenario
	_#defs: "/definitions/8e790/full": close({
		when?:        _#defs."/definitions/09e40/full"
		"file-path"!: _#defs."/definitions/619f7/full"
		defines?:     _#defs."/definitions/f52d1/full"
	})

	// Address configuration for an TCP/IP stack.
	_#defs: "/definitions/907df/full": close({
		"mac-address"?:   _#defs."/definitions/04e4b/full"
		mtu?:             _#defs."/definitions/06c1d/full"
		"ipv4-settings"?: _#defs."/definitions/952c9/full"
		"ipv6-settings"?: _#defs."/definitions/0cca7/full"
		vlans?:           _#defs."/definitions/0b970/full"
	})

	// Application Models
	//
	// List of application models representing some program. Entries
	// can be deactivated with when.
	_#defs: "/definitions/90d4b/full": [..._#defs."/definitions/8e790/full"]

	// List of IPv4 addresses with their subnet definition
	_#defs: "/definitions/91edd/full": [..._#defs."/definitions/91edd/local/ipv4-with-subnet"]

	// Subnet mask of an IPv4 Address
	_#defs: "/definitions/91edd/local/ipv4-subnet-mask": _#defs."/definitions/ea732/full"

	// Subnet prefix of an IPv4 Address
	_#defs: "/definitions/91edd/local/ipv4-subnet-prefix-length": matchN(>=1, [int & >=0 & <=32, _#defs."/definitions/779cd/full"])

	_#defs: "/definitions/91edd/local/ipv4-with-subnet": matchN(>=1, [close({
		address!:       _#defs."/definitions/ea732/full"
		"subnet-mask"!: _#defs."/definitions/91edd/local/ipv4-subnet-mask"
	}), close({
		address!:                _#defs."/definitions/ea732/full"
		"subnet-prefix-length"!: _#defs."/definitions/91edd/local/ipv4-subnet-prefix-length"
	})])

	// Configurations for IPv4.
	_#defs: "/definitions/952c9/full": matchN(>=1, [close({
		// Defines how the addresses are configured. Use 'static' to
		// configure them manually with the 'addresses' property or use
		// 'dhcp' for automatic configuration.
		"address-configuration"!: matchN(>=1, ["dhcp" | "linked-local", _#defs."/definitions/779cd/full"])
	}), close({
		addresses!: _#defs."/definitions/91edd/full"

		// Defines how the addresses are configured. Use 'static' to
		// configure them manually with the 'addresses' property or use
		// 'dhcp' for automatic configuration.
		"address-configuration"!: matchN(>=1, ["static", _#defs."/definitions/779cd/full"])
	})])

	// Define
	//
	// Defines to be passed to capl / vcdl.
	_#defs: "/definitions/9d23c/full": close({
		when?: _#defs."/definitions/09e40/full"
		define!: matchN(>=1, [_#defs."/definitions/d6fe8/full", _#defs."/definitions/f52d1/full"])
	})

	// CANFD Networks
	//
	// List of CANFD networks. Entries can be deactivated with when.
	_#defs: "/definitions/9dce0/full": [..._#defs."/definitions/d92db/full"]

	// IPv4-Address of the Gateway
	_#defs: "/definitions/a0f9c/full": matchN(>=1, [_#defs."/definitions/779cd/full", _#defs."/definitions/ea732/full"])

	// Absolute or relative path to a source file of a simulation
	// node. Relative path specifications are resolved relative to
	// the defining configuration file.
	_#defs: "/definitions/a10be/full": matchN(>=1, [=~"^.*\\.[Cc][Aa][Nn]$", =~"^.*\\.[Cc][Ss]$", =~"^.*\\.[Ss][Ll][Nn]$", =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// Absolute or relative path to a vmodule file. Relative path
	// specifications are resolved relative to the configuration
	// file.
	_#defs: "/definitions/b1f6d/full": matchN(>=1, [=~"^.*\\.[vV][mM][oO][dD][uU][lL][eE]$", =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// Activates the TCP Delayed Ack Option.
	_#defs: "/definitions/b4b72/full": matchN(>=1, [_#defs."/definitions/779cd/full", bool])

	// Global configuration for the TCP/IP stack.
	_#defs: "/definitions/b73a4/full": matchN(>=1, [close({
		// If set to operating-system, the machines configuration is used.
		// If set to canoe, a custom configuration can be provided
		"selected-stack"!: "operating-system"
	}), close({
		// If set to operating-system, the machines configuration is used.
		// If set to canoe, a custom configuration can be provided
		"selected-stack"!: matchN(>=1, ["canoe", _#defs."/definitions/779cd/full"])
		"activate-routing"?:         _#defs."/definitions/6d6c1/full"
		"tcp-delayed-ack"?:          _#defs."/definitions/b4b72/full"
		"timestamp-option-RFC1323"?: _#defs."/definitions/31725/full"
		ttl?:                        _#defs."/definitions/ee197/full"
		"ipv4-gateway"?:             _#defs."/definitions/a0f9c/full"
		"ipv6-gateway"?:             _#defs."/definitions/e231b/full"
	})])

	_#defs: "/definitions/b88a6/full": matchN(>=1, [_#defs."/definitions/4de3d/full", [..._#defs."/definitions/4de3d/full"]])

	// Timing conditions
	//
	// Timing conditions for a replay block.
	_#defs: "/definitions/b8d33/full": close({
		// The condition when the replay shall start.
		condition?: matchN(>=1, ["immediately", "first-event-time", "delayed", _#defs."/definitions/779cd/full"])

		// The delay in ms if the condition 'delayed' is selected. No
		// effect otherwise.
		"delay-ms"?: matchN(>=1, [int & >=0 & <=9223372036854775807, _#defs."/definitions/779cd/full"])
	})

	// IPv6 address
	_#defs: "/definitions/bbbd7/full": matchN(>=1, [=~"^([0-9A-Fa-f]{1,4}(:[0-9A-Fa-f]{1,4}){7}|:(:[0-9A-Fa-f]{1,4}){1,7}|([0-9A-Fa-f]{1,4}:){1,7}:|::|([0-9A-Fa-f]{1,4}:){1}(:[0-9A-Fa-f]{1,4}){1,6}|([0-9A-Fa-f]{1,4}:){2}(:[0-9A-Fa-f]{1,4}){1,5}|([0-9A-Fa-f]{1,4}:){3}(:[0-9A-Fa-f]{1,4}){1,4}|([0-9A-Fa-f]{1,4}:){4}(:[0-9A-Fa-f]{1,4}){1,3}|([0-9A-Fa-f]{1,4}:){5}(:[0-9A-Fa-f]{1,4}){1,2}|([0-9A-Fa-f]{1,4}:){6}(:[0-9A-Fa-f]{1,4}){1})$", _#defs."/definitions/779cd/full" & string])

	// Advanced logging configurations
	_#defs: "/definitions/c55d3/full": close({
		"warn-overwritten-log-file"?: matchN(>=1, [bool, _#defs."/definitions/779cd/full"])
		"show-error-on-data-loss"?: matchN(>=1, [bool, _#defs."/definitions/779cd/full"])
	})

	// CAN Replay Blocks
	//
	// List of CAN replay blocks. Entries can be deactivated with
	// when.
	_#defs: "/definitions/c67f4/full": [..._#defs."/definitions/f68e2/full"]

	// Absolute or relative path to a SIL Kit config file (.yaml or
	// .json). Relative path specifications are resolved relative to
	// the configuration file.
	_#defs: "/definitions/c9f2a/full": matchN(>=1, [=~"^.*\\.[yY][aA][mM][lL]$", =~"^.*\\.[jJ][sS][oO][nN]$", =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// Scenarios
	//
	// List of scenarios with the option to define / override
	// variables or defines.
	_#defs: "/definitions/d1a67/full": [..._#defs."/definitions/4909e/full"]

	// A network node represented by this application.
	_#defs: "/definitions/d4ffb/full": close({
		network!:         _#defs."/definitions/17e6a/full"
		"database-node"?: _#defs."/definitions/21023/full"
		"lin-role"?: matchN(>=1, [_#defs."/definitions/183d9/full", [..._#defs."/definitions/183d9/full"]])
		"tcp-ip-stack-adapter"?: _#defs."/definitions/907df/full"
	})

	// Define to be passed to capl / vcdl.
	_#defs: "/definitions/d6fe8/full": =~"^([a-zA-Z_]|([a-zA-Z_][a-zA-Z0-9_]*)?\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\})[a-zA-Z0-9_]*(=((0|[1-9][0-9]*)|(\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\})|[Tt]rue|[Ff]alse))?$"

	// CANFD network
	//
	// A Network using the CANFD protocol taking part in a simulation.
	_#defs: "/definitions/d92db/full": close({
		name!:      _#defs."/definitions/038dc/full"
		when?:      _#defs."/definitions/09e40/full"
		databases?: _#defs."/definitions/01ff2/full"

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
		mapping?: _#defs."/definitions/0f9b3/full"
	})

	// Absolute or relative path to a vsysvar file. Relative path
	// specifications are resolved relative to the configuration
	// file.
	_#defs: "/definitions/dc7e6/full": matchN(>=1, [=~"^.*\\.[vV][sS][yY][sS][vV][aA][rR]$", =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// Simulation node configuration for the TCP/IP stack.
	_#defs: "/definitions/dfa4a/full": matchN(>=1, [close({
		// If set to operating-system, the machines configuration is used.
		// If set to canoe, the configuration on the global level is used
		// (this requires
		// globals-settings/ethernet-settings/tcp-ip-stack/selected-stack
		// to be set to canoe).
		// If set to individual, a custom configuration can be provided
		"selected-stack"!: "operating-system" | "canoe"
	}), close({
		// If set to operating-system, the machines configuration is used.
		// If set to canoe, the configuration on the global level is used
		// (this requires
		// globals-settings/ethernet-settings/tcp-ip-stack/selected-stack
		// to be set to canoe).
		// If set to individual, a custom configuration can be provided
		"selected-stack"!: matchN(>=1, ["individual", _#defs."/definitions/779cd/full"])
		"activate-routing"?:         _#defs."/definitions/6d6c1/full"
		"tcp-delayed-ack"?:          _#defs."/definitions/b4b72/full"
		"timestamp-option-RFC1323"?: _#defs."/definitions/31725/full"
		ttl?:                        _#defs."/definitions/ee197/full"
		"ipv4-gateway"?:             _#defs."/definitions/a0f9c/full"
		"ipv6-gateway"?:             _#defs."/definitions/e231b/full"
	})])

	// IPv6-Address of the Gateway
	_#defs: "/definitions/e231b/full": matchN(>=1, [_#defs."/definitions/779cd/full", _#defs."/definitions/bbbd7/full"])

	// FDX
	//
	// FDX settings. Entry can be deactivated with when.
	_#defs: "/definitions/e4b54/full": close({
		when?: _#defs."/definitions/09e40/full"

		// Protocol to be used as transport layer for the FDX protocol
		"transport-layer"!: matchN(>=1, ["udp/ipv4" | "udp/ipv6" | "tcp/ipv4" | "tcp/ipv6", _#defs."/definitions/779cd/full"])

		// Number of the UDP or TCP port to be used for the FDX protocol
		port!: matchN(>=1, [int & >=0 & <=65535, _#defs."/definitions/779cd/full"])

		// List of XML files that describe which signals or variables are
		// to be exchanged and the manner in which this is to occur
		// (e.g., with regard to grouping). Each entry can be deactivated
		// with when.
		"description-files"?: [...close({
			when?:        _#defs."/definitions/09e40/full"
			"file-path"!: _#defs."/definitions/42d39/full"
		})]
	})

	// Logging Block
	//
	// Configuration of the standalone logging block.
	_#defs: "/definitions/e94dc/full": close({
		"file-name"!: _#defs."/definitions/799e1/full"
		"logging-events"?: [...matchN(>=1, ["bus" | "diagnostic" | "internal" | "statistic" | "system-variable" | "test", _#defs."/definitions/779cd/full"])]
		advanced?: _#defs."/definitions/c55d3/full"
	})

	// IPv4 address
	_#defs: "/definitions/ea732/full": matchN(>=1, [=~"((1?[0-9]?[0-9]|2[0-4][0-9]|25[0-5])\\.){3}(1?[0-9]?[0-9]|2[0-4][0-9]|25[0-5])", _#defs."/definitions/779cd/full" & string])

	// Time To Live.
	_#defs: "/definitions/ee197/full": matchN(>=1, [int & >=0, _#defs."/definitions/779cd/full"])

	// Functional mockup units
	//
	// List of functional mockup units. Entries can be deactivated
	// with when.
	_#defs: "/definitions/f276a/full": [..._#defs."/definitions/37850/full"]

	// List of defines to be passed to capl / vcdl.
	_#defs: "/definitions/f52d1/full": [..._#defs."/definitions/d6fe8/full"]

	// Global Settings
	//
	// Global settings for all scenarios.
	_#defs: "/definitions/f5db4/full": matchIf({
		"time-source"!: "internal-scaled"
		...
	}, {
		"time-scaling-factor"?: matchN(>=1, [>0 & <=1.7976931348623157e+308, "as-fast-as-possible", _#defs."/definitions/779cd/full"])
		...
	}, _) & {
		...
	} & close({
		"ethernet-settings"?:   _#defs."/definitions/843bf/full"
		"time-scaling-factor"?: _

		// Time source for the simulation.
		"time-source"?: matchN(>=1, [_#defs."/definitions/779cd/full", "internal-realtime", "external-software", "internal-scaled"])
	})

	// CAN replay block
	//
	// A replay block for the CAN protocol.
	_#defs: "/definitions/f68e2/full": close({
		name!:        _#defs."/definitions/038dc/full"
		when?:        _#defs."/definitions/09e40/full"
		"file-path"!: _#defs."/definitions/79394/full"

		// Replay starts with measurement start
		"replay-on-measurement-start"?: matchN(>=1, [bool, _#defs."/definitions/779cd/full"])

		// Send system variable values.
		"send-system-variables"?: matchN(>=1, [bool, _#defs."/definitions/779cd/full"])
		"start-timing-condition"?: _#defs."/definitions/b8d33/full"
		"channel-mapping"?:        _#defs."/definitions/300bd/full"

		// Replay the tx messages.
		"send-tx-messages"?: matchN(>=1, [bool, _#defs."/definitions/779cd/full"])

		// Replay the rx messages.
		"send-rx-messages"?: matchN(>=1, [bool, _#defs."/definitions/779cd/full"])
	})

	// Variables
	//
	// List of variables to be used in this configuration file.
	_#defs: "/definitions/f9fcb/full": [..._#defs."/definitions/03ea7/full"]

	// venvironment schema
	_#defs: "/definitions/fdb66/full": close({
		version!:                   _#defs."/definitions/29b8a/full"
		"global-settings"?:         _#defs."/definitions/f5db4/full"
		includes?:                  _#defs."/definitions/85495/full"
		variables?:                 _#defs."/definitions/f9fcb/full"
		"application-models"?:      _#defs."/definitions/90d4b/full"
		datasources?:               _#defs."/definitions/015cb/full"
		"functional-mockup-units"?: _#defs."/definitions/f276a/full"
		"sil-kit"?:                 _#defs."/definitions/37df6/full"
		fdx?:                       _#defs."/definitions/e4b54/full"
		defines?:                   _#defs."/definitions/405a8/full"
		"system-variables"?:        _#defs."/definitions/3eaba/full"
		"xcp-configuration-files"?: _#defs."/definitions/05c88/full"
		logging?:                   _#defs."/definitions/e94dc/full"
		"simulation-nodes"?:        _#defs."/definitions/68979/full"
		databases?:                 _#defs."/definitions/13e53/full"
		"can-networks"?:            _#defs."/definitions/828be/full"
		"canfd-networks"?:          _#defs."/definitions/9dce0/full"
		"ethernet-networks"?:       _#defs."/definitions/7d2f0/full"
		"can-replay-blocks"?:       _#defs."/definitions/c67f4/full"
		"ethernet-replay-blocks"?:  _#defs."/definitions/159ba/full"
		scenarios?:                 _#defs."/definitions/d1a67/full"
	})

	// CAN network
	//
	// A Network using the CAN protocol taking part in a simulation.
	_#defs: "/definitions/fe7b6/full": close({
		name!:      _#defs."/definitions/038dc/full"
		when?:      _#defs."/definitions/09e40/full"
		databases?: _#defs."/definitions/01ff2/full"

		// Baudrate in Baud.
		baudrate?: matchN(>=1, [int & >=0 & <=9223372036854775807, _#defs."/definitions/779cd/full"])

		// Index of the Application Channel. Each busytype should provide
		// consecutive indices. Starts counting at 1. Value between 1 and
		// 255. Value '0' is not allowed. Caution: CAN and CANFD share
		// the Application Channels!
		"application-channel"?: matchN(>=1, [int & >=1 & <=255, _#defs."/definitions/779cd/full"])
		mapping?: _#defs."/definitions/0f9b3/full"
	})
}

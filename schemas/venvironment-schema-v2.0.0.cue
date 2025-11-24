package mypackage

import "list"

#Venvironment_schema_v2_0_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	_#defs."/definitions/b75f6/full"

	// CAN Networks
	//
	// List of Ethernet networks. Entries can be deactivated with
	// when.
	_#defs: "/definitions/02b4a/full": [..._#defs."/definitions/67e58/full"]

	// A C-identifier for this element (case sensitive)
	_#defs: "/definitions/038dc/full": =~"^[a-zA-Z_][a-zA-Z0-9_]*$"

	// MAC-Address of the current TcpIpStack. (Can't be a multicast
	// address.)
	_#defs: "/definitions/04e4b/full": matchN(>=1, [=~"[0-9a-fA-F][02468aceACE](:[0-9a-fA-F]{2}){5}", _#defs."/definitions/779cd/full" & string])

	// CAN replay block
	//
	// A replay block for the CAN protocol.
	_#defs: "/definitions/067be/full": close({
		name!:        _#defs."/definitions/038dc/full"
		when?:        _#defs."/definitions/09e40/full"
		"file-path"!: _#defs."/definitions/79394/full"

		// Replay starts with measurement start.
		"replay-on-measurement-start"?: matchN(>=1, [bool, _#defs."/definitions/779cd/full"])

		// Send system variable values.
		"send-system-variables"?: matchN(>=1, [bool, _#defs."/definitions/779cd/full"])
		"start-timing-condition"?: _#defs."/definitions/0a52d/full"
		"channel-mapping"?:        _#defs."/definitions/d8afe/full"

		// Replay the tx messages.
		"send-tx-messages"?: matchN(>=1, [bool, _#defs."/definitions/779cd/full"])

		// Replay the rx messages.
		"send-rx-messages"?: matchN(>=1, [bool, _#defs."/definitions/779cd/full"])
	})

	// Maximum Transmission Unit.
	_#defs: "/definitions/06c1d/full": matchN(>=1, [int & >=1 & <=1500, _#defs."/definitions/779cd/full"])

	// CANFD network
	//
	// A Network using the CANFD protocol taking part in a simulation.
	_#defs: "/definitions/077d5/full": close({
		name!:     _#defs."/definitions/038dc/full"
		when?:     _#defs."/definitions/09e40/full"
		database?: _#defs."/definitions/17e6a/full"

		// Operation Mode setting (iso or non-iso Mode).
		mode?: matchN(>=1, ["iso" | "non-iso", _#defs."/definitions/779cd/full"])

		// Baudrate for the arbitration phase of CAN FD in Baud.
		"arbitration-baudrate"?: matchN(>=1, [int & >=0 & <=2000000, _#defs."/definitions/779cd/full"])

		// Baudrate for the data phase of CAN FD.
		"data-baudrate"?: matchN(>=1, [int & >=0 & <=10000000, _#defs."/definitions/779cd/full"])

		// Index of the Application Channel. Each busytype should provide
		// consecutive indices. Starts counting at 1. Value between 1 and
		// 255. Value '0' is not allowed. Caution: CAN and CANFD share
		// the Application Channels!
		"application-channel"?: matchN(>=1, [int & >=1 & <=255, _#defs."/definitions/779cd/full"])
		mapping?: _#defs."/definitions/ad271/full"
	})

	_#defs: "/definitions/09338/full": int & >=0 & <=65535

	// Declares when to add this node.
	_#defs: "/definitions/09e40/full": matchN(>=1, [string, bool])

	// Timing conditions
	//
	// Timing conditions for a replay block.
	_#defs: "/definitions/0a52d/full": close({
		// The condition when the replay shall start.
		condition?: matchN(>=1, ["immediately", "first-event-time", "delayed", _#defs."/definitions/779cd/full"])
		"delay-ms"?: _#defs."/definitions/0cd26/full"
	})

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

	_#defs: "/definitions/0cd26/full": _#defs."/definitions/6daff/full"

	_#defs: "/definitions/17e6a/full": matchN(>=1, [=~"^[a-zA-Z_][a-zA-Z0-9_]*$", =~"^([a-zA-Z_][a-zA-Z0-9_]*)?\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}[a-zA-Z0-9_]*$"])

	// System variables
	//
	// Absolute or relative path to an external file containing system
	// variables. Relative path specifications are resolved relative
	// to the defining configuration file.
	_#defs: "/definitions/21f87/full": close({
		when?: _#defs."/definitions/09e40/full"
		"file-path"!: matchN(>=1, [_#defs."/definitions/dc7e6/full", [..._#defs."/definitions/dc7e6/full"]])
	})

	// XCP files
	//
	// Absolute or relative path to an external xcpcfg file. Relative
	// path specifications are resolved relative to the defining
	// configuration file.
	_#defs: "/definitions/375dd/full": close({
		when?: _#defs."/definitions/09e40/full"
		"file-path"!: matchN(>=1, [matchN(>=1, [_#defs."/definitions/568cc/full", _#defs."/definitions/a220f/full"]), [...matchN(>=1, [_#defs."/definitions/568cc/full", _#defs."/definitions/a220f/full"])]])
	})

	_#defs: "/definitions/39ed5/full": int & >=0 & <=18446744073709551615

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

	// CAN Networks
	//
	// List of CAN networks. Entries can be deactivated with when.
	_#defs: "/definitions/46542/full": [..._#defs."/definitions/fe737/full"]

	// Ethernet Replay Blocks
	//
	// List of ethernet replay blocks. Entries can be deactivated with
	// when.
	_#defs: "/definitions/4ae5b/full": [..._#defs."/definitions/7d0bc/full"]

	// Application Model
	//
	// Represents an application used in a scenario
	_#defs: "/definitions/4b905/full": close({
		when?:        _#defs."/definitions/09e40/full"
		"file-path"!: _#defs."/definitions/b8a7b/full"
		defines?:     _#defs."/definitions/f52d1/full"
	})

	// Reference to external datasource files (.vcdl/.vcodm). Absolute
	// or relative path. Relative path specifications are resolved
	// relative to the defining configuration file.
	_#defs: "/definitions/4de3d/full": matchN(>=1, [=~"^.*\\.[vV][cC][dD][lL]$", =~"^.*\\.[vV][cC][oO][dD][mM]$", =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// Absolute or relative path to an external database file
	// (.arxml/.dbc/.ldf). Relative path specifications are resolved
	// relative to the YAML configuration file.
	_#defs: "/definitions/5349d/full": matchN(>=1, [=~"^.*\\.[Aa][Rr][Xx][Mm][Ll]$", =~"^.*\\.[Dd][Bb][Cc]$", =~"^.*\\.[Ll][Dd][Ff]$", =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// Absolute or relative path to a xcpcfg file. Relative path
	// specifications are resolved relative to the configuration
	// file.
	_#defs: "/definitions/568cc/full": matchN(>=1, [=~"^.*\\.[xX][cC][pP][cC][fF][gG]$", =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// Global configuration for the TCP/IP stack.
	_#defs: "/definitions/56b2f/full": matchN(>=1, [close({
		// If set to operating-system, the machines configuration is used.
		// If set to canoe, a custom configuration can be provided
		"selected-stack"!: "operating-system"
	}), close({
		// If set to operating-system, the machines configuration is used.
		// If set to canoe, a custom configuration can be provided
		"selected-stack"!: matchN(>=1, ["canoe", _#defs."/definitions/779cd/full"])
		"activate-routing"?: _#defs."/definitions/6d6c1/full"
		"tcp-delayed-ack"?:  _#defs."/definitions/b4b72/full"
		"ipv4-gateway"?:     _#defs."/definitions/a0f9c/full"
		"ipv6-gateway"?:     _#defs."/definitions/e231b/full"
	})])

	// Variables
	//
	// List of variables to be used in this configuration file.
	_#defs: "/definitions/57928/full": [..._#defs."/definitions/ce2b5/full"]

	// Datasources
	//
	// The definition of datasources used by application models. Input
	// files can be deactivated with when.
	_#defs: "/definitions/5cec7/full": close({
		"input-files"?: [...close({
			when?:        _#defs."/definitions/09e40/full"
			"file-path"!: _#defs."/definitions/b88a6/full"
			defines?:     _#defs."/definitions/f52d1/full"
		})]
	})

	// List of IPv6 addresses with their subnet definition
	_#defs: "/definitions/66666/full": [...close({
		address!: _#defs."/definitions/bbbd7/full"

		// Subnetprefix of an IPv6 Address
		"subnet-prefix-length"!: matchN(>=1, [int & >=0 & <=128, _#defs."/definitions/779cd/full"])
	})]

	// Ethernet network
	//
	// A Network using the Ethernet protocol taking part in a
	// simulation.
	_#defs: "/definitions/67e58/full": close({
		name!:                   _#defs."/definitions/038dc/full"
		when?:                   _#defs."/definitions/09e40/full"
		database?:               _#defs."/definitions/17e6a/full"
		"tcp-ip-stack-adapter"?: _#defs."/definitions/907df/full"
		mapping?:                _#defs."/definitions/ad271/full"

		// Index of the Application Channel. Each busytype should provide
		// consecutive indices. Starts counting at 1. Value between 1 and
		// 32. Value '0' is not allowed.
		"application-channel"?: matchN(>=1, [_#defs."/definitions/779cd/full", int & >=1 & <=32])
	})

	// Application Models
	//
	// List of application models representing some program. Entries
	// can be deactivated with when.
	_#defs: "/definitions/6939d/full": [..._#defs."/definitions/4b905/full"]

	// Simulation node configuration for the TCP/IP stack.
	_#defs: "/definitions/6a522/full": matchN(>=1, [close({
		// If set to operating-system, the machines configuration is used.
		// If set to canoe, the configuration on the global level is used
		// (this requires
		// globals-settings/ethernet/tcp-ip-stack/selected-stack to be
		// set to canoe).
		// If set to individual, a custom configuration can be provided
		"selected-stack"!: "operating-system" | "canoe"
	}), close({
		// If set to operating-system, the machines configuration is used.
		// If set to canoe, the configuration on the global level is used
		// (this requires
		// globals-settings/ethernet/tcp-ip-stack/selected-stack to be
		// set to canoe).
		// If set to individual, a custom configuration can be provided
		"selected-stack"!: matchN(>=1, ["individual", _#defs."/definitions/779cd/full"])
		"activate-routing"?: _#defs."/definitions/6d6c1/full"
		"tcp-delayed-ack"?:  _#defs."/definitions/b4b72/full"
		"ipv4-gateway"?:     _#defs."/definitions/a0f9c/full"
		"ipv6-gateway"?:     _#defs."/definitions/e231b/full"
	})])

	// Activates TCP Routing
	_#defs: "/definitions/6d6c1/full": matchN(>=1, [bool, _#defs."/definitions/779cd/full"])

	_#defs: "/definitions/6daff/full": matchN(>=1, [_#defs."/definitions/779cd/full", _#defs."/definitions/815f9/full"])

	_#defs: "/definitions/779cd/full": =~"\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}"

	// Absolute or relative path to a replay file. Relative path
	// specifications are resolved relative to the configuration
	// file.
	_#defs: "/definitions/79394/full": matchN(>=1, [=~"^.*\\.[bB][lL][fF]$", =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// Name of a blf file, supporting the field codes: {ComputerName},
	// {LocalTime}, {MeasurementIndex}, {MeasurementStart},
	// {IncSize|001|100MB} and {IncTime|001|01h00m}.
	_#defs: "/definitions/799e1/full": matchN(>=1, [string, =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// Ethernet replay block
	//
	// A replay block for the ethernet protocol.
	_#defs: "/definitions/7d0bc/full": close({
		name!:        _#defs."/definitions/038dc/full"
		when?:        _#defs."/definitions/09e40/full"
		"file-path"!: _#defs."/definitions/79394/full"

		// Replay starts with measurement start
		"replay-on-measurement-start"?: matchN(>=1, [bool, _#defs."/definitions/779cd/full"])

		// Send system variable values.
		"send-system-variables"?: matchN(>=1, [bool, _#defs."/definitions/779cd/full"])
		"start-timing-condition"?: _#defs."/definitions/0a52d/full"
		"channel-mapping"?:        _#defs."/definitions/d8afe/full"
	})

	// Databases
	//
	// List of databases. Entries can be deactivated with when.
	_#defs: "/definitions/7f50f/full": [..._#defs."/definitions/8d374/full"]

	_#defs: "/definitions/81058/full": matchN(>=1, [_#defs."/definitions/779cd/full", _#defs."/definitions/09338/full"])

	_#defs: "/definitions/815f9/full": int & >=0 & <=9223372036854775807

	// Include files
	//
	// Include a different file (similar to #include of the c
	// preprocessor). The order of includes does not matter. Circular
	// / multiple includes are resolved correctly.
	_#defs: "/definitions/85495/full": matchN(1, [_#defs."/definitions/85495/local/one", [..._#defs."/definitions/85495/local/one"]])

	_#defs: "/definitions/85495/local/one": =~"\\.([Yy][Aa]?[Mm][Ll]|[Jj][Ss][Oo][Nn])$"

	// List of networks represented by this application.
	_#defs: "/definitions/862d0/full": [..._#defs."/definitions/9db67/full"]

	// SIL Kit
	//
	// SIL Kit settings. Entry can be deactivated with when.
	_#defs: "/definitions/8984d/full": close({
		when?: _#defs."/definitions/09e40/full"

		// The URI of the registry.
		"registry-uri"?: matchN(>=1, [=~"^[^:]+://[^:/]+(:[0-9]+)?(/[^?#/]+)*(\\?([^=#&]+=[^=#&]+)(&([^=#&]+=[^=#&]+))*)?(#.+)?", _#defs."/definitions/779cd/full" & string])

		// Name used by the simulation tool to join a simulation as a
		// participant at the start of a measurement.
		"participant-name"!: matchN(>=1, [string, _#defs."/definitions/779cd/full"])
		"config-file-path"?: _#defs."/definitions/c9f2a/full"

		// Time length of a single simulation step. Valid only for the
		// time-source "external-software".
		"simulation-step-in-micro-sec"?: matchN(>=1, [int & >=0 & <=9223372036854775, _#defs."/definitions/779cd/full"])

		// Maximum waiting time for the other simulation participants.
		// Valid only for the time-source "external-software".
		"life-cycle-event-timeout-in-sec"?: matchN(>=1, [int & >=0 & <=9223372036, _#defs."/definitions/779cd/full"])
	})

	// Absolute or relative path to a source file of a functional
	// mockup unit (.fmu). Relative path specifications are resolved
	// relative to the defining configuration file.
	_#defs: "/definitions/8af01/full": matchN(>=1, [=~"^.*\\.[Ff][Mm][Uu]$", =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// Database
	//
	// Absolute or relative path to an external database file (.dbc /
	// .ldf / ...). Relative path specifications are resolved
	// relative to the defining configuration file.
	_#defs: "/definitions/8d374/full": close({
		name!: _#defs."/definitions/038dc/full"
		when?: _#defs."/definitions/09e40/full"

		// Select a network from the database (cluster name if .arxml). If
		// selected, 'name' must match 'network-name'.
		"network-name"?: string
		"file-path"!:    _#defs."/definitions/5349d/full"
	})

	// Logging Block
	//
	// Configuration of the logging for the environment.
	_#defs: "/definitions/8d971/full": close({
		"file-name"!: _#defs."/definitions/799e1/full"
		"logging-events"?: [...matchN(>=1, ["application-layer" | "bus" | "diagnostic" | "internal" | "statistic" | "system-variable" | "test", _#defs."/definitions/779cd/full"])]
		advanced?: _#defs."/definitions/a53a3/full"
	})

	// Address configuration for an TCP/IP stack.
	_#defs: "/definitions/907df/full": close({
		"mac-address"?:   _#defs."/definitions/04e4b/full"
		mtu?:             _#defs."/definitions/06c1d/full"
		"ipv4-settings"?: _#defs."/definitions/952c9/full"
		"ipv6-settings"?: _#defs."/definitions/0cca7/full"
		vlans?:           _#defs."/definitions/0b970/full"
	})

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

	// LIN network
	//
	// A network using the LIN protocol taking part in a simulation.
	_#defs: "/definitions/974c5/full": close({
		name!:     _#defs."/definitions/038dc/full"
		when?:     _#defs."/definitions/09e40/full"
		database?: _#defs."/definitions/17e6a/full"

		// Index of the Application Channel. Each bus type should provide
		// consecutive indices. Starts counting at 1. Value between 1 and
		// 64. Value '0' is not allowed.
		"application-channel"?: matchN(>=1, [int & >=1 & <=255, _#defs."/definitions/779cd/full"])
		mapping?: _#defs."/definitions/ad271/full"

		// Working mode of the LIN interface.
		mode?: matchN(>=1, ["commander", "responder", _#defs."/definitions/779cd/full"])
	})

	// Scenario
	//
	// A scenario with the option to define / override variables or
	// defines.
	_#defs: "/definitions/9b42a/full": close({
		name!: matchN(0, ["Default"]) & =~"^[a-zA-Z_][a-zA-Z0-9_]*$"
		variables?: _#defs."/definitions/57928/full"
		defines?:   _#defs."/definitions/f52d1/full"
	})

	// Define
	//
	// Defines to be passed to capl / vcdl.
	_#defs: "/definitions/9d23c/full": close({
		when?: _#defs."/definitions/09e40/full"
		define!: matchN(>=1, [_#defs."/definitions/d6fe8/full", _#defs."/definitions/f52d1/full"])
	})

	// A network node represented by this application.
	_#defs: "/definitions/9db67/full": close({
		network!:                _#defs."/definitions/17e6a/full"
		"tcp-ip-stack-adapter"?: _#defs."/definitions/907df/full"
	})

	// IPv4-Address of the Gateway
	_#defs: "/definitions/a0f9c/full": matchN(>=1, [_#defs."/definitions/779cd/full", _#defs."/definitions/ea732/full"])

	// Absolute or relative path to a source file of a simulation
	// node. Relative path specifications are resolved relative to
	// the defining configuration file.
	_#defs: "/definitions/a19ff/full": matchN(>=1, [=~"^.*\\.[Cc][Aa][Nn]$", =~"^.*\\.[Cc][Aa][Nn][Ee][Nn][Cc][Rr]$", =~"^.*\\.[Cc][Ss]$", =~"^.*\\.[Ss][Ll][Nn]$", =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// Absolute or relative path to a YAML file. Relative path
	// specifications are resolved relative to the configuration
	// file.
	_#defs: "/definitions/a220f/full": matchN(>=1, [=~"^.*\\.[Yy][Aa]?[Mm][Ll]$", =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// Advanced logging configurations.
	_#defs: "/definitions/a53a3/full": close({
		"warn-overwritten-log-file"?: matchN(>=1, [bool, _#defs."/definitions/779cd/full"])
		"show-error-on-data-loss"?: matchN(>=1, [bool, _#defs."/definitions/779cd/full"])
	})

	// Simulation Nodes
	//
	// A list of simulation nodes used in a simulation. Entries can be
	// deactivated with when.
	_#defs: "/definitions/aa621/full": [..._#defs."/definitions/d8a64/full"]

	// Define the mapping of application channels to an underlying
	// layer.
	_#defs: "/definitions/ad271/full": matchN(>=1, [_#defs."/definitions/779cd/full", "internal-simulator", "external-sil-kit"])

	// Absolute or relative path to a vmodule file. Relative path
	// specifications are resolved relative to the configuration
	// file.
	_#defs: "/definitions/b1f6d/full": matchN(>=1, [=~"^.*\\.[vV][mM][oO][dD][uU][lL][eE]$", =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// Global Settings
	//
	// Global settings for all scenarios.
	_#defs: "/definitions/b3abd/full": matchIf({
		"time-source"!: "internal-scaled"
		...
	}, {
		"time-scaling-factor"?: matchN(>=1, [>0 & <=1e+37, "as-fast-as-possible", _#defs."/definitions/779cd/full"])
		...
	}, _) & {
		...
	} & close({
		ethernet?: _#defs."/definitions/cdf60/full"
		database?: _#defs."/definitions/c18ab/full"

		// User defined settings for namespace generation in the .Net
		// typelib. Default complies with the setting "Automatic
		// Qualification"
		"database-dotnet-namespace-generation"?: [_, ...] & [...matchN(>=1, ["use-network" | "use-database" | "use-frame" | "use-node", _#defs."/definitions/779cd/full"])]
		"time-scaling-factor"?: _

		// Time source for the simulation. Operate without hardware and
		// simulate all buses completely.
		// 'internal-realtime': The time response of the measurement (time
		// basis) is controlled internally.
		// 'external-software': The time response of the measurement (time
		// basis) is controlled by an external program.
		// 'internal-scaled': The simulation speed is provided through the
		// property time-scaling-factor.
		"time-source"?: matchN(>=1, ["internal-realtime" | "external-software" | "internal-scaled", _#defs."/definitions/779cd/full"])
	})

	// Activates the TCP Delayed Ack Option.
	_#defs: "/definitions/b4b72/full": matchN(>=1, [_#defs."/definitions/779cd/full", bool])

	// venvironment schema
	_#defs: "/definitions/b75f6/full": close({
		version!:                   _#defs."/definitions/cb919/full"
		"global-settings"?:         _#defs."/definitions/b3abd/full"
		includes?:                  _#defs."/definitions/85495/full"
		variables?:                 _#defs."/definitions/57928/full"
		"application-models"?:      _#defs."/definitions/6939d/full"
		datasources?:               _#defs."/definitions/5cec7/full"
		"functional-mockup-units"?: _#defs."/definitions/bbc08/full"
		"sil-kit"?:                 _#defs."/definitions/8984d/full"
		fdx?:                       _#defs."/definitions/e4b54/full"
		defines?:                   _#defs."/definitions/405a8/full"
		"system-variables"?:        _#defs."/definitions/3eaba/full"
		"xcp-configuration-files"?: _#defs."/definitions/bdaa7/full"
		logging?:                   _#defs."/definitions/8d971/full"
		"simulation-nodes"?:        _#defs."/definitions/aa621/full"
		databases?:                 _#defs."/definitions/7f50f/full"
		"can-networks"?:            _#defs."/definitions/46542/full"
		"canfd-networks"?:          _#defs."/definitions/fe291/full"
		"ethernet-networks"?:       _#defs."/definitions/02b4a/full"
		"lin-networks"?:            _#defs."/definitions/d240d/full"
		"can-replay-blocks"?:       _#defs."/definitions/c969a/full"
		"ethernet-replay-blocks"?:  _#defs."/definitions/4ae5b/full"
		scenarios?:                 _#defs."/definitions/bf151/full"
	})

	_#defs: "/definitions/b88a6/full": matchN(>=1, [_#defs."/definitions/4de3d/full", [..._#defs."/definitions/4de3d/full"]])

	// Absolute or relative path to a source file of an application
	// model (can/canencr/cs/sln/py/vmodule). Relative path
	// specifications are resolved relative to the defining
	// configuration file.
	_#defs: "/definitions/b8a7b/full": matchN(>=1, [=~"^.*\\.[Cc][Ss]$", =~"^.*\\.[Pp][Yy]$", =~"^.*\\.[Ss][Ll][Nn]$", =~"^.*\\.[Cc][Aa][Nn]$", =~"^.*\\.[Cc][Aa][Nn][Ee][Nn][Cc][Rr]$", =~"^.*\\.[vV][mM][oO][dD][uU][lL][eE]$", =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// IPv6 address
	_#defs: "/definitions/bbbd7/full": matchN(>=1, [=~"^([0-9A-Fa-f]{1,4}(:[0-9A-Fa-f]{1,4}){7}|:(:[0-9A-Fa-f]{1,4}){1,7}|([0-9A-Fa-f]{1,4}:){1,7}:|::|([0-9A-Fa-f]{1,4}:){1}(:[0-9A-Fa-f]{1,4}){1,6}|([0-9A-Fa-f]{1,4}:){2}(:[0-9A-Fa-f]{1,4}){1,5}|([0-9A-Fa-f]{1,4}:){3}(:[0-9A-Fa-f]{1,4}){1,4}|([0-9A-Fa-f]{1,4}:){4}(:[0-9A-Fa-f]{1,4}){1,3}|([0-9A-Fa-f]{1,4}:){5}(:[0-9A-Fa-f]{1,4}){1,2}|([0-9A-Fa-f]{1,4}:){6}(:[0-9A-Fa-f]{1,4}){1})$", _#defs."/definitions/779cd/full" & string])

	// Functional mockup units
	//
	// List of functional mockup units. Entries can be deactivated
	// with when.
	_#defs: "/definitions/bbc08/full": [..._#defs."/definitions/dfa5a/full"]

	// XCP files
	//
	// List of XCP configuration files (entries can be deactivated
	// with when)
	_#defs: "/definitions/bdaa7/full": [..._#defs."/definitions/375dd/full"]

	// Scenarios
	//
	// List of scenarios with the option to define / override
	// variables or defines.
	_#defs: "/definitions/bf151/full": [..._#defs."/definitions/9b42a/full"]

	// Global settings for database
	_#defs: "/definitions/c18ab/full": {
		additionalProperties?: _|_

		// Configure the PDU layer in relation to AUTOSAR databases.
		// 'no-pdus' : Creation of frames only
		// 'from-autosar-4.0' : Creation of AUTOSAR PDUs for AUTOSAR DBs
		// >= 4.0
		// 'from-autosar-4.2' : Creation of AUTOSAR PDUs for AUTOSAR DBs
		// >= 4.2
		"autosar-pdu-layer"?: matchN(>=1, ["no-pdus" | "from-autosar-4.0" | "from-autosar-4.2", _#defs."/definitions/779cd/full"])

		// Control naming of text table entries and influence signal
		// qualification. Use text from COMPU-CONST nodes or SHORT-LABEL
		// nodes.
		"autosar-text-table-entries"?: matchN(>=1, ["compu-const" | "short-label", _#defs."/definitions/779cd/full"])
		...
	}

	_#defs: "/definitions/c49a5/full": int & >=-9223372036854775808 & <=9223372036854775807

	// CAN Replay Blocks
	//
	// List of CAN replay blocks. Entries can be deactivated with
	// when.
	_#defs: "/definitions/c969a/full": [..._#defs."/definitions/067be/full"]

	// Absolute or relative path to a SIL Kit config file (.yaml or
	// .json). Relative path specifications are resolved relative to
	// the configuration file.
	_#defs: "/definitions/c9f2a/full": matchN(>=1, [=~"^.*\\.[yY][aA][mM][lL]$", =~"^.*\\.[jJ][sS][oO][nN]$", =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// Version
	//
	// Json schema version for the vEnvironment configuration file.
	// Acceptance criteria: equal major version, less/equal minor and
	// patch version.
	_#defs: "/definitions/cb919/full": "2.0.0"

	// Global settings for Ethernet
	_#defs: "/definitions/cdf60/full": close({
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
		"tcp-ip-stack"?: _#defs."/definitions/56b2f/full"
	})

	// Variable
	//
	// This variable can be used in any other node and overwritten by
	// a scenario.
	_#defs: "/definitions/ce2b5/full": matchN(1, [close({
		name!:               _#defs."/definitions/ce2b5/local/name"
		"from-environment"?: _#defs."/definitions/ce2b5/local/from-environment"
		value!:              bool | number | string
	}), close({
		name!:               _#defs."/definitions/ce2b5/local/name"
		"from-environment"?: _#defs."/definitions/ce2b5/local/from-environment"
		value?:              _#defs."/definitions/c49a5/full"
		type!:               "int"
		options?: [..._#defs."/definitions/c49a5/full"]
	}), close({
		name!:               _#defs."/definitions/ce2b5/local/name"
		"from-environment"?: _#defs."/definitions/ce2b5/local/from-environment"
		value?:              _#defs."/definitions/39ed5/full"
		type!:               "uint"
		options?: [..._#defs."/definitions/39ed5/full"]
	}), close({
		name!:               _#defs."/definitions/ce2b5/local/name"
		"from-environment"?: _#defs."/definitions/ce2b5/local/from-environment"
		value?:              string
		type!:               "string" | "path"
		options?: [...string]
	}), close({
		name!:               _#defs."/definitions/ce2b5/local/name"
		"from-environment"?: _#defs."/definitions/ce2b5/local/from-environment"
		value?:              bool
		type!:               "bool"
		options?: [...bool]
	}), close({
		name!:               _#defs."/definitions/ce2b5/local/name"
		"from-environment"?: _#defs."/definitions/ce2b5/local/from-environment"
		value?:              _#defs."/definitions/f26f2/full"
		type!:               "float"
		options?: [..._#defs."/definitions/f26f2/full"]
	})])

	// Take the value from a system environment variable.
	_#defs: "/definitions/ce2b5/local/from-environment": bool

	// A C-identifier for this variable (case sensitive).
	_#defs: "/definitions/ce2b5/local/name": matchN(48, [matchN(0, [null | bool | number | =~"^[cC][aA][nN][oO][eE]_.*$" | [...] | {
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

	// LIN Networks
	//
	// List of LIN networks. Entries can be deactivated with when.
	_#defs: "/definitions/d240d/full": [..._#defs."/definitions/974c5/full"]

	// Define to be passed to capl / vcdl.
	_#defs: "/definitions/d6fe8/full": =~"^([a-zA-Z_]|([a-zA-Z_][a-zA-Z0-9_]*)?\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\})[a-zA-Z0-9_]*(=((0|[1-9][0-9]*)|(\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\})|[Tt]rue|[Ff]alse))?$"

	// Simulation Node
	//
	// Represents a simulation node used in a simulation
	_#defs: "/definitions/d8a64/full": close({
		name!:                  _#defs."/definitions/038dc/full"
		when?:                  _#defs."/definitions/09e40/full"
		"file-path"?:           _#defs."/definitions/a19ff/full"
		"network-assignments"!: _#defs."/definitions/862d0/full"
		defines?:               _#defs."/definitions/f52d1/full"

		// Use to assign explicitly a database node to a simulation node.
		// If not set, the simulation-node name will be used as
		// database-node. To deactivate automatic assignment, it should
		// be set to false.
		"database-node"?: matchN(>=1, [bool, string, _#defs."/definitions/779cd/full"])

		// For assignment of modeling libraries to this simulation node.
		"modeling-libraries"?: [..._#defs."/definitions/b1f6d/full"]
		"tcp-ip-stack"?: _#defs."/definitions/6a522/full"
	})

	// Channel mapping
	//
	// The channel mapping for a replay block.
	_#defs: "/definitions/d8afe/full": close({
		// The default mapping of a channel if it is not explicitly
		// mapped.
		"default-mapping"?: matchN(>=1, ["as-in-original", "ignore-all", _#defs."/definitions/779cd/full"])

		// Explicit mappings
		//
		// The explicitly mapped channels. Overwrites the default mapping
		// for the source.
		mappings?: [...matchN(>=1, [close({
			"source-channel"!: _#defs."/definitions/f06ea/full"

			// The target network name.
			"target-network"!: matchN(>=1, [_#defs."/definitions/038dc/full", _#defs."/definitions/779cd/full"])
		}), close({
			// The source network name. Only works if the replay file was
			// created by CANoe and contains the relevant metadata.
			"source-network"!: string

			// The target network name.
			"target-network"!: matchN(>=1, [_#defs."/definitions/038dc/full", _#defs."/definitions/779cd/full"])
		}), close({
			"ignore-source-channel"!: _#defs."/definitions/f06ea/full"
		}), close({
			// The ignored source network name. Only works if the replay file
			// was created by CANoe and contains the relevant metadata.
			"ignore-source-network"!: string
		})])]
	})

	// Absolute or relative path to a vsysvar file. Relative path
	// specifications are resolved relative to the configuration
	// file.
	_#defs: "/definitions/dc7e6/full": matchN(>=1, [=~"^.*\\.[vV][sS][yY][sS][vV][aA][rR]$", =~"^.*\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}$"])

	// Functional mockup unit
	//
	// Represents a functional mockup unit used in a scenario.
	_#defs: "/definitions/dfa5a/full": matchN(>=1, [close({
		when?:              _#defs."/definitions/09e40/full"
		"file-path"!:       _#defs."/definitions/8af01/full"
		"stepsize-in-sec"!: _#defs."/definitions/dfa5a/local/stepsize-in-sec"
		"debug-output"?:    _#defs."/definitions/dfa5a/local/debug-output"
	}), close({
		when?:                     _#defs."/definitions/09e40/full"
		"file-path"!:              _#defs."/definitions/8af01/full"
		"stepsize-in-sec"!:        _#defs."/definitions/dfa5a/local/stepsize-in-sec"
		"debug-output"?:           _#defs."/definitions/dfa5a/local/debug-output"
		"active-model-variables"!: _#defs."/definitions/dfa5a/local/active-model-variables"
	}), close({
		when?:                       _#defs."/definitions/09e40/full"
		"file-path"!:                _#defs."/definitions/8af01/full"
		"stepsize-in-sec"!:          _#defs."/definitions/dfa5a/local/stepsize-in-sec"
		"debug-output"?:             _#defs."/definitions/dfa5a/local/debug-output"
		"inactive-model-variables"!: _#defs."/definitions/dfa5a/local/inactive-model-variables"
	})])

	// List of the FMU variables which should be exported
	_#defs: "/definitions/dfa5a/local/active-model-variables": [...matchN(>=1, [string, _#defs."/definitions/779cd/full"])]

	// Is the debug output active.
	_#defs: "/definitions/dfa5a/local/debug-output": matchN(>=1, [bool, _#defs."/definitions/779cd/full"])

	// List of the FMU variables which should be excluded from the
	// export
	_#defs: "/definitions/dfa5a/local/inactive-model-variables": [...matchN(>=1, [string, _#defs."/definitions/779cd/full"])]

	// Step size in seconds.
	_#defs: "/definitions/dfa5a/local/stepsize-in-sec": matchN(>=1, [>=0 & <=10000, _#defs."/definitions/779cd/full"])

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

	// IPv4 address
	_#defs: "/definitions/ea732/full": matchN(>=1, [=~"((1?[0-9]?[0-9]|2[0-4][0-9]|25[0-5])\\.){3}(1?[0-9]?[0-9]|2[0-4][0-9]|25[0-5])", _#defs."/definitions/779cd/full" & string])

	_#defs: "/definitions/f06ea/full": _#defs."/definitions/81058/full"

	_#defs: "/definitions/f26f2/full": >=-1.79769e+308 & <=1.79769e+308

	// List of defines to be passed to capl / vcdl.
	_#defs: "/definitions/f52d1/full": [..._#defs."/definitions/d6fe8/full"]

	// CANFD Networks
	//
	// List of CANFD networks. Entries can be deactivated with when.
	_#defs: "/definitions/fe291/full": [..._#defs."/definitions/077d5/full"]

	// CAN network
	//
	// A Network using the CAN protocol taking part in a simulation.
	_#defs: "/definitions/fe737/full": close({
		name!:     _#defs."/definitions/038dc/full"
		when?:     _#defs."/definitions/09e40/full"
		database?: _#defs."/definitions/17e6a/full"

		// Baudrate of this CAN bus.
		baudrate?: matchN(>=1, [int & >=0 & <=2000000, _#defs."/definitions/779cd/full"])

		// Index of the Application Channel. Each busytype should provide
		// consecutive indices. Starts counting at 1. Value between 1 and
		// 255. Value '0' is not allowed. Caution: CAN and CANFD share
		// the Application Channels!
		"application-channel"?: matchN(>=1, [int & >=1 & <=255, _#defs."/definitions/779cd/full"])
		mapping?: _#defs."/definitions/ad271/full"
	})
}

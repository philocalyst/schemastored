package mypackage

import "list"

#Venvironment_schema_v2_2_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	_#defs."/definitions/7bd0e/full"

	// Configuration of a key slot node.
	_#defs: "/definitions/00b39/full": matchN(2, [matchIf({
		mode!: "manual"
		...
	}, {
		mask!:                 _
		usage!:                _
		slot!:                 _
		"leading-cold-start"!: _
		...
	}, _) & {
		...
	}, matchIf({
		mode!: matchN(>=1, ["off", "automatic"])
		...
	}, {
		usage?:                _|_
		slot?:                 _|_
		mask?:                 _|_
		"leading-cold-start"?: _|_
		...
	}, _) & {
		...
	}]) & close({
		// Key slot operating modes.
		// "automatic": The key slot is possibly active. Any active frame
		// in the Tx buffer will be selected for this key slot, if marked
		// as start-up and/or sync frame.
		// "off": The key slot is not used.
		// "manual":Explicit definition of the key slot properties. If set
		// to "manual" the properties "usage", "slot", "mask" and
		// "leading-cold-start" are mandatory.
		mode!: matchN(1, ["automatic", "off", "manual", _#defs."/definitions/779cd/full"])

		// The frame in this slot can be send as start-up or only as sync
		// frame. Only allowed if property "mode" is set to "manual".
		usage?: matchN(1, ["startup" | "sync", _#defs."/definitions/779cd/full"])

		// Explicit slot number of the static segment that will be used as
		// the key slot. Only allowed if property "mode" is set to
		// "manual".
		slot?: matchN(1, [int & >=1 & <=2047, _#defs."/definitions/779cd/full"])

		// Explicit channel mask used for the key slot. Only allowed if
		// property "mode" is set to "manual".
		mask?: matchN(1, ["A" | "B" | "AB", _#defs."/definitions/779cd/full"])

		// If deactivated the key slot can only act as a following
		// start-up or integrating sync frame. Only allowed if property
		// "mode" is set to "manual".
		"leading-cold-start"?: matchN(1, [bool, _#defs."/definitions/779cd/full"])
	})

	// A C-identifier for this element (case sensitive)
	_#defs: "/definitions/038dc/full": =~"^[a-zA-Z_][a-zA-Z0-9_]*$"

	// Functional mockup unit
	//
	// Represents a functional mockup unit used in a scenario.
	_#defs: "/definitions/048e3/full": matchN(1, [close({
		when?:              _#defs."/definitions/5e277/full"
		"file-path"!:       _#defs."/definitions/3ebec/full"
		"stepsize-in-sec"!: _#defs."/definitions/048e3/local/stepsize-in-sec"
		"debug-output"?:    _#defs."/definitions/048e3/local/debug-output"
	}), close({
		when?:                     _#defs."/definitions/5e277/full"
		"file-path"!:              _#defs."/definitions/3ebec/full"
		"stepsize-in-sec"!:        _#defs."/definitions/048e3/local/stepsize-in-sec"
		"debug-output"?:           _#defs."/definitions/048e3/local/debug-output"
		"active-model-variables"!: _#defs."/definitions/048e3/local/active-model-variables"
	}), close({
		when?:                       _#defs."/definitions/5e277/full"
		"file-path"!:                _#defs."/definitions/3ebec/full"
		"stepsize-in-sec"!:          _#defs."/definitions/048e3/local/stepsize-in-sec"
		"debug-output"?:             _#defs."/definitions/048e3/local/debug-output"
		"inactive-model-variables"!: _#defs."/definitions/048e3/local/inactive-model-variables"
	})])

	// List of the FMU variables which should be exported
	_#defs: "/definitions/048e3/local/active-model-variables": [...matchN(>=1, [string, _#defs."/definitions/779cd/full"])]

	// Is the debug output active.
	_#defs: "/definitions/048e3/local/debug-output": matchN(1, [bool, _#defs."/definitions/779cd/full"])

	// List of the FMU variables which should be excluded from the
	// export
	_#defs: "/definitions/048e3/local/inactive-model-variables": [...matchN(>=1, [string, _#defs."/definitions/779cd/full"])]

	// Step size in seconds.
	_#defs: "/definitions/048e3/local/stepsize-in-sec": matchN(1, [>=0 & <=10000, _#defs."/definitions/779cd/full"])

	_#defs: "/definitions/09338/full": int & >=0 & <=65535

	// Network Security Profile Assignments
	//
	// List with security profile to network assignments. The Security
	// profile is used for SecOC, Diagnostics and Backend Access.
	_#defs: "/definitions/0b81c/full": [...close({
		// The name of the network to which the security profile shall be
		// assigned.
		network!: matchN(1, [_#defs."/definitions/038dc/full", _#defs."/definitions/779cd/full"])
		"profile-id"!: _#defs."/definitions/adad4/full"
		when?:         _#defs."/definitions/5e277/full"
	})]

	// FDX
	//
	// FDX settings. Entry can be deactivated with when.
	_#defs: "/definitions/0d894/full": close({
		when?: _#defs."/definitions/5e277/full"

		// Protocol to be used as transport layer for the FDX protocol
		"transport-layer"!: matchN(1, ["udp/ipv4" | "udp/ipv6" | "tcp/ipv4" | "tcp/ipv6", _#defs."/definitions/779cd/full"])

		// UDP or TCP port to be used for the FDX protocol
		port!: matchN(1, [int & >=0 & <=65535, _#defs."/definitions/779cd/full"])

		// List of XML files that describe which signals or variables are
		// to be exchanged and the manner in which this is to occur
		// (e.g., with regard to grouping). Each entry can be deactivated
		// with when.
		"description-files"?: [...close({
			when?:        _#defs."/definitions/5e277/full"
			"file-path"!: _#defs."/definitions/a23f7/full"
		})]
	})

	// Functional mockup units
	//
	// List of functional mockup units. Entries can be deactivated
	// with when.
	_#defs: "/definitions/0edfe/full": [..._#defs."/definitions/048e3/full"]

	_#defs: "/definitions/1030e/full": int & >=0 & <=4294967295

	// Timing conditions
	//
	// Timing conditions for a replay block.
	_#defs: "/definitions/159aa/full": close({
		// The condition when the replay shall start.
		condition?: matchN(1, ["immediately", "first-event-time", "delayed", _#defs."/definitions/779cd/full"])
		"delay-ms"?: _#defs."/definitions/230ce/full"
	})

	// CAN Networks
	//
	// List of CAN networks. Entries can be deactivated with when.
	_#defs: "/definitions/17e74/full": [..._#defs."/definitions/84972/full"]

	_#defs: "/definitions/20152/full": _#defs."/definitions/37aed/full"

	// Scenarios
	//
	// List of scenarios with the option to define or override
	// variables and defines.
	_#defs: "/definitions/23009/full": [..._#defs."/definitions/316e0/full"]

	_#defs: "/definitions/230ce/full": _#defs."/definitions/4f5d5/full"

	// List of IPv6 addresses with their subnet definition
	_#defs: "/definitions/2d92f/full": [...close({
		address!: _#defs."/definitions/eaee8/full"

		// Subnetprefix of an IPv6 Address
		"subnet-prefix-length"!: matchN(1, [int & >=0 & <=128, _#defs."/definitions/779cd/full"])
	})]

	// Scenario
	//
	// A scenario with the option to define or override variables and
	// defines.
	_#defs: "/definitions/316e0/full": close({
		// Name of the scenario
		name!: matchN(0, ["Default"]) & =~"^[a-zA-Z_][a-zA-Z0-9_]*$"
		variables?: _#defs."/definitions/5d046/full"
		defines?:   _#defs."/definitions/dbb1c/full"
	})

	// Ethernet Stack Security Profile Assignments
	//
	// List with security profile to ethernet stack assignments. The
	// security profile is used for TLS and IPSec.
	_#defs: "/definitions/3200b/full": [...close({
		// The name of the simulation node. The security profile will be
		// assigned to the ethernet stack of the simulation node.
		"simulation-node"!: matchN(1, [_#defs."/definitions/038dc/full", _#defs."/definitions/779cd/full"])
		"profile-id"!: _#defs."/definitions/adad4/full"
		when?:         _#defs."/definitions/5e277/full"
	})]

	_#defs: "/definitions/37aed/full": matchN(1, [_#defs."/definitions/779cd/full", _#defs."/definitions/09338/full"])

	// User files
	//
	// Absolute or relative path to user files that can be
	// read/written by CAPL/.NET Scripts. Relative path
	// specifications are resolved relative to the defining
	// configuration file.
	_#defs: "/definitions/38e8e/full": close({
		when?: _#defs."/definitions/5e277/full"

		// Absolute or relative path to an user file. Relative path
		// specifications are resolved relative to the defining
		// configuration file.
		"file-path"!: matchN(1, [string, [...string]])
	})

	// Address configuration for an TCP/IP stack.
	_#defs: "/definitions/396b5/full": close({
		"mac-address"?:   _#defs."/definitions/6b85b/full"
		mtu?:             _#defs."/definitions/cb1c2/full"
		"ipv4-settings"?: _#defs."/definitions/4b907/full"
		"ipv6-settings"?: _#defs."/definitions/e391e/full"
		vlans?:           _#defs."/definitions/5261e/full"
	})

	_#defs: "/definitions/39ed5/full": int & >=0 & <=18446744073709551615

	// LIN replay block
	//
	// A replay block for the LIN protocol.
	_#defs: "/definitions/3d295/full": close({
		name!:        _#defs."/definitions/038dc/full"
		when?:        _#defs."/definitions/5e277/full"
		"file-path"!: _#defs."/definitions/a9048/full"

		// Replay starts with measurement start.
		"replay-on-measurement-start"?: matchN(1, [bool, _#defs."/definitions/779cd/full"])

		// Send system variable values.
		"send-system-variables"?: matchN(1, [bool, _#defs."/definitions/779cd/full"])
		"start-timing-condition"?: _#defs."/definitions/159aa/full"
		"channel-mapping"?:        _#defs."/definitions/8a040/full"

		// Select events to be replayed.
		// 'all-responses': replay all the responses.
		// 'master-responses-only': replay the responses only for frames
		// published by the Master node.
		// 'master-requests-only': replay only 0x3c responses.
		// 'no-headers': disable replay of the LIN frame headers.
		"replay-mode"?: matchN(1, ["all-responses" | "master-responses-only" | "master-requests-only" | "no-headers", _#defs."/definitions/779cd/full"])

		// Select which events from rx-responses, tx-responses and
		// wakeup-signals are replayed. If not set, the default value
		// depends on the value of replay-mode.
		// For 'all-responses' or 'master-responses-only': all events are
		// sent.
		// For 'master-requests-only': only wakeup-events are sent.
		// For 'no-headers': none of the events are sent.
		"send-events"?: [...matchN(>=1, ["tx-responses" | "rx-responses" | "wakeup-signals", _#defs."/definitions/779cd/full"])]
	})

	// Absolute or relative path to a source file of a functional
	// mockup unit (.fmu). Relative path specifications are resolved
	// relative to the defining configuration file.
	_#defs: "/definitions/3ebec/full": matchN(>=1, [=~"^.*\\.[Ff][Mm][Uu]$", _#defs."/definitions/779cd/full" & string])

	// FlexRay replay block
	//
	// A replay block for the FlexRay protocol.
	_#defs: "/definitions/40c51/full": close({
		name!:        _#defs."/definitions/038dc/full"
		when?:        _#defs."/definitions/5e277/full"
		"file-path"!: _#defs."/definitions/a9048/full"
		network!:     _#defs."/definitions/8ab6a/full"

		// Replay starts with measurement start.
		"replay-on-measurement-start"?: matchN(1, [bool, _#defs."/definitions/779cd/full"])
		"channel-mapping"?: _#defs."/definitions/769ae/full"

		// List of nodes, whose transmitted messages should be replayed
		// from the logging file. If not set, all are active by default.
		"replay-nodes"?: [..._#defs."/definitions/8ab6a/full"]
	})

	// Absolute or relative path to a SIL Kit config file (.yaml or
	// .json). Relative path specifications are resolved relative to
	// the configuration file.
	_#defs: "/definitions/45cf9/full": matchN(>=1, [=~"^.*\\.[yY][aA][mM][lL]$", =~"^.*\\.[jJ][sS][oO][nN]$", _#defs."/definitions/779cd/full" & string])

	// Absolute or relative path to a vmodule file. Relative path
	// specifications are resolved relative to the configuration
	// file.
	_#defs: "/definitions/47aa6/full": matchN(>=1, [=~"^.*\\.[vV][mM][oO][dD][uU][lL][eE]$", _#defs."/definitions/779cd/full" & string])

	// Security
	//
	// Security settings
	_#defs: "/definitions/49dc4/full": close({
		"network-profile-assignments"?:       _#defs."/definitions/0b81c/full"
		"stack-profile-assignments"?:         _#defs."/definitions/3200b/full"
		"operating-system-stack-profile-id"?: _#defs."/definitions/adad4/full"
		"shared-canoe-stack-profile-id"?:     _#defs."/definitions/adad4/full"
	})

	// Configurations for IPv4.
	_#defs: "/definitions/4b907/full": matchN(>=1, [close({
		// Defines how the addresses are configured. Use 'static' to
		// configure them manually with the 'addresses' property or use
		// 'dhcp' for automatic configuration.
		"address-configuration"!: matchN(1, ["dhcp" | "linked-local", _#defs."/definitions/779cd/full"])
	}), close({
		addresses!: _#defs."/definitions/87cf9/full"

		// Defines how the addresses are configured. Use 'static' to
		// configure them manually with the 'addresses' property or use
		// 'dhcp' for automatic configuration.
		"address-configuration"!: matchN(1, ["static", _#defs."/definitions/779cd/full"])
	})])

	_#defs: "/definitions/4f5d5/full": matchN(1, [_#defs."/definitions/779cd/full", _#defs."/definitions/815f9/full"])

	// A list of VLANs with their relevant settings.
	_#defs: "/definitions/5261e/full": list.MaxItems(4094) & [..._#defs."/definitions/5261e/local/vlan-settings"]

	// Defines a VLAN with its relevant settings.
	_#defs: "/definitions/5261e/local/vlan-settings": close({
		// Id of the current VLAN.
		id!: matchN(1, [int & >=1 & <=4094, _#defs."/definitions/779cd/full"])

		// Priority of the current VLAN.
		priority!: matchN(1, [int & >=0 & <=7, _#defs."/definitions/779cd/full"])
		"ipv4-settings"?: _#defs."/definitions/4b907/full"
		"ipv6-settings"?: _#defs."/definitions/e391e/full"
	})

	_#defs: "/definitions/535fe/full": matchN(1, [_#defs."/definitions/6c62c/full", [..._#defs."/definitions/6c62c/full"]])

	// Absolute or relative path to a vmodule modeling library.
	// Relative path specifications are resolved relative to the
	// configuration file.
	_#defs: "/definitions/58c94/full": matchN(>=1, [=~"^.*\\.[vV][mM][oO][dD][uU][lL][eE]$", _#defs."/definitions/779cd/full" & string])

	// XCP files
	//
	// Absolute or relative path to an external xcpcfg file. Relative
	// path specifications are resolved relative to the defining
	// configuration file.
	_#defs: "/definitions/5b3ba/full": close({
		when?: _#defs."/definitions/5e277/full"
		"file-path"!: matchN(1, [_#defs."/definitions/d5dc9/full", [..._#defs."/definitions/d5dc9/full"]])
	})

	// Variables
	//
	// List of variables to be used in this configuration file.
	_#defs: "/definitions/5d046/full": [..._#defs."/definitions/daa86/full"]

	// Database
	//
	// Absolute or relative path to an external database file (.dbc /
	// .ldf / ...). Relative path specifications are resolved
	// relative to the defining configuration file.
	_#defs: "/definitions/5d2a8/full": close({
		name!: _#defs."/definitions/038dc/full"
		when?: _#defs."/definitions/5e277/full"

		// Select a network from the database (cluster name if .arxml). If
		// selected, 'name' must match 'network-name'.
		"network-name"?: string
		"file-path"!:    _#defs."/definitions/c6ecb/full"
	})

	// Only add this node to the environment if the specified
	// condition is true.
	_#defs: "/definitions/5e277/full": matchN(1, [string, bool])

	// Define
	//
	// Defines to be passed to capl / vcdl.
	_#defs: "/definitions/60f6d/full": close({
		when?: _#defs."/definitions/5e277/full"
		define!: matchN(>=1, [_#defs."/definitions/d6fe8/full", _#defs."/definitions/dbb1c/full", _#defs."/definitions/779cd/full"])
	})

	// Databases
	//
	// List of databases. Entries can be deactivated with when.
	_#defs: "/definitions/62d94/full": [..._#defs."/definitions/5d2a8/full"]

	// IPv6-Address of the Gateway
	_#defs: "/definitions/64730/full": matchN(>=1, [_#defs."/definitions/779cd/full", _#defs."/definitions/eaee8/full"])

	// Activates the TCP Delayed Ack Option.
	_#defs: "/definitions/6665e/full": matchN(1, [_#defs."/definitions/779cd/full", bool])

	// Activates TCP Routing
	_#defs: "/definitions/698c3/full": matchN(1, [bool, _#defs."/definitions/779cd/full"])

	// MAC-Address of the current TcpIpStack (cannot be a multicast
	// address)
	_#defs: "/definitions/6b85b/full": matchN(1, [=~"[0-9a-fA-F][02468aceACE](:[0-9a-fA-F]{2}){5}", _#defs."/definitions/779cd/full" & string])

	// Reference to external datasource files (.vcdl/.vcodm). Absolute
	// or relative path. Relative path specifications are resolved
	// relative to the defining configuration file.
	_#defs: "/definitions/6c62c/full": matchN(>=1, [=~"^.*\\.[vV][cC][dD][lL]$", =~"^.*\\.[vV][cC][oO][dD][mM]$", _#defs."/definitions/779cd/full" & string])

	// Datasources
	//
	// The definition of datasources used by application models. Input
	// files can be deactivated with when.
	_#defs: "/definitions/6d767/full": close({
		"input-files"?: [...close({
			when?:        _#defs."/definitions/5e277/full"
			"file-path"!: _#defs."/definitions/535fe/full"
			defines?:     _#defs."/definitions/dbb1c/full"
		})]
	})

	// IPv4 address
	_#defs: "/definitions/6f0a1/full": matchN(1, [=~"((1?[0-9]?[0-9]|2[0-4][0-9]|25[0-5])\\.){3}(1?[0-9]?[0-9]|2[0-4][0-9]|25[0-5])", _#defs."/definitions/779cd/full" & string])

	// Simulation Node
	//
	// Represents a simulation node used in a simulation
	_#defs: "/definitions/70264/full": close({
		name!:                  _#defs."/definitions/038dc/full"
		when?:                  _#defs."/definitions/5e277/full"
		"file-path"?:           _#defs."/definitions/c4a92/full"
		"network-assignments"!: _#defs."/definitions/79845/full"
		defines?:               _#defs."/definitions/dbb1c/full"

		// Use to assign explicitly a database node to a simulation node.
		// If not set, the simulation-node name will be used as
		// database-node. To deactivate automatic assignment, it should
		// be set to false.
		"database-node"?: matchN(1, [bool, matchN(0, [_#defs."/definitions/779cd/full"]) & string, _#defs."/definitions/779cd/full"])

		// A list of vmodule modeling libraries to assign to the
		// simulation node.
		"modeling-libraries"?: [..._#defs."/definitions/58c94/full"]
		"tcp-ip-stack"?: _#defs."/definitions/dd53d/full"
	})

	// SIL Kit
	//
	// SIL Kit settings. Entry can be deactivated with when.
	_#defs: "/definitions/761e4/full": close({
		when?: _#defs."/definitions/5e277/full"

		// The URI of the registry.
		"registry-uri"?: matchN(>=1, [=~"^[^:]+://[^:/]+(:[0-9]+)?(/[^?#/]+)*(\\?([^=#&]+=[^=#&]+)(&([^=#&]+=[^=#&]+))*)?(#.+)?", _#defs."/definitions/779cd/full" & string])

		// Name used by the simulation tool to join a simulation as a
		// participant at the start of a measurement.
		"participant-name"!: matchN(>=1, [string, _#defs."/definitions/779cd/full"])
		"config-file-path"?: _#defs."/definitions/45cf9/full"

		// Time length of a single simulation step. Valid only for the
		// time-source "external-software".
		"simulation-step-in-micro-sec"?: matchN(1, [int & >=0 & <=9223372036854775, _#defs."/definitions/779cd/full"])

		// Maximum waiting time for the other simulation participants.
		// Valid only for the time-source "external-software".
		"life-cycle-event-timeout-in-sec"?: matchN(1, [int & >=0 & <=9223372036, _#defs."/definitions/779cd/full"])
	})

	// Channel mapping
	//
	// The channel mapping for a FlexRay replay block.
	_#defs: "/definitions/769ae/full": close({
		// The default mapping of a channel if it is not explicitly
		// mapped.
		"default-mapping"?: matchN(1, ["as-in-original", "ignore-all", _#defs."/definitions/779cd/full"])

		// Explicit mappings
		//
		// The explicitly mapped channels. Overwrites the default mapping
		// for the source.
		mappings?: [...matchN(>=1, [close({
			// The source network name. Only works if the replay file was
			// created by CANoe and contains the relevant metadata.
			"source-network"!: string
		}), close({
			"source-channel"!: _#defs."/definitions/20152/full"
		})])]
	})

	_#defs: "/definitions/779cd/full": =~"\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}"

	// List of networks represented by this application.
	_#defs: "/definitions/79845/full": [..._#defs."/definitions/85b66/full"]

	// venvironment schema
	_#defs: "/definitions/7bd0e/full": close({
		version!:                   _#defs."/definitions/a2b96/full"
		"application-models"?:      _#defs."/definitions/8bf53/full"
		"canfd-networks"?:          _#defs."/definitions/844f0/full"
		"can-networks"?:            _#defs."/definitions/17e74/full"
		"can-replay-blocks"?:       _#defs."/definitions/ec12f/full"
		databases?:                 _#defs."/definitions/62d94/full"
		datasources?:               _#defs."/definitions/6d767/full"
		defines?:                   _#defs."/definitions/e8c0c/full"
		"ethernet-networks"?:       _#defs."/definitions/f2116/full"
		"ethernet-replay-blocks"?:  _#defs."/definitions/a6645/full"
		fdx?:                       _#defs."/definitions/0d894/full"
		"flexray-clusters"?:        _#defs."/definitions/efabb/full"
		"flexray-replay-blocks"?:   _#defs."/definitions/b0d96/full"
		"functional-mockup-units"?: _#defs."/definitions/0edfe/full"
		"global-settings"?:         _#defs."/definitions/896d0/full"
		includes?:                  _#defs."/definitions/85495/full"
		"lin-networks"?:            _#defs."/definitions/b1caa/full"
		"lin-replay-blocks"?:       _#defs."/definitions/9be31/full"
		logging?:                   _#defs."/definitions/8ea45/full"
		"programming-modules"?:     _#defs."/definitions/aad77/full"
		scenarios?:                 _#defs."/definitions/23009/full"
		security?:                  _#defs."/definitions/49dc4/full"
		"sil-kit"?:                 _#defs."/definitions/761e4/full"
		"simulation-nodes"?:        _#defs."/definitions/ce4f6/full"
		"system-variables"?:        _#defs."/definitions/f2cb9/full"
		"user-files"?:              _#defs."/definitions/d60a5/full"
		variables?:                 _#defs."/definitions/5d046/full"
		"xcp-configuration-files"?: _#defs."/definitions/a665e/full"
	})

	// Global settings for Ethernet
	_#defs: "/definitions/7c80e/full": close({
		// Mode of the underlying Ethernet bus. Classic approach is the
		// 'Channel-based' setup. More recent and recommended mode is the
		// switched 'Network-based' mode (port based).
		"access-mode"?: matchN(1, ["network-based" | "channel-based", _#defs."/definitions/779cd/full"])

		// Specifies how signals are updated on Network-based access. Will
		// be ignored on Channel-based setups. Always: Events of all
		// ports are used to update a signal without qualified ethernet
		// port. rx-only: Only packets received by the interface are
		// used, which leads to less duplicated updates. never: Signals
		// without qualified ethernet ports are not updated.
		"signal-updates"?: matchN(1, [_#defs."/definitions/779cd/full", "always", "rx-only", "never"])
		"tcp-ip-stack"?: _#defs."/definitions/db0d5/full"
	})

	_#defs: "/definitions/815f9/full": int & >=0 & <=9223372036854775807

	// CANFD Networks
	//
	// List of CANFD networks. Entries can be deactivated with when.
	_#defs: "/definitions/844f0/full": [..._#defs."/definitions/ba2d9/full"]

	// CAN network
	//
	// A Network using the CAN protocol taking part in a simulation.
	_#defs: "/definitions/84972/full": close({
		name!:     _#defs."/definitions/038dc/full"
		when?:     _#defs."/definitions/5e277/full"
		database?: _#defs."/definitions/8ab6a/full"

		// Baudrate of this CAN bus.
		// If this value is set, it has priority.
		// If this value is not set, the baudrate is read from the
		// database. If the baudrate is missing from the database, the
		// default value is used.
		baudrate?: matchN(1, [int & >=0 & <=2000000, _#defs."/definitions/779cd/full"])

		// Index of the application channel. Each bus type should provide
		// consecutive indices. Starts counting at 1. Value between 1 and
		// 255. Value '0' is not allowed. Caution: CAN and CANFD share
		// the application channels!
		"application-channel"?: matchN(1, [int & >=1 & <=255, _#defs."/definitions/779cd/full"])
		mapping?: _#defs."/definitions/d63e6/full"
	})

	// Include files
	//
	// Include a different file (similar to #include of the c
	// preprocessor). The order of includes does not matter. Circular
	// / multiple includes are resolved correctly.
	_#defs: "/definitions/85495/full": matchN(1, [_#defs."/definitions/85495/local/one", [..._#defs."/definitions/85495/local/one"]])

	_#defs: "/definitions/85495/local/one": =~"\\.([Yy][Aa]?[Mm][Ll]|[Jj][Ss][Oo][Nn])$"

	// A network node represented by this application.
	_#defs: "/definitions/85b66/full": close({
		network!:                _#defs."/definitions/8ab6a/full"
		"tcp-ip-stack-adapter"?: _#defs."/definitions/396b5/full"
	})

	_#defs: "/definitions/85c8a/full": matchN(1, ["internal-simulator" | "external-sil-kit", _#defs."/definitions/779cd/full"])

	// Absolute or relative path to a vsysvar file. Relative path
	// specifications are resolved relative to the configuration
	// file.
	_#defs: "/definitions/863d7/full": matchN(>=1, [=~"^.*\\.[vV][sS][yY][sS][vV][aA][rR]$", _#defs."/definitions/779cd/full" & string])

	// List of IPv4 addresses with their subnet definition
	_#defs: "/definitions/87cf9/full": [..._#defs."/definitions/87cf9/local/ipv4-with-subnet"]

	// Subnet mask of an IPv4 Address
	_#defs: "/definitions/87cf9/local/ipv4-subnet-mask": _#defs."/definitions/6f0a1/full"

	// Subnet prefix of an IPv4 Address
	_#defs: "/definitions/87cf9/local/ipv4-subnet-prefix-length": matchN(1, [int & >=0 & <=32, _#defs."/definitions/779cd/full"])

	_#defs: "/definitions/87cf9/local/ipv4-with-subnet": matchN(1, [close({
		address!:       _#defs."/definitions/6f0a1/full"
		"subnet-mask"!: _#defs."/definitions/87cf9/local/ipv4-subnet-mask"
	}), close({
		address!:                _#defs."/definitions/6f0a1/full"
		"subnet-prefix-length"!: _#defs."/definitions/87cf9/local/ipv4-subnet-prefix-length"
	})])

	// Global Settings
	//
	// Global settings for all scenarios.
	_#defs: "/definitions/896d0/full": matchN(2, [matchIf({
		"time-source"!: "internal-scaled"
		...
	}, {
		"time-scaling-factor"?:     _
		"default-network-mapping"!: "internal-simulator"
		...
	}, _) & {
		...
	}, matchIf({
		"time-source"!: "internal-realtime" | "external-software"
		...
	}, {
		"time-scaling-factor"?: _|_
		"default-network-mapping"!: matchN(1, ["internal-simulator", "external-sil-kit"])
		...
	}, _) & {
		...
	}]) & close({
		ethernet?: _#defs."/definitions/7c80e/full"
		flexray?:  _#defs."/definitions/fa0cd/full"
		database?: _#defs."/definitions/fbf90/full"

		// User defined settings for namespace generation in the .Net
		// typelib. Default complies with the setting "Automatic
		// Qualification". With this setting the namespaces for signals
		// are automatically generated so that each class is unique. For
		// each frame a class is generated in the namespace
		// "NetworkDB.Frames".
		"database-dotnet-namespace-generation"?: [_, ...] & [...matchN(1, ["use-network" | "use-database" | "use-frame" | "use-node", _#defs."/definitions/779cd/full"])]

		// If a number is provided, the measurement is slowed-down by this
		// factor. For scaling factors between zero and one, the
		// simulation is accelerated accordingly. For example, if you
		// enter the value 0.1 the measurement is accelerated by a factor
		// of 10.
		// "as-fast-as-possible": Run the simulation as fast as possible.
		// The simulation speed is not constant and depends on the
		// performance of the computer and the load that is provoked by
		// the simulation. The property "time-scaling-factor" is
		// mandatory if "time-source" is set to "internal-scaled" and is
		// forbidden otherwise.
		"time-scaling-factor"?: matchN(1, [>0 & <=1e+37, "as-fast-as-possible", _#defs."/definitions/779cd/full"])

		// Time source for the simulation. Operate without hardware and
		// simulate all buses completely.
		// "internal-realtime": The time response of the measurement (time
		// basis) is controlled internally.
		// "internal-scaled": The simulation speed is provided through the
		// property "time-scaling-factor".
		// "external-software": The time response of the measurement (time
		// basis) is controlled by an external program. The property
		// "time-scaling-factor" is mandatory if "time-source" is set to
		// "internal-scaled" and is forbidden otherwise.
		"time-source"?: matchN(1, ["internal-realtime" | "internal-scaled" | "external-software", _#defs."/definitions/779cd/full"])
		"default-network-mapping"?: _#defs."/definitions/85c8a/full"
	})

	// Channel mapping
	//
	// The channel mapping for a replay block.
	_#defs: "/definitions/8a040/full": close({
		// The default mapping of a channel if it is not explicitly
		// mapped.
		"default-mapping"?: matchN(1, ["as-in-original", "ignore-all", _#defs."/definitions/779cd/full"])

		// Explicit mappings
		//
		// The explicitly mapped channels. Overwrites the default mapping
		// for the source.
		mappings?: [...matchN(>=1, [close({
			"source-channel"!: _#defs."/definitions/20152/full"

			// The target network name.
			"target-network"!: matchN(1, [_#defs."/definitions/038dc/full", _#defs."/definitions/779cd/full"])
		}), close({
			// The source network name. Only works if the replay file was
			// created by CANoe and contains the relevant metadata.
			"source-network"!: string

			// The target network name.
			"target-network"!: matchN(1, [_#defs."/definitions/038dc/full", _#defs."/definitions/779cd/full"])
		}), close({
			"ignore-source-channel"!: _#defs."/definitions/20152/full"
		}), close({
			// The ignored source network name. Only works if the replay file
			// was created by CANoe and contains the relevant metadata.
			"ignore-source-network"!: string
		})])]
	})

	_#defs: "/definitions/8ab6a/full": matchN(1, [=~"^[a-zA-Z_][a-zA-Z0-9_]*$", =~"^([a-zA-Z_][a-zA-Z0-9_]*)?\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}[a-zA-Z0-9_]*$"])

	// IPv4-Address of the Gateway
	_#defs: "/definitions/8b747/full": matchN(>=1, [_#defs."/definitions/779cd/full", _#defs."/definitions/6f0a1/full"])

	// Application Models
	//
	// List of application models representing some program. Entries
	// can be deactivated with when.
	_#defs: "/definitions/8bf53/full": [..._#defs."/definitions/faf17/full"]

	// Logging Block
	//
	// Configuration of the logging for the environment.
	_#defs: "/definitions/8ea45/full": close({
		"file-name"!: _#defs."/definitions/bcf87/full"

		// List of event types to be logged.
		"logging-events"?: [...matchN(>=1, ["application-layer" | "bus" | "diagnostic" | "internal" | "statistic" | "system-variable" | "test", _#defs."/definitions/779cd/full"])]
		advanced?: _#defs."/definitions/cba0d/full"
	})

	// LIN Replay Blocks
	//
	// List of LIN replay blocks. Entries can be deactivated with
	// when.
	_#defs: "/definitions/9be31/full": [..._#defs."/definitions/3d295/full"]

	// Absolute or relative path to a FDX description file. Relative
	// path specifications are resolved relative to the configuration
	// file.
	_#defs: "/definitions/a23f7/full": matchN(>=1, [=~"^.*\\.[xX][mM][lL]$", _#defs."/definitions/779cd/full" & string])

	// Version
	//
	// Json schema version for the vEnvironment configuration file.
	// Acceptance criteria: equal major version, less/equal minor and
	// patch version.
	_#defs: "/definitions/a2b96/full": "2.2.0"

	// Ethernet Replay Blocks
	//
	// List of ethernet replay blocks. Entries can be deactivated with
	// when.
	_#defs: "/definitions/a6645/full": [..._#defs."/definitions/b1d9c/full"]

	// XCP files
	//
	// List of XCP configuration files (entries can be deactivated
	// with when)
	_#defs: "/definitions/a665e/full": [..._#defs."/definitions/5b3ba/full"]

	// Absolute or relative path to a replay file. Relative path
	// specifications are resolved relative to the configuration
	// file.
	_#defs: "/definitions/a9048/full": matchN(>=1, [=~"^.*\\.[bB][lL][fF]$", _#defs."/definitions/779cd/full" & string])

	// Programming Modules
	//
	// Lists of programming modules to be used by the simulation.
	// Entries can be deactivated with when.
	_#defs: "/definitions/aad77/full": [..._#defs."/definitions/bd659/full"]

	_#defs: "/definitions/adad4/full": matchN(1, [_#defs."/definitions/779cd/full", _#defs."/definitions/1030e/full"])

	// FlexRay cluster
	//
	// A cluster using the FlexRay protocol taking part in a
	// simulation.
	_#defs: "/definitions/b0301/full": close({
		name!:     _#defs."/definitions/038dc/full"
		when?:     _#defs."/definitions/5e277/full"
		database!: _#defs."/definitions/8ab6a/full"

		// Index of the Application Channel. Each bus type should provide
		// consecutive indices. Starts counting at 1. Value between 1 and
		// 32. Value '0' is not allowed.
		"application-channel"?: matchN(1, [int & >=1 & <=32, _#defs."/definitions/779cd/full"])
		mapping?:                  _#defs."/definitions/d63e6/full"
		"key-slot-configuration"?: _#defs."/definitions/f11ad/full"
	})

	// FlexRay Replay Blocks
	//
	// List of FlexRay replay blocks. Entries can be deactivated with
	// when.
	_#defs: "/definitions/b0d96/full": [..._#defs."/definitions/40c51/full"]

	// LIN Networks
	//
	// List of LIN networks. Entries can be deactivated with when.
	_#defs: "/definitions/b1caa/full": [..._#defs."/definitions/b5d87/full"]

	// Ethernet replay block
	//
	// A replay block for the ethernet protocol.
	_#defs: "/definitions/b1d9c/full": close({
		name!:        _#defs."/definitions/038dc/full"
		when?:        _#defs."/definitions/5e277/full"
		"file-path"!: _#defs."/definitions/a9048/full"

		// Replay starts with measurement start.
		"replay-on-measurement-start"?: matchN(1, [bool, _#defs."/definitions/779cd/full"])

		// Send system variable values.
		"send-system-variables"?: matchN(1, [bool, _#defs."/definitions/779cd/full"])
		"start-timing-condition"?: _#defs."/definitions/159aa/full"
		"channel-mapping"?:        _#defs."/definitions/8a040/full"
	})

	// LIN network
	//
	// A network using the LIN protocol taking part in a simulation.
	_#defs: "/definitions/b5d87/full": close({
		name!:     _#defs."/definitions/038dc/full"
		when?:     _#defs."/definitions/5e277/full"
		database?: _#defs."/definitions/8ab6a/full"

		// Index of the application channel. Each bus type should provide
		// consecutive indices. Starts counting at 1. Value between 1 and
		// 64. Value '0' is not allowed.
		"application-channel"?: matchN(1, [int & >=1 & <=255, _#defs."/definitions/779cd/full"])
		mapping?: _#defs."/definitions/d63e6/full"

		// Working mode of the LIN interface.
		// "commander": the LIN network interface is able to output
		// message headers on the network.
		// "responder": the LIN network interface responds to received LIN
		// headers if a response to the LIN ID contained within the
		// header has been configured.
		mode?: matchN(1, ["commander" | "responder", _#defs."/definitions/779cd/full"])
	})

	// CANFD network
	//
	// A Network using the CANFD protocol taking part in a simulation.
	_#defs: "/definitions/ba2d9/full": matchN(1, [{
		"arbitration-baudrate"!: _
		"data-baudrate"!:        _
		...
	}, {
		"arbitration-baudrate"?: _|_
		"data-baudrate"?:        _|_
		...
	}]) & close({
		name!:     _#defs."/definitions/038dc/full"
		when?:     _#defs."/definitions/5e277/full"
		database?: _#defs."/definitions/8ab6a/full"

		// Operation Mode setting (iso or non-iso Mode).
		mode?: matchN(1, ["iso" | "non-iso", _#defs."/definitions/779cd/full"])

		// Baudrate for the arbitration phase of CAN FD in Baud.
		// If this value is set, it has priority.
		// If this value is not set, the baudrate is read from the
		// database. If the baudrate is missing from the database, the
		// default value is used.
		"arbitration-baudrate"?: matchN(1, [int & >=0 & <=2000000, _#defs."/definitions/779cd/full"])

		// Baudrate for the data phase of CAN FD.
		// If this value is set, it has priority.
		// If this value is not set, the baudrate is read from the
		// database. If the baudrate is missing from the database, the
		// default value is used.
		"data-baudrate"?: matchN(1, [int & >=0 & <=10000000, _#defs."/definitions/779cd/full"])

		// Index of the application channel. Each bus type should provide
		// consecutive indices. Starts counting at 1. Value between 1 and
		// 255. Value '0' is not allowed. Caution: CAN and CANFD share
		// the application channels!
		"application-channel"?: matchN(1, [int & >=1 & <=255, _#defs."/definitions/779cd/full"])
		mapping?: _#defs."/definitions/d63e6/full"
	})

	// Name of a blf file, supporting the field codes: {ComputerName},
	// {LocalTime}, {MeasurementIndex}, {MeasurementStart},
	// {IncSize|001|100MB} and {IncTime|001|01h00m}.
	_#defs: "/definitions/bcf87/full": matchN(>=1, [string, _#defs."/definitions/779cd/full" & string])

	// Programming modules
	//
	// Programming modules file paths (capl-library or c-library).
	// Entry can be deactivated with when.
	_#defs: "/definitions/bd659/full": close({
		when?: _#defs."/definitions/5e277/full"

		// Absolute or relative path to a CAPL library. Relative path
		// specifications are resolved relative to the configuration
		// file.
		"capl-library-path"?: matchN(1, [_#defs."/definitions/47aa6/full", [..._#defs."/definitions/47aa6/full"]])

		// Absolute or relative path to a C-library. Relative path
		// specifications are resolved relative to the configuration
		// file.
		"c-library-path"?: matchN(1, [_#defs."/definitions/47aa6/full", [..._#defs."/definitions/47aa6/full"]])
	})

	// CAN replay block
	//
	// A replay block for the CAN protocol.
	_#defs: "/definitions/be1e5/full": close({
		name!:        _#defs."/definitions/038dc/full"
		when?:        _#defs."/definitions/5e277/full"
		"file-path"!: _#defs."/definitions/a9048/full"

		// Replay starts with measurement start.
		"replay-on-measurement-start"?: matchN(1, [bool, _#defs."/definitions/779cd/full"])

		// Send system variable values.
		"send-system-variables"?: matchN(1, [bool, _#defs."/definitions/779cd/full"])
		"start-timing-condition"?: _#defs."/definitions/159aa/full"
		"channel-mapping"?:        _#defs."/definitions/8a040/full"

		// Replay the tx messages.
		"send-tx-messages"?: matchN(1, [bool, _#defs."/definitions/779cd/full"])

		// Replay the rx messages.
		"send-rx-messages"?: matchN(1, [bool, _#defs."/definitions/779cd/full"])
	})

	_#defs: "/definitions/c49a5/full": int & >=-9223372036854775808 & <=9223372036854775807

	// Absolute or relative path to a source file of a simulation
	// node. Relative path specifications are resolved relative to
	// the defining configuration file.
	_#defs: "/definitions/c4a92/full": matchN(>=1, [=~"^.*\\.[Cc][Aa][Nn]$", =~"^.*\\.[Cc][Aa][Nn][Ee][Nn][Cc][Rr]$", =~"^.*\\.[Cc][Ss]$", =~"^.*\\.[Ss][Ll][Nn]$", _#defs."/definitions/779cd/full" & string])

	// Absolute or relative path to an external database file
	// (.arxml/.dbc/.ldf). Relative path specifications are resolved
	// relative to the YAML configuration file.
	_#defs: "/definitions/c6ecb/full": matchN(>=1, [=~"^.*\\.[Aa][Rr][Xx][Mm][Ll]$", =~"^.*\\.[Dd][Bb][Cc]$", =~"^.*\\.[Ll][Dd][Ff]$", _#defs."/definitions/779cd/full" & string])

	// Maximum Transmission Unit.
	_#defs: "/definitions/cb1c2/full": matchN(1, [int & >=1 & <=1500, _#defs."/definitions/779cd/full"])

	// Advanced logging configurations.
	_#defs: "/definitions/cba0d/full": close({
		// Specify whether a warning is shown at the start of measurement
		// before overwriting an existing logging file.
		"warn-overwritten-log-file"?: matchN(1, [bool, _#defs."/definitions/779cd/full"])

		// Specify whether an error is shown after the measurement if data
		// loss occurred during the measurement. Lines in the logging
		// file marked with a * as a special symbol have corrupted lines
		// around them.
		"show-error-on-data-loss"?: matchN(1, [bool, _#defs."/definitions/779cd/full"])
	})

	// Ethernet network
	//
	// A Network using the Ethernet protocol taking part in a
	// simulation.
	_#defs: "/definitions/cd609/full": close({
		name!:                   _#defs."/definitions/038dc/full"
		when?:                   _#defs."/definitions/5e277/full"
		database?:               _#defs."/definitions/8ab6a/full"
		"tcp-ip-stack-adapter"?: _#defs."/definitions/396b5/full"
		mapping?:                _#defs."/definitions/d63e6/full"

		// Index of the application channel. Each bus type should provide
		// consecutive indices. Starts counting at 1. Value between 1 and
		// 32. Value '0' is not allowed.
		"application-channel"?: matchN(1, [_#defs."/definitions/779cd/full", int & >=1 & <=32])

		// A List if measurement ports whose data you want to measure
		// (e.g. for logging).
		"measurement-ports"?: [...matchN(1, [=~"^[a-zA-Z][a-zA-Z0-9_]*$", =~"^([a-zA-Z][a-zA-Z0-9_]*)?\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}[a-zA-Z0-9_]*$"])]
	})

	// Simulation Nodes
	//
	// A list of simulation nodes used in a simulation. Entries can be
	// deactivated with when.
	_#defs: "/definitions/ce4f6/full": [..._#defs."/definitions/70264/full"]

	// Absolute or relative path to a source file of an application
	// model (can/canencr/cs/sln/py/vmodule). Relative path
	// specifications are resolved relative to the defining
	// configuration file.
	_#defs: "/definitions/d1985/full": matchN(>=1, [=~"^.*\\.[Cc][Ss]$", =~"^.*\\.[Pp][Yy]$", =~"^.*\\.[Ss][Ll][Nn]$", =~"^.*\\.[Cc][Aa][Nn]$", =~"^.*\\.[Cc][Aa][Nn][Ee][Nn][Cc][Rr]$", =~"^.*\\.[vV][mM][oO][dD][uU][lL][eE]$", _#defs."/definitions/779cd/full" & string])

	// System variables
	//
	// Absolute or relative path to an external file containing system
	// variables. Relative path specifications are resolved relative
	// to the defining configuration file.
	_#defs: "/definitions/d5013/full": close({
		when?: _#defs."/definitions/5e277/full"

		// Absolute or relative path to an external file containing system
		// variables. Relative path specifications are resolved relative
		// to the defining configuration file.
		"file-path"!: matchN(1, [_#defs."/definitions/863d7/full", [..._#defs."/definitions/863d7/full"]])
	})

	// Absolute or relative path to a xcp.yaml / xcpcfg file. Relative
	// path specifications are resolved relative to the configuration
	// file.
	_#defs: "/definitions/d5dc9/full": matchN(>=1, [=~"^.*\\.[Yy][Aa]?[Mm][Ll]$", =~"^.*\\.[xX][cC][pP][cC][fF][gG]$", _#defs."/definitions/779cd/full" & string])

	// User Files
	//
	// List of user files. Entries can be deactivated with when.
	_#defs: "/definitions/d60a5/full": [..._#defs."/definitions/38e8e/full"]

	_#defs: "/definitions/d63e6/full": _#defs."/definitions/85c8a/full"

	// Define to be passed to capl / vcdl.
	_#defs: "/definitions/d6fe8/full": =~"^([a-zA-Z_]|([a-zA-Z_][a-zA-Z0-9_]*)?\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\})[a-zA-Z0-9_]*(=((0|[1-9][0-9]*)|(\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\})|[Tt]rue|[Ff]alse))?$"

	// Variable
	//
	// This variable can be used in any other node and overwritten by
	// a scenario.
	_#defs: "/definitions/daa86/full": matchN(1, [close({
		name!:               _#defs."/definitions/daa86/local/name"
		"from-environment"?: _#defs."/definitions/daa86/local/from-environment"

		// Variable of type implicit type (string, number or bool).
		value!: bool | number | string
	}), close({
		name!:               _#defs."/definitions/daa86/local/name"
		"from-environment"?: _#defs."/definitions/daa86/local/from-environment"
		value?:              _#defs."/definitions/c49a5/full"
		type!:               "int"
		options?: [..._#defs."/definitions/c49a5/full"]
	}), close({
		name!:               _#defs."/definitions/daa86/local/name"
		"from-environment"?: _#defs."/definitions/daa86/local/from-environment"
		value?:              _#defs."/definitions/39ed5/full"
		type!:               "uint"
		options?: [..._#defs."/definitions/39ed5/full"]
	}), close({
		name!:               _#defs."/definitions/daa86/local/name"
		"from-environment"?: _#defs."/definitions/daa86/local/from-environment"

		// Variable of type string or path.
		value?: string
		type!:  "string" | "path"
		options?: [...string]
	}), close({
		name!:               _#defs."/definitions/daa86/local/name"
		"from-environment"?: _#defs."/definitions/daa86/local/from-environment"

		// Variable of type bool.
		value?: bool
		type!:  "bool"
		options?: [...bool]
	}), close({
		name!:               _#defs."/definitions/daa86/local/name"
		"from-environment"?: _#defs."/definitions/daa86/local/from-environment"
		value?:              _#defs."/definitions/f26f2/full"
		type!:               "float"
		options?: [..._#defs."/definitions/f26f2/full"]
	})])

	// Take the value from a system environment variable.
	_#defs: "/definitions/daa86/local/from-environment": bool

	// A C-identifier for this variable (case sensitive).
	_#defs: "/definitions/daa86/local/name": matchN(48, [matchN(0, [null | bool | number | =~"^[cC][aA][nN][oO][eE]_.*$" | [...] | {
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

	// Global configuration for the TCP/IP stack.
	_#defs: "/definitions/db0d5/full": matchN(>=1, [close({
		// If set to "operating-system", the machines configuration is
		// used. If set to "canoe", a custom configuration can be
		// provided
		"selected-stack"!: "operating-system"
	}), close({
		// If set to "operating-system", the machines configuration is
		// used. If set to "canoe", a custom configuration can be
		// provided
		"selected-stack"!: matchN(1, ["canoe", _#defs."/definitions/779cd/full"])
		"activate-routing"?: _#defs."/definitions/698c3/full"
		"tcp-delayed-ack"?:  _#defs."/definitions/6665e/full"
		"ipv4-gateway"?:     _#defs."/definitions/8b747/full"
		"ipv6-gateway"?:     _#defs."/definitions/64730/full"
	})])

	// List of defines to be passed to capl / vcdl.
	_#defs: "/definitions/dbb1c/full": [...matchN(>=1, [_#defs."/definitions/d6fe8/full", _#defs."/definitions/779cd/full"])]

	// Simulation node configuration for the TCP/IP stack.
	_#defs: "/definitions/dd53d/full": matchN(>=1, [close({
		// If set to "operating-system", the machines configuration is
		// used.
		// If set to "canoe", the configuration on the global level is
		// used (this requires
		// globals-settings/ethernet/tcp-ip-stack/selected-stack to be
		// set to "canoe").
		// If set to "individual", a custom configuration can be provided.
		"selected-stack"!: "operating-system" | "canoe"
	}), close({
		// If set to "operating-system", the machines configuration is
		// used.
		// If set to "canoe", the configuration on the global level is
		// used (this requires
		// globals-settings/ethernet/tcp-ip-stack/selected-stack to be
		// set to "canoe").
		// If set to "individual", a custom configuration can be provided.
		"selected-stack"!: matchN(1, ["individual", _#defs."/definitions/779cd/full"])
		"activate-routing"?: _#defs."/definitions/698c3/full"
		"tcp-delayed-ack"?:  _#defs."/definitions/6665e/full"
		"ipv4-gateway"?:     _#defs."/definitions/8b747/full"
		"ipv6-gateway"?:     _#defs."/definitions/64730/full"
	})])

	// Configurations for IPv6.
	_#defs: "/definitions/e391e/full": matchN(>=1, [close({
		// Defines how the addresses are configured. Use 'static' to
		// configure them manually with the 'addresses' property or use
		// 'dhcp' for automatic configuration.
		"address-configuration"!: matchN(1, ["dhcp" | "linked-local", _#defs."/definitions/779cd/full"])
	}), close({
		addresses!: _#defs."/definitions/2d92f/full"

		// Defines how the addresses are configured. Use 'static' to
		// configure them manually with the 'addresses' property or use
		// 'dhcp' for automatic configuration.
		"address-configuration"!: matchN(1, ["static", _#defs."/definitions/779cd/full"])
	})])

	// Defines
	//
	// List of defines to be passed to capl / vcdl. Entries can be
	// deactivated with when.
	_#defs: "/definitions/e8c0c/full": [..._#defs."/definitions/60f6d/full"]

	// IPv6 address
	_#defs: "/definitions/eaee8/full": matchN(1, [=~"^([0-9A-Fa-f]{1,4}(:[0-9A-Fa-f]{1,4}){7}|:(:[0-9A-Fa-f]{1,4}){1,7}|([0-9A-Fa-f]{1,4}:){1,7}:|::|([0-9A-Fa-f]{1,4}:){1}(:[0-9A-Fa-f]{1,4}){1,6}|([0-9A-Fa-f]{1,4}:){2}(:[0-9A-Fa-f]{1,4}){1,5}|([0-9A-Fa-f]{1,4}:){3}(:[0-9A-Fa-f]{1,4}){1,4}|([0-9A-Fa-f]{1,4}:){4}(:[0-9A-Fa-f]{1,4}){1,3}|([0-9A-Fa-f]{1,4}:){5}(:[0-9A-Fa-f]{1,4}){1,2}|([0-9A-Fa-f]{1,4}:){6}(:[0-9A-Fa-f]{1,4}){1})$", _#defs."/definitions/779cd/full" & string])

	// CAN Replay Blocks
	//
	// List of CAN replay blocks. Entries can be deactivated with
	// when.
	_#defs: "/definitions/ec12f/full": [..._#defs."/definitions/be1e5/full"]

	// FlexRay Clusters
	//
	// List of FlexRay clusters. Entries can be deactivated with when.
	_#defs: "/definitions/efabb/full": [..._#defs."/definitions/b0301/full"]

	// Via the key slot configuration it is possible to transmit two
	// start-up/sync frames. Thus an external start-up node is not
	// required for the start-up of a flexray cluster.
	_#defs: "/definitions/f11ad/full": close({
		"slot-1"?: _#defs."/definitions/00b39/full"
		"slot-2"?: _#defs."/definitions/00b39/full"
	})

	// CAN Networks
	//
	// List of Ethernet networks. Entries can be deactivated with
	// when.
	_#defs: "/definitions/f2116/full": [..._#defs."/definitions/cd609/full"]

	_#defs: "/definitions/f26f2/full": >=-1.79769e+308 & <=1.79769e+308

	// System Variables
	//
	// A list of system variables to be used by the simulation.
	// Entries can be deactivated with when.
	_#defs: "/definitions/f2cb9/full": [..._#defs."/definitions/d5013/full"]

	// Global settings for FlexRay
	//
	// These settings control the interpretation of frames and PDUs of
	// FlexRay configurations with channels A and B.
	_#defs: "/definitions/fa0cd/full": matchN(2, [matchIf({
		"enable-dual-channel-support"!: true
		...
	}, {
		"postfixes-for-ambiguous-pdus-on-channel"?: _|_
		...
	}, _) & {
		...
	}, matchIf({
		"enable-dual-channel-support"!: false
		...
	}, {
		"postfixes-for-ambiguous-pdus-on-channel"!: _
		...
	}, _) & {
		...
	}]) & close({
		// If active, PDUs on both channels will be configured with
		// channel mask 'AB' and channel postfixes (e.g. xy_Ch_A,
		// xy_Ch_B) will be created for ambiguous objects. If this
		// property is provided "postfixes-for-ambiguous-pdus-on-channel"
		// is forbidden.
		"enable-dual-channel-support"?: matchN(1, [_#defs."/definitions/779cd/full", bool])

		// Definition of postfix settings if dual channel support is not
		// activated. If this property is provided
		// "enable-dual-channel-support" is forbidden.
		"postfixes-for-ambiguous-pdus-on-channel"?: matchN(1, ["A" | "B" | "A&B" | "no-postfixes", _#defs."/definitions/779cd/full"])
	})

	// Application Model
	//
	// Represents an application used in a scenario.
	_#defs: "/definitions/faf17/full": close({
		when?:        _#defs."/definitions/5e277/full"
		"file-path"!: _#defs."/definitions/d1985/full"
		defines?:     _#defs."/definitions/dbb1c/full"
	})

	// Global settings for database
	_#defs: "/definitions/fbf90/full": close({
		// Configure the PDU layer in relation to AUTOSAR databases.
		// 'no-pdus' : Creation of frames only
		// 'from-autosar-4.0' : Creation of AUTOSAR PDUs for AUTOSAR DBs
		// >= 4.0
		// 'from-autosar-4.2' : Creation of AUTOSAR PDUs for AUTOSAR DBs
		// >= 4.2
		"autosar-pdu-layer"?: matchN(1, ["no-pdus" | "from-autosar-4.0" | "from-autosar-4.2", _#defs."/definitions/779cd/full"])

		// Control naming of text table entries and influence signal
		// qualification. Use text from COMPU-CONST nodes or SHORT-LABEL
		// nodes.
		"autosar-text-table-entries"?: matchN(1, ["compu-const" | "short-label", _#defs."/definitions/779cd/full"])

		// Control the generation of services for SOME/IP PDUs without
		// service context.
		"some-ip-pdus-without-service-context"?: matchN(1, ["ignore" | "generate-service", _#defs."/definitions/779cd/full"])
	})
}

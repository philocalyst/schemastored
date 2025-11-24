package mypackage

import (
	"math"
	"list"
	"struct"
)

#Venvironment_schema_v3_2_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	_#defs."/definitions/652f5/full"

	// Global Settings
	//
	// Global settings for all scenarios.
	_#defs: "/definitions/00d1b/full": close({
		ethernet?:       _#defs."/definitions/09047/full"
		flexray?:        _#defs."/definitions/29784/full"
		database?:       _#defs."/definitions/9d0dc/full"
		dotnet?:         _#defs."/definitions/44923/full"
		"working-mode"?: _#defs."/definitions/20e03/full"
	})

	// Absolute or relative path to a XCP configuration file
	// (.xcp.yaml/.xcpcfg). Relative path specifications are resolved
	// relative to the configuration file.
	_#defs: "/definitions/011dc/full": matchN(>=1, [=~"^.*\\.[Yy][Aa]?[Mm][Ll]$", =~"^.*\\.[xX][cC][pP][cC][fF][gG]$", _#defs."/definitions/779cd/full" & string])

	// MAC-Address of the current TCP/IP stack (cannot be a multicast
	// address).
	_#defs: "/definitions/07d01/full": matchN(1, [=~"[0-9a-fA-F][02468aceACE](:[0-9a-fA-F]{2}){5}", _#defs."/definitions/779cd/full" & string])

	// Ethernet network
	//
	// A network using the Ethernet protocol.
	_#defs: "/definitions/085e7/full": close({
		name!:                   _#defs."/definitions/d8b1e/full"
		when?:                   _#defs."/definitions/24f1f/full"
		database?:               _#defs."/definitions/8ab6a/full"
		"tcp-ip-stack-adapter"?: _#defs."/definitions/c32d7/full"
		mapping?:                _#defs."/definitions/b7485/full"

		// Index of the application channel. Each bus type should provide
		// consecutive indices. Starts counting at 1. Value between 1 and
		// 32. Value "0" is not allowed.
		"application-channel"?: matchN(1, [_#defs."/definitions/779cd/full", int & >=1 & <=32])

		// A List of measurement ports whose data you want to measure
		// (e.g. for logging).
		"measurement-ports"?: [...matchN(1, [=~"^[a-zA-Z][a-zA-Z0-9_]*$", =~"^([a-zA-Z][a-zA-Z0-9_]*)?\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}[a-zA-Z0-9_]*$"])]
	})

	// Global settings for Ethernet
	//
	// Global settings for Ethernet.
	_#defs: "/definitions/09047/full": close({
		// Mode of the underlying Ethernet bus. Classic approach is the
		// "channel-based" setup. More recent and recommended mode is the
		// switched "network-based" mode (port based).
		"access-mode"?: matchN(1, ["network-based" | "channel-based", _#defs."/definitions/779cd/full"])

		// Specifies how signals are updated on Network-based access. Will
		// be ignored on channel-based setups. "always": events of all
		// ports are used to update a signal without qualified Ethernet
		// port. "rx-only": only packets received by the interface are
		// used, which leads to less duplicated updates. "never": signals
		// without qualified Ethernet ports are not updated.
		"signal-updates"?: matchN(1, [_#defs."/definitions/779cd/full", "always", "rx-only", "never"])
		"tcp-ip-stack"?: _#defs."/definitions/62eee/full"
	})

	_#defs: "/definitions/09338/full": int & >=0 & <=65535

	// Test trigger settings. The execution period of test elements
	// controls the start and stop of logging.
	_#defs: "/definitions/0a579/full": close({
		// Scope of the test trigger, for each a logging file is created.
		scope!: matchN(1, ["test-unit" | "test-implementation-entity" | "test-case", _#defs."/definitions/779cd/full"])

		// List of test verdicts for which logging files will remain
		// stored.
		verdict?: [...matchN(>=1, ["none" | "pass" | "inconclusive" | "fail" | "error-in-test-system", _#defs."/definitions/779cd/full"])]

		// Time before triggering that should also be logged.
		"pre-trigger-time-ms"?: matchN(1, [int & >=0 & <=21000000, _#defs."/definitions/779cd/full"])

		// Time after the triggered stopped that should also be logged.
		"post-trigger-time-ms"?: matchN(1, [int & >=0 & <=21000000, _#defs."/definitions/779cd/full"])

		// Event buffer size for events pre-trigger-time-ms
		"buffer-size"?: matchN(1, [int & >=1 & <=2097152, _#defs."/definitions/779cd/full"])
	})

	// LIN Settings
	//
	// Settings related to diagnostics of LIN buses.
	_#defs: "/definitions/0addd/full": close({
		"database-node"!: _#defs."/definitions/8ab6a/full"

		// Scheduling of master request and slave response frames.
		// "selected-scheduling": The currently running schedule table is
		// used.
		// "diagnostics-only": Switching between master request and slave
		// response tables found in ldf file.
		// "interleaved": Between every segment of a request or response
		// the table, which was running before, is run once.
		// "direct-sending": The master request header is generated
		// automatically, independent of the scheduling.
		"scheduling-mode"?: matchN(1, ["selected-scheduling", "diagnostics-only", "interleaved", "direct-sending", _#defs."/definitions/779cd/full"])
	})

	// Absolute or relative path to a VIO System configuration file
	// (.viocfg). Relative path specifications are resolved relative
	// to the configuration file.
	_#defs: "/definitions/0d74c/full": matchN(>=1, [=~"^.*\\.[vV][iI][oO][cC][fF][gG]$", _#defs."/definitions/779cd/full" & string])

	// Symbol mappings
	//
	// List of symbol mapping files. Please ensure that the mappings
	// are valid for the environment. No symbol validation will be
	// performed. Entries can be deactivated with when.
	_#defs: "/definitions/0fe8c/full": [..._#defs."/definitions/72fc8/full"]

	_#defs: "/definitions/1030e/full": int & >=0 & <=4294967295

	// Channel mapping
	//
	// The channel mapping for a replay block.
	_#defs: "/definitions/1150a/full": close({
		// The default mapping of a channel if not explicitly mapped.
		"default-mapping"?: matchN(1, ["as-in-original", "ignore-all", _#defs."/definitions/779cd/full"])

		// Explicit mappings
		//
		// The explicitly mapped channels. Overwrites the default mapping
		// for the source.
		mappings?: [...matchN(>=1, [close({
			"source-channel"!: _#defs."/definitions/20152/full"

			// The target network name.
			"target-network"!: matchN(1, [_#defs."/definitions/9a523/full", _#defs."/definitions/779cd/full"])
		}), close({
			// The source network name. Only works if the replay file was
			// created by CANoe and contains the relevant metadata.
			"source-network"!: string

			// The target network name.
			"target-network"!: matchN(1, [_#defs."/definitions/9a523/full", _#defs."/definitions/779cd/full"])
		}), close({
			"ignore-source-channel"!: _#defs."/definitions/20152/full"
		}), close({
			// The ignored source network name. Only works if the replay file
			// was created by CANoe and contains the relevant metadata.
			"ignore-source-network"!: string
		})])]
	})

	// Database
	//
	// Describes a .arxml/.dbc/.ldf. A network from the database can
	// be selected implicitly via "name" or explicitly via
	// "network-name".
	_#defs: "/definitions/12225/full": close({
		name!: _#defs."/definitions/e1d8f/full"
		when?: _#defs."/definitions/24f1f/full"

		// Selects a network from the database (cluster if .arxml).
		// Overrides the selection of the name property.
		"network-name"?: string
		"file-path"!:    _#defs."/definitions/b29db/full"
	})

	// List of networks this node is assigned to.
	_#defs: "/definitions/13731/full": [..._#defs."/definitions/c6bb4/full"]

	// Absolute or relative path to a system variable file
	// (.vsysvar/.xml). Relative path specifications are resolved
	// relative to the configuration file.
	_#defs: "/definitions/16f8a/full": matchN(>=1, [=~"^.*\\.[vV][sS][yY][sS][vV][aA][rR]$", =~"^.*\\.[xX][mM][lL]$", _#defs."/definitions/779cd/full" & string])

	// IPv6-Address of the Gateway
	_#defs: "/definitions/1710c/full": matchN(>=1, [_#defs."/definitions/779cd/full", _#defs."/definitions/3666e/full"])

	// Programming modules
	//
	// Describes a CAPL or C library (.vmodule).
	_#defs: "/definitions/17563/full": close({
		when?: _#defs."/definitions/24f1f/full"

		// Absolute or relative path to a CAPL library (.vmodule).
		// Relative path specifications are resolved relative to the
		// configuration file.
		"capl-library-path"?: matchN(1, [_#defs."/definitions/de949/full", [..._#defs."/definitions/de949/full"]])

		// Absolute or relative path to a C-library (.vmodule). Relative
		// path specifications are resolved relative to the configuration
		// file.
		"c-library-path"?: matchN(1, [_#defs."/definitions/de949/full", [..._#defs."/definitions/de949/full"]])
	})

	// Configurations for IPv4.
	_#defs: "/definitions/182ef/full": matchN(>=1, [close({
		name?: _#defs."/definitions/8ab6a/full"

		// Defines how the addresses are configured. Use "static" to
		// configure them manually with the "addresses" property or use
		// "dhcp" for automatic configuration.
		"address-configuration"!: matchN(1, ["dhcp" | "linked-local", _#defs."/definitions/779cd/full"])
	}), close({
		addresses!: _#defs."/definitions/b2008/full"
		name?:      _#defs."/definitions/8ab6a/full"

		// Defines how the addresses are configured. Use "static" to
		// configure them manually with the "addresses" property or use
		// "dhcp" for automatic configuration.
		"address-configuration"!: matchN(1, ["static", _#defs."/definitions/779cd/full"])
	})])

	// Databases
	//
	// List of databases. Entries can be deactivated with when.
	_#defs: "/definitions/1b9ac/full": [..._#defs."/definitions/12225/full"]

	_#defs: "/definitions/20152/full": _#defs."/definitions/37aed/full"

	// Global settings for the simulation working mode.
	//
	// Global settings for the simulation working mode.
	_#defs: "/definitions/20e03/full": matchN(2, [matchIf({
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
		// If a number is provided, the measurement is slowed-down by this
		// factor. For scaling factors between zero and one, the
		// simulation is accelerated accordingly. For example, if you
		// enter the value 0.1 the measurement is accelerated by a factor
		// of 10.
		// "as-fast-as-possible": Run the simulation as fast as possible.
		// The simulation speed is not constant and depends on the
		// performance of the computer and the load that is provoked by
		// the simulation.
		"time-scaling-factor"?: matchN(1, [>0 & math.MultipleOf(0.000001) & <=1e+37, "as-fast-as-possible", _#defs."/definitions/779cd/full"])

		// Time source for the simulation.
		// If this property is set, "default-network-mapping" is also
		// required.
		// "internal-realtime": The time response of the measurement (time
		// basis) is controlled internally.
		// "internal-scaled": The simulation speed is provided through the
		// property "time-scaling-factor".
		// "external-software": The time response of the measurement (time
		// basis) is controlled by an external program.
		// "external-hardware": The time response of the measurement (time
		// basis) is controlled by external hardware.
		"time-source"?: matchN(1, ["internal-realtime" | "internal-scaled" | "external-software" | "external-hardware", _#defs."/definitions/779cd/full"])
		"default-network-mapping"?: _#defs."/definitions/83eeb/full"
	})

	_#defs: "/definitions/230ce/full": _#defs."/definitions/4f5d5/full"

	// Node is added to the environment only if the specified
	// condition is true.
	_#defs: "/definitions/24f1f/full": matchN(1, [string, bool])

	// CAN and CAN FD Networks
	//
	// List of CAN and CAN FD networks. Entries can be deactivated
	// with when.
	_#defs: "/definitions/26039/full": [..._#defs."/definitions/4dc28/full"]

	// FlexRay Replay Blocks
	//
	// List of FlexRay replay blocks. Entries can be deactivated with
	// when.
	_#defs: "/definitions/29354/full": [..._#defs."/definitions/d522d/full"]

	// Global settings for FlexRay
	//
	// Global settings for FlexRay controlling the interpretation of
	// frames and PDUs of FlexRay configurations with channels A and
	// B.
	_#defs: "/definitions/29784/full": matchN(2, [matchIf({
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
		// channel mask "AB" and channel postfixes (e.g. xy_Ch_A,
		// xy_Ch_B) will be created for ambiguous objects. If this
		// property is provided "postfixes-for-ambiguous-pdus-on-channel"
		// is forbidden.
		"enable-dual-channel-support"?: matchN(1, [_#defs."/definitions/779cd/full", bool])

		// Definition of postfix settings if dual channel support is not
		// activated. If this property is provided
		// "enable-dual-channel-support" is forbidden.
		"postfixes-for-ambiguous-pdus-on-channel"?: matchN(1, ["A" | "B" | "A&B" | "no-postfixes", _#defs."/definitions/779cd/full"])
	})

	// XCP files
	//
	// Describes a XCP configuration file (.xcp.yaml/.xcpcfg).
	_#defs: "/definitions/2b57a/full": close({
		when?: _#defs."/definitions/24f1f/full"
		"file-path"!: matchN(1, [_#defs."/definitions/011dc/full", [..._#defs."/definitions/011dc/full"]])
	})

	// Functional mockup unit
	//
	// Defines a functional mockup unit (.fmu). By default, all the
	// fmu variables are activated.
	_#defs: "/definitions/2c08a/full": matchN(1, [close({
		when?:              _#defs."/definitions/24f1f/full"
		"file-path"!:       _#defs."/definitions/325f7/full"
		"stepsize-in-sec"!: _#defs."/definitions/2c08a/local/stepsize-in-sec"
		"debug-output"?:    _#defs."/definitions/2c08a/local/debug-output"
	}), close({
		when?:                     _#defs."/definitions/24f1f/full"
		"file-path"!:              _#defs."/definitions/325f7/full"
		"stepsize-in-sec"!:        _#defs."/definitions/2c08a/local/stepsize-in-sec"
		"debug-output"?:           _#defs."/definitions/2c08a/local/debug-output"
		"active-model-variables"!: _#defs."/definitions/2c08a/local/active-model-variables"
	}), close({
		when?:                       _#defs."/definitions/24f1f/full"
		"file-path"!:                _#defs."/definitions/325f7/full"
		"stepsize-in-sec"!:          _#defs."/definitions/2c08a/local/stepsize-in-sec"
		"debug-output"?:             _#defs."/definitions/2c08a/local/debug-output"
		"inactive-model-variables"!: _#defs."/definitions/2c08a/local/inactive-model-variables"
	})])

	// List of the FMU variables which should be exported
	_#defs: "/definitions/2c08a/local/active-model-variables": [...matchN(>=1, [string, _#defs."/definitions/779cd/full"])]

	// Is the debug output active.
	_#defs: "/definitions/2c08a/local/debug-output": matchN(1, [bool, _#defs."/definitions/779cd/full"])

	// List of the FMU variables which should be excluded from the
	// export
	_#defs: "/definitions/2c08a/local/inactive-model-variables": [...matchN(>=1, [string, _#defs."/definitions/779cd/full"])]

	// Step size in seconds.
	_#defs: "/definitions/2c08a/local/stepsize-in-sec": matchN(1, [>0 & math.MultipleOf(0.00001) & <=10000, _#defs."/definitions/779cd/full"])

	_#defs: "/definitions/2de46/full": _#defs."/definitions/3666e/full"

	// Absolute or relative path to a functional mockup unit file
	// (.fmu). Relative path specifications are resolved relative to
	// the configuration file.
	_#defs: "/definitions/325f7/full": matchN(>=1, [=~"^.*\\.[Ff][Mm][Uu]$", _#defs."/definitions/779cd/full" & string])

	// Version
	//
	// Schema version for the venvironment.yaml configuration file.
	// Acceptance criteria: equal major version, less/equal minor and
	// patch version.
	_#defs: "/definitions/3316c/full": "3.2.0"

	// Advanced logging configurations.
	_#defs: "/definitions/34a76/full": close({
		// Specifies whether a warning is shown at the start of
		// measurement before overwriting an existing logging file.
		"warn-overwritten-log-file"?: matchN(1, [bool, _#defs."/definitions/779cd/full"])

		// Specifies whether an error is shown after the measurement if
		// data loss occurred during the measurement. Lines in the
		// logging file marked with a * as a special symbol have
		// corrupted lines around them.
		"show-error-on-data-loss"?: matchN(1, [bool, _#defs."/definitions/779cd/full"])
	})

	_#defs: "/definitions/3666e/full": matchN(1, [=~"^([0-9A-Fa-f]{1,4}(:[0-9A-Fa-f]{1,4}){7}|:(:[0-9A-Fa-f]{1,4}){1,7}|([0-9A-Fa-f]{1,4}:){1,7}:|::|([0-9A-Fa-f]{1,4}:){1}(:[0-9A-Fa-f]{1,4}){1,6}|([0-9A-Fa-f]{1,4}:){2}(:[0-9A-Fa-f]{1,4}){1,5}|([0-9A-Fa-f]{1,4}:){3}(:[0-9A-Fa-f]{1,4}){1,4}|([0-9A-Fa-f]{1,4}:){4}(:[0-9A-Fa-f]{1,4}){1,3}|([0-9A-Fa-f]{1,4}:){5}(:[0-9A-Fa-f]{1,4}){1,2}|([0-9A-Fa-f]{1,4}:){6}(:[0-9A-Fa-f]{1,4}){1})$", _#defs."/definitions/779cd/full" & string])

	_#defs: "/definitions/37aed/full": matchN(1, [_#defs."/definitions/779cd/full", _#defs."/definitions/09338/full"])

	// LIN Networks
	//
	// List of LIN networks. Entries can be deactivated with when.
	_#defs: "/definitions/39f07/full": [..._#defs."/definitions/5f799/full"]

	// Simulation node configuration for the TCP/IP stack.
	_#defs: "/definitions/3d350/full": matchN(>=1, [close({
		// If set to "operating-system", the machine configuration is
		// used.
		// If set to "canoe", the configuration on the global level is
		// used (this requires
		// global-settings/ethernet/tcp-ip-stack/selected-stack to be set
		// to "canoe").
		// If set to "individual", a custom configuration can be provided.
		"selected-stack"!: "operating-system" | "canoe"
	}), close({
		// If set to "operating-system", the machine configuration is
		// used.
		// If set to "canoe", the configuration on the global level is
		// used (this requires
		// global-settings/ethernet/tcp-ip-stack/selected-stack to be set
		// to "canoe").
		// If set to "individual", a custom configuration can be provided.
		"selected-stack"!: matchN(1, ["individual", _#defs."/definitions/779cd/full"])
		"activate-routing"?: _#defs."/definitions/698c3/full"
		"tcp-delayed-ack"?:  _#defs."/definitions/6665e/full"
		"ipv4-gateway"?:     _#defs."/definitions/d420a/full"
		"ipv6-gateway"?:     _#defs."/definitions/1710c/full"
	})])

	// Define to be passed to the VCDL importer.
	_#defs: "/definitions/3e203/full": =~"^([a-zA-Z_]|([a-zA-Z_][a-zA-Z0-9_]*)?\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\})[a-zA-Z0-9_]*(=((0|[1-9][0-9]*)|(\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\})|[Tt]rue|[Ff]alse))?$"

	// Global settings for .NET
	//
	// Global settings for .NET
	_#defs: "/definitions/44923/full": close({
		// This setting can be used to specify that certain namespaces
		// should be generated for all .NET symbols (regardless of their
		// uniqueness). The options "use-node" and "use-frame" are only
		// relevant for signals. If no value is given, the namespaces for
		// signals are automatically generated so that each class is
		// unique. For each frame, a class is generated in the namespace
		// "NetworkDB.Frames".
		"database-namespace-generation"?: [_, ...] & [...matchN(1, ["use-network" | "use-database" | "use-frame" | "use-node", _#defs."/definitions/779cd/full"])]
	})

	// Simulation Node
	//
	// Represents a simulation node.
	_#defs: "/definitions/46f81/full": close({
		name!:                  _#defs."/definitions/d8b1e/full"
		when?:                  _#defs."/definitions/24f1f/full"
		"file-path"?:           _#defs."/definitions/8722b/full"
		"network-assignments"!: _#defs."/definitions/13731/full"
		defines?:               _#defs."/definitions/4a339/full"

		// Assigns explicitly a database node to a simulation node. If not
		// set, the simulation-node name will be used as database-node.
		// To deactivate automatic assignment, it should be set to false.
		"database-node"?: matchN(1, [bool, matchN(0, [_#defs."/definitions/779cd/full"]) & string, _#defs."/definitions/779cd/full"])

		// A list of .vmodule modeling libraries to assign to the
		// simulation node.
		"modeling-libraries"?: [..._#defs."/definitions/d2ba8/full"]
		"tcp-ip-stack"?: _#defs."/definitions/3d350/full"
	})

	// FlexRay Clusters
	//
	// List of FlexRay clusters. Entries can be deactivated with when.
	_#defs: "/definitions/47730/full": [..._#defs."/definitions/efd47/full"]

	// List of defines to be passed to CAPL, .NET, Python and VCDL.
	_#defs: "/definitions/4a339/full": [...matchN(>=1, [_#defs."/definitions/e173a/full", _#defs."/definitions/779cd/full"])]

	// CAN Replay Blocks
	//
	// List of CAN replay blocks. Entries can be deactivated with
	// when.
	_#defs: "/definitions/4c359/full": [..._#defs."/definitions/cf728/full"]

	// Absolute or relative path to a FDX description file (.xml).
	// Relative path specifications are resolved relative to the
	// configuration file.
	_#defs: "/definitions/4c810/full": matchN(>=1, [=~"^.*\\.[xX][mM][lL]$", _#defs."/definitions/779cd/full" & string])

	// CAN or CAN FD network
	//
	// A network using the CAN or CAN FD protocol.
	_#defs: "/definitions/4dc28/full": matchN(1, [close({
		name!:     _#defs."/definitions/d8b1e/full"
		when?:     _#defs."/definitions/24f1f/full"
		database!: _#defs."/definitions/8ab6a/full"
		mapping?:  _#defs."/definitions/b7485/full"

		// Index of the application channel. Each bus type should provide
		// consecutive indices. Starts counting at 1. Value between 1 and
		// 255. Value "0" is not allowed.
		"application-channel"?: matchN(1, [int & >=1 & <=255, _#defs."/definitions/779cd/full"])
	}), close({
		name!:     _#defs."/definitions/d8b1e/full"
		when?:     _#defs."/definitions/24f1f/full"
		database!: _#defs."/definitions/8ab6a/full"
		mapping?:  _#defs."/definitions/b7485/full"

		// Index of the application channel. Each bus type should provide
		// consecutive indices. Starts counting at 1. Value between 1 and
		// 255. Value "0" is not allowed.
		"application-channel"?: matchN(1, [int & >=1 & <=255, _#defs."/definitions/779cd/full"])
		"can-settings"!: _#defs."/definitions/efe85/full"
	}), close({
		name!:     _#defs."/definitions/d8b1e/full"
		when?:     _#defs."/definitions/24f1f/full"
		database!: _#defs."/definitions/8ab6a/full"
		mapping?:  _#defs."/definitions/b7485/full"

		// Index of the application channel. Each bus type should provide
		// consecutive indices. Starts counting at 1. Value between 1 and
		// 255. Value "0" is not allowed.
		"application-channel"?: matchN(1, [int & >=1 & <=255, _#defs."/definitions/779cd/full"])
		"can-fd-settings"!: _#defs."/definitions/7c619/full"
	})])

	// A list of VLANs with their relevant settings.
	_#defs: "/definitions/4e9a3/full": list.MaxItems(4094) & [..._#defs."/definitions/4e9a3/local/vlan-settings"]

	// Defines a VLAN with its relevant settings.
	_#defs: "/definitions/4e9a3/local/vlan-settings": close({
		// Id of the current VLAN.
		id!: matchN(1, [int & >=1 & <=4094, _#defs."/definitions/779cd/full"])

		// Priority of the current VLAN.
		priority!: matchN(1, [int & >=0 & <=7, _#defs."/definitions/779cd/full"])
		"ipv4-settings"?: _#defs."/definitions/182ef/full"
		"ipv6-settings"?: _#defs."/definitions/8b7a8/full"
	})

	_#defs: "/definitions/4f043/full": _#defs."/definitions/6dbd8/full"

	_#defs: "/definitions/4f5d5/full": matchN(1, [_#defs."/definitions/779cd/full", _#defs."/definitions/815f9/full"])

	// Scenario
	//
	// A scenario with the option to define or override variables and
	// defines.
	_#defs: "/definitions/51ba8/full": close({
		// Name of the scenario
		name!: matchN(0, ["Default"]) & =~"^[a-zA-Z_][a-zA-Z0-9_]*$"
		variables?: _#defs."/definitions/6cf52/full"
		defines?:   _#defs."/definitions/4a339/full"
	})

	// Name of a .blf file, supporting the field codes:
	// {ComputerName}, {LocalTime}, {MeasurementIndex},
	// {MeasurementStart}, {IncSize|001|100MB}, {IncTime|001|01h00m},
	// {IncTrigger|001}, {TriggerCondition} and
	// {IncTrigger|001}_{TriggerCondition}
	_#defs: "/definitions/53b00/full": matchN(>=1, [string, _#defs."/definitions/779cd/full" & string])

	// Timing conditions
	//
	// Timing conditions for a replay block.
	_#defs: "/definitions/548bf/full": close({
		// The condition when the replay shall start.
		condition?: matchN(1, ["immediately", "first-event-time", "delayed", _#defs."/definitions/779cd/full"])
		"delay-ms"?: _#defs."/definitions/230ce/full"
	})

	// VT System
	//
	// VT System settings. Entry can be deactivated with when.
	_#defs: "/definitions/5620d/full": close({
		when?:        _#defs."/definitions/24f1f/full"
		"file-path"!: _#defs."/definitions/ecbde/full"

		// Absolute or relative path to the folder containing the VT
		// System module description files. Relative path specifications
		// are resolved relative to the configuration file.
		"module-description-folder"!: matchN(>=1, [string, _#defs."/definitions/779cd/full"])
	})

	// Ethernet Stack Security Profile Assignments
	//
	// List with security profile to Ethernet stack assignments. The
	// security profile is used for TLS and IPSec.
	_#defs: "/definitions/56d8c/full": [...close({
		// The name of the simulation node. The security profile will be
		// assigned to the Ethernet stack of the simulation node.
		"simulation-node"!: matchN(1, [_#defs."/definitions/9a523/full", _#defs."/definitions/779cd/full"])
		"profile-id"!: _#defs."/definitions/adad4/full"
		when?:         _#defs."/definitions/24f1f/full"
	})]

	// Communications parameters for diagnostics
	//
	// Parameters from diagnostic description for transport and
	// diagnostic layer.
	_#defs: "/definitions/576ec/full": close({
		// StMin (separation time) defines the minimum time gap between
		// consecutive frames which are to be sent from the Ecu to the
		// Tester.
		"st-min"?: int & >=0 & <=249

		// Time between functionally addressed TesterPresent (0x3E)
		// request messages transmitted by the client to keep a
		// diagnostic session other than the defaultSession active in
		// multiple servers (functional communication) or maximum time
		// between physically transmitted request messages to a single
		// server (physical communication).
		// Alias: tester-present-time
		"s3-client"?: int & >=0 & <=65535

		// Time for the server to keep a diagnostic session other than the
		// defaultSession active while not receiving any diagnostic
		// request message.
		// Alias: tester-present-time-ecu
		"s3-server"?: int & >=0 & <=65535

		// Timeout for the client to wait after the successful
		// transmission of a request message for the start of incoming
		// response messages.
		// Alias: p2-max
		"p2-client"?: int & >=0 & <=65535

		// Enhanced timeout for the client to wait after the reception of
		// a negative response message with negative response code 0x78
		// for the start of incoming response messages.
		// Alias: p2-star
		"p2-ex-client"?: int & >=0 & <=65535

		// Performance requirement for the server to start with the
		// response message after the reception of a request message.
		// Alias: p2-max-ecu
		"p2-server"?: int & >=0 & <=65535

		// Performance requirement for the server to start with the
		// response message after the transmission of a negative response
		// message with negative response code 0x78 (enhanced response
		// timing).
		// Alias: p2-star-ecu
		"p2-ex-server"?: int & >=0 & <=65535

		// Timeout for the client to wait after the successful
		// transmission of a request message for the end of complete
		// response messages.
		// Alias: p6-max
		"p6-client"?: int & >=0 & <=65535

		// Enhanced timeout for the client to wait after the reception of
		// a negative response message with negative response code 0x78
		// for the end of complete response messages.
		// Alias: p6-star
		"p6-ex-client"?: int & >=0 & <=65535
	})

	// List of IPv6 addresses with their subnet definition
	_#defs: "/definitions/5dd6d/full": [...close({
		address!: _#defs."/definitions/2de46/full"
		name?:    _#defs."/definitions/8ab6a/full"

		// Subnetprefix of an IPv6 Address
		"subnet-prefix-length"!: matchN(1, [int & >=0 & <=128, _#defs."/definitions/779cd/full"])
	})]

	// Application Model
	//
	// Describes an application model
	// (.can/.canencr/.cs/.sln/.py/.vmodule). Also supports local
	// defines.
	_#defs: "/definitions/5e66d/full": close({
		when?:        _#defs."/definitions/24f1f/full"
		"file-path"!: _#defs."/definitions/e033b/full"
		defines?:     _#defs."/definitions/4a339/full"
	})

	// LIN network
	//
	// A network using the LIN protocol.
	_#defs: "/definitions/5f799/full": close({
		name!:     _#defs."/definitions/d8b1e/full"
		when?:     _#defs."/definitions/24f1f/full"
		database?: _#defs."/definitions/8ab6a/full"

		// Index of the application channel. Each bus type should provide
		// consecutive indices. Starts counting at 1. Value between 1 and
		// 255. Value "0" is not allowed.
		"application-channel"?: matchN(1, [int & >=1 & <=255, _#defs."/definitions/779cd/full"])
		mapping?: _#defs."/definitions/b7485/full"

		// Working mode of the LIN interface.
		// "commander": the LIN network interface is able to output
		// message headers on the network.
		// "responder": the LIN network interface responds to received LIN
		// headers if a response to the LIN ID contained within the
		// header has been configured.
		// "commander-no-resistor": commander but with disabled resistor.
		mode?: matchN(1, ["commander" | "responder" | "commander-no-resistor", _#defs."/definitions/779cd/full"])
	})

	// Global configuration for the TCP/IP stack.
	_#defs: "/definitions/62eee/full": matchN(>=1, [close({
		// If set to "operating-system", the machine configuration is
		// used. If set to "canoe", a custom configuration can be
		// provided.
		"selected-stack"!: "operating-system"
	}), close({
		// If set to "operating-system", the machine configuration is
		// used. If set to "canoe", a custom configuration can be
		// provided.
		"selected-stack"!: matchN(1, ["canoe", _#defs."/definitions/779cd/full"])
		"activate-routing"?: _#defs."/definitions/698c3/full"
		"tcp-delayed-ack"?:  _#defs."/definitions/6665e/full"
		"ipv4-gateway"?:     _#defs."/definitions/d420a/full"
		"ipv6-gateway"?:     _#defs."/definitions/1710c/full"
	})])

	// Security
	//
	// Security settings
	_#defs: "/definitions/644fc/full": close({
		"network-profile-assignments"?:       _#defs."/definitions/af206/full"
		"stack-profile-assignments"?:         _#defs."/definitions/56d8c/full"
		"operating-system-stack-profile-id"?: _#defs."/definitions/adad4/full"
		"shared-canoe-stack-profile-id"?:     _#defs."/definitions/adad4/full"
	})

	// venvironment schema
	_#defs: "/definitions/652f5/full": close({
		version!:                   _#defs."/definitions/3316c/full"
		"application-models"?:      _#defs."/definitions/7d49e/full"
		"can-networks"?:            _#defs."/definitions/26039/full"
		"can-replay-blocks"?:       _#defs."/definitions/4c359/full"
		databases?:                 _#defs."/definitions/1b9ac/full"
		datasources?:               _#defs."/definitions/96ca3/full"
		defines?:                   _#defs."/definitions/bf74a/full"
		"diag-descriptions"?:       _#defs."/definitions/8ec85/full"
		"ethernet-networks"?:       _#defs."/definitions/6d175/full"
		"ethernet-replay-blocks"?:  _#defs."/definitions/a9292/full"
		fdx?:                       _#defs."/definitions/7615c/full"
		"flexray-clusters"?:        _#defs."/definitions/47730/full"
		"flexray-replay-blocks"?:   _#defs."/definitions/29354/full"
		"functional-mockup-units"?: _#defs."/definitions/acf64/full"
		"global-settings"?:         _#defs."/definitions/00d1b/full"
		includes?:                  _#defs."/definitions/8e88e/full"
		"lin-networks"?:            _#defs."/definitions/39f07/full"
		"lin-replay-blocks"?:       _#defs."/definitions/bc531/full"
		logging?:                   _#defs."/definitions/9d210/full"
		"programming-modules"?:     _#defs."/definitions/e46c0/full"
		scenarios?:                 _#defs."/definitions/72c68/full"
		security?:                  _#defs."/definitions/644fc/full"
		"sil-kit"?:                 _#defs."/definitions/dcb97/full"
		"simulation-nodes"?:        _#defs."/definitions/b0cf3/full"
		"symbol-mappings"?:         _#defs."/definitions/0fe8c/full"
		"system-variables"?:        _#defs."/definitions/c47fa/full"
		"user-files"?:              _#defs."/definitions/f4ed6/full"
		variables?:                 _#defs."/definitions/6cf52/full"
		"vio-system"?:              _#defs."/definitions/b3d04/full"
		"vt-system"?:               _#defs."/definitions/5620d/full"
		"xcp-configuration-files"?: _#defs."/definitions/b18cf/full"
	})

	// Activates the TCP Delayed Ack Option.
	_#defs: "/definitions/6665e/full": matchN(1, [_#defs."/definitions/779cd/full", bool])

	_#defs: "/definitions/66d5a/full": matchN(1, [_#defs."/definitions/d3f0b/full", [..._#defs."/definitions/d3f0b/full"]])

	// Define
	//
	// Defines to be passed to CAPL, .NET, Python and VCDL.
	_#defs: "/definitions/689c5/full": close({
		when?: _#defs."/definitions/24f1f/full"
		define!: matchN(>=1, [_#defs."/definitions/e173a/full", _#defs."/definitions/4a339/full", _#defs."/definitions/779cd/full"])
	})

	// Activates TCP Routing
	_#defs: "/definitions/698c3/full": matchN(1, [bool, _#defs."/definitions/779cd/full"])

	// Variables
	//
	// List of variables to be used in this configuration file.
	_#defs: "/definitions/6cf52/full": [..._#defs."/definitions/9d153/full"]

	// CAN Networks
	//
	// List of Ethernet networks. Entries can be deactivated with
	// when.
	_#defs: "/definitions/6d175/full": [..._#defs."/definitions/085e7/full"]

	_#defs: "/definitions/6dbd8/full": matchN(1, [=~"((1?[0-9]?[0-9]|2[0-4][0-9]|25[0-5])\\.){3}(1?[0-9]?[0-9]|2[0-4][0-9]|25[0-5])", _#defs."/definitions/779cd/full" & string])

	// Scenarios
	//
	// List of scenarios with the option to define or override
	// variables and defines.
	_#defs: "/definitions/72c68/full": [..._#defs."/definitions/51ba8/full"]

	// System variables
	//
	// Describes a symbol mapping file (.vmap). Please ensure that the
	// mappings are valid for the environment. No symbol validation
	// will be performed.
	_#defs: "/definitions/72fc8/full": close({
		when?: _#defs."/definitions/24f1f/full"
		"file-path"!: matchN(1, [_#defs."/definitions/dfb26/full", [..._#defs."/definitions/dfb26/full"]])
	})

	// FDX
	//
	// FDX settings. Entry can be deactivated with when.
	_#defs: "/definitions/7615c/full": close({
		when?: _#defs."/definitions/24f1f/full"

		// Protocol to be used as transport layer for the FDX protocol
		"transport-layer"!: matchN(1, ["udp/ipv4" | "udp/ipv6" | "tcp/ipv4" | "tcp/ipv6", _#defs."/definitions/779cd/full"])

		// UDP or TCP port to be used for the FDX protocol
		port!: matchN(1, [int & >=0 & <=65535, _#defs."/definitions/779cd/full"])

		// List of FDX description files (.xml) that describe which
		// signals or variables are to be exchanged and the manner in
		// which this is to occur (e.g., with regard to grouping).
		"description-files"?: [...close({
			when?:        _#defs."/definitions/24f1f/full"
			"file-path"!: _#defs."/definitions/4c810/full"
		})]
	})

	// Absolute or relative path to a diagnostic description file
	// (.cdd/.mdx/.pdx). Relative path specifications are resolved
	// relative to the configuration file.
	_#defs: "/definitions/775d7/full": matchN(>=1, [=~"^.*\\.[cC][dD][dD]$", =~"^.*\\.[mM][dD][xX]$", =~"^.*\\.[pP][dD][xX]$", _#defs."/definitions/779cd/full" & string])

	_#defs: "/definitions/779cd/full": =~"\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}"

	// Diagnostic description
	//
	// Diagnostic description with CDD, MDX or PDX.
	_#defs: "/definitions/78b23/full": close({
		name!:             _#defs."/definitions/d8b1e/full"
		"ecu-identifier"?: _#defs."/definitions/8ab6a/full"
		when?:             _#defs."/definitions/24f1f/full"
		"file-path"!:      _#defs."/definitions/775d7/full"

		// Interfaces in diagnostic description files define the
		// communication parameters for accessing an ECU. Additional
		// default interfaces are offered.
		interface!: matchN(1, [_#defs."/definitions/9a523/full" & string, _#defs."/definitions/779cd/full" & string])

		// The variant determines which services and parameters are
		// available for diagnostics and communication.
		variant!: matchN(1, [_#defs."/definitions/9a523/full" & string, _#defs."/definitions/779cd/full" & string])
		"network-assignment"!: _#defs."/definitions/8ab6a/full"

		// A diagnostic description file can contain several language
		// versions of which one has to be selected. Note, that some
		// diagnostic descriptions only support one single language.
		language?: matchN(1, [=~"^[a-z]{2}[-][A-Z]{2}$", =~"^[a-z]{2}$", _#defs."/definitions/779cd/full" & string])
		"communication-parameters"?: _#defs."/definitions/576ec/full"
		"doip-settings"?:            _#defs."/definitions/94efe/full"
		"flexray-settings"?:         _#defs."/definitions/deffc/full"
		"lin-settings"?:             _#defs."/definitions/0addd/full"
	})

	// CAN FD network settings
	//
	// Settings for the CAN FD network.
	_#defs: "/definitions/7c619/full": matchN(1, [{
		"arbitration-sample-point-in-percent"!: _
		"data-sample-point-in-percent"!:        _
		"arbitration-bit-rate-k-bit-s"!:        _
		"data-bit-rate-k-bit-s"!:               _
		...
	}, {
		"arbitration-sample-point-in-percent"!: _
		"data-sample-point-in-percent"!:        _
		"arbitration-bit-rate-k-bit-s"?:        _|_
		"data-bit-rate-k-bit-s"?:               _|_
		...
	}, {
		"arbitration-sample-point-in-percent"?: _|_
		"data-sample-point-in-percent"?:        _|_
		"arbitration-bit-rate-k-bit-s"!:        _
		"data-bit-rate-k-bit-s"!:               _
		...
	}, {
		"arbitration-sample-point-in-percent"?: _|_
		"data-sample-point-in-percent"?:        _|_
		"arbitration-bit-rate-k-bit-s"?:        _|_
		"data-bit-rate-k-bit-s"?:               _|_
		...
	}]) & (struct.MinFields(1) & close({
		// Operation mode setting (iso or non-iso mode).
		mode?: matchN(1, ["iso" | "non-iso", _#defs."/definitions/779cd/full"])

		// Bit rate for the CAN FD arbitration phase in kbit/s.
		// If this value is set, it has priority.
		// If this value is not set, the arbitration bit rate is read from
		// the database. If it is missing from the database, the default
		// value is used.
		"arbitration-bit-rate-k-bit-s"?: matchN(1, [math.MultipleOf(0.001) & >=5.0 & <=2000, _#defs."/definitions/779cd/full"])

		// Bit rate for the CAN FD data phase in kbit/s.
		// If this value is set, it has priority.
		// If this value is not set, the data bit rate is read from the
		// database. If it is missing from the database, the default
		// value is used.
		"data-bit-rate-k-bit-s"?: matchN(1, [math.MultipleOf(0.001) & >=5.0 & <=10000, _#defs."/definitions/779cd/full"])
		"arbitration-sample-point-in-percent"?: _#defs."/definitions/a2e72/full"
		"data-sample-point-in-percent"?:        _#defs."/definitions/a2e72/full"
	}))

	// Application Models
	//
	// List of application models representing some program. Entries
	// can be deactivated with when.
	_#defs: "/definitions/7d49e/full": [..._#defs."/definitions/5e66d/full"]

	_#defs: "/definitions/815f9/full": int & >=0 & <=9223372036854775807

	_#defs: "/definitions/83eeb/full": matchN(1, ["internal-simulator" | "external-sil-kit" | "external-hardware", _#defs."/definitions/779cd/full"])

	// Absolute or relative path to a program
	// (.can/.canencr/.cs/.sln/.dll). Relative path specifications
	// are resolved relative to the configuration file.
	_#defs: "/definitions/8722b/full": matchN(>=1, [=~"^.*\\.[Cc][Aa][Nn]$", =~"^.*\\.[Cc][Aa][Nn][Ee][Nn][Cc][Rr]$", =~"^.*\\.[Cc][Ss]$", =~"^.*\\.[Ss][Ll][Nn]$", =~"^.*\\.[Dd][Ll][Ll]$", _#defs."/definitions/779cd/full" & string])

	// Absolute or relative path to a SIL Kit config file
	// (.yaml/.json). Relative path specifications are resolved
	// relative to the configuration file.
	_#defs: "/definitions/89e83/full": matchN(>=1, [=~"^.*\\.[yY][aA][mM][lL]$", =~"^.*\\.[jJ][sS][oO][nN]$", _#defs."/definitions/779cd/full" & string])

	_#defs: "/definitions/8ab6a/full": matchN(1, [=~"^[a-zA-Z_][a-zA-Z0-9_]*$", =~"^([a-zA-Z_][a-zA-Z0-9_]*)?\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\}[a-zA-Z0-9_]*$"])

	// System variables
	//
	// Describes a system variable file (.vsysvar/.xml).
	_#defs: "/definitions/8b228/full": close({
		when?: _#defs."/definitions/24f1f/full"
		"file-path"!: matchN(1, [_#defs."/definitions/16f8a/full", [..._#defs."/definitions/16f8a/full"]])
	})

	// Configurations for IPv6.
	_#defs: "/definitions/8b7a8/full": matchN(>=1, [close({
		name?: _#defs."/definitions/8ab6a/full"

		// Defines how the addresses are configured. Use "static" to
		// configure them manually with the "addresses" property or use
		// "dhcp" for automatic configuration.
		"address-configuration"!: matchN(1, ["dhcp" | "linked-local", _#defs."/definitions/779cd/full"])
	}), close({
		addresses!: _#defs."/definitions/5dd6d/full"
		name?:      _#defs."/definitions/8ab6a/full"

		// Defines how the addresses are configured. Use "static" to
		// configure them manually with the "addresses" property or use
		// "dhcp" for automatic configuration.
		"address-configuration"!: matchN(1, ["static", _#defs."/definitions/779cd/full"])
	})])

	// Toggle trigger settings. The user can control the start and
	// stop of logging. For example via CAPL.
	// Must not be used together with "test-trigger".
	_#defs: "/definitions/8cc99/full": struct.MinFields(1) & close({
		// Time before triggering that should also be logged.
		"pre-trigger-time-ms"?: matchN(1, [int & >=0 & <=21000000, _#defs."/definitions/779cd/full"])

		// Time after the triggered stopped that should also be logged.
		"post-trigger-time-ms"?: matchN(1, [int & >=0 & <=21000000, _#defs."/definitions/779cd/full"])

		// Event buffer size for events pre-trigger-time-ms
		"buffer-size"?: matchN(1, [int & >=1 & <=2097152, _#defs."/definitions/779cd/full"])
	})

	// Include files
	//
	// Include a different file (similar to #include of the c
	// preprocessor). The order of includes does not matter.
	// Circular/multiple includes are resolved correctly.
	_#defs: "/definitions/8e88e/full": matchN(1, [_#defs."/definitions/8e88e/local/one", [..._#defs."/definitions/8e88e/local/one"]])

	_#defs: "/definitions/8e88e/local/one": =~"\\.([Yy][Aa]?[Mm][Ll]|[Jj][Ss][Oo][Nn])$"

	// Diagnostic description
	//
	// Diagnostic description with CDD.
	_#defs: "/definitions/8ec85/full": [..._#defs."/definitions/78b23/full"]

	// DoIP Settings
	//
	// Settings related to diagnostics over IP.
	_#defs: "/definitions/94efe/full": close({
		// Behavior of the diagnostic tester for encrypted communication
		// via TLS.
		// "deactivated": The tester does not use TLS even if a security
		// profile for TLS is configured.
		// "routing-activation": The tester at first tries to set up an
		// unencrypted TCP connection. If not successful, the tester
		// tries to connect via TLS.
		// "secure-connection-only": The tester at first tries to set up
		// an unencrypted TCP connection. On success the tester stops
		// communication.
		// "direct-connection": The tester directly tries to connect to
		// the ECU via TLS.
		"tls-mode"?: matchN(1, ["deactivated", "routing-activation", "secure-connection-only", "direct-connection", _#defs."/definitions/779cd/full"])

		// TLS client name.
		"tls-client"?: matchN(1, [string, _#defs."/definitions/779cd/full"])
		"tcp-ip-stack-adapter"?: _#defs."/definitions/8ab6a/full"
	})

	// User files
	//
	// Describes a user file that can be read/written by CAPL/.NET
	// scripts.
	_#defs: "/definitions/9541b/full": close({
		when?: _#defs."/definitions/24f1f/full"

		// Absolute or relative path to a user file. Relative path
		// specifications are resolved relative to the configuration
		// file.
		"file-path"!: matchN(1, [string, [...string]])
	})

	// Datasources
	//
	// List of datasources. Entries can be deactivated with when.
	_#defs: "/definitions/96ca3/full": [..._#defs."/definitions/e1d24/full"]

	_#defs: "/definitions/9a523/full": =~"^[a-zA-Z_][a-zA-Z0-9_]*$"

	// Global settings for database
	//
	// Global settings for database.
	_#defs: "/definitions/9d0dc/full": close({
		// Configures the PDU layer in relation to AUTOSAR databases.
		// "no-pdus" : Creation of frames only
		// "from-autosar-4.0" : Creation of AUTOSAR PDUs for AUTOSAR DBs
		// >= 4.0
		// "from-autosar-4.2" : Creation of AUTOSAR PDUs for AUTOSAR DBs
		// >= 4.2
		"autosar-pdu-layer"?: matchN(1, ["no-pdus" | "from-autosar-4.0" | "from-autosar-4.2", _#defs."/definitions/779cd/full"])

		// Controls naming of text table entries and influences signal
		// qualification.
		// "compu-const": uses text from COMPU-CONST nodes.
		// "short-label": uses text from SHORT-LABEL nodes.
		"autosar-text-table-entries"?: matchN(1, ["compu-const" | "short-label", _#defs."/definitions/779cd/full"])

		// Controls the generation of services for SOME/IP PDUs without
		// service context.
		"some-ip-pdus-without-service-context"?: matchN(1, ["ignore" | "generate-service", _#defs."/definitions/779cd/full"])

		// Generates application layer objects for the specified network
		// types.
		"use-application-layer-objects"?: [...] & [...matchN(1, ["ethernet", _#defs."/definitions/779cd/full"])]
	})

	// Variable
	//
	// This variable can be used in any other node and overwritten by
	// a scenario.
	_#defs: "/definitions/9d153/full": matchN(1, [close({
		name!:               _#defs."/definitions/9d153/local/name"
		"from-environment"?: _#defs."/definitions/9d153/local/from-environment"

		// Variable of implicit type (string, number or bool)
		value!: bool | number | string
	}), close({
		name!:               _#defs."/definitions/9d153/local/name"
		"from-environment"?: _#defs."/definitions/9d153/local/from-environment"
		value?:              _#defs."/definitions/c49a5/full"
		type!:               "int"

		// List of possible values for the variable
		options?: [..._#defs."/definitions/c49a5/full"]
	}), close({
		name!:               _#defs."/definitions/9d153/local/name"
		"from-environment"?: _#defs."/definitions/9d153/local/from-environment"
		value?:              _#defs."/definitions/aa785/full"
		type!:               "uint"

		// List of possible values for the variable
		options?: [..._#defs."/definitions/aa785/full"]
	}), close({
		name!:               _#defs."/definitions/9d153/local/name"
		"from-environment"?: _#defs."/definitions/9d153/local/from-environment"

		// Variable of type string or path
		value?: string
		type!:  "string" | "path"

		// List of possible values for the variable
		options?: [...string]
	}), close({
		name!:               _#defs."/definitions/9d153/local/name"
		"from-environment"?: _#defs."/definitions/9d153/local/from-environment"

		// Variable of type bool
		value?: bool
		type!:  "bool"

		// List of possible values for the variable
		options?: [...bool]
	}), close({
		name!:               _#defs."/definitions/9d153/local/name"
		"from-environment"?: _#defs."/definitions/9d153/local/from-environment"
		value?:              _#defs."/definitions/f26f2/full"
		type!:               "float"

		// List of possible values for the variable
		options?: [..._#defs."/definitions/f26f2/full"]
	})])

	// Takes the value from a system environment variable.
	_#defs: "/definitions/9d153/local/from-environment": bool

	// A C-identifier for this variable (case sensitive).
	_#defs: "/definitions/9d153/local/name": matchN(48, [matchN(0, [null | bool | number | =~"^[cC][aA][nN][oO][eE]_.*$" | [...] | {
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

	// Logging Block
	//
	// Configuration of the logging.
	_#defs: "/definitions/9d210/full": matchN(>=1, [matchIf({
		"test-trigger"?: _
		...
	}, {
		"toggle-trigger"?: _|_
		...
	}, _) & {
		...
	}, matchIf({
		"toggle-trigger"?: _
		...
	}, {
		"test-trigger"?: _|_
		...
	}, _) & {
		...
	}]) & close({
		"file-name"!: _#defs."/definitions/53b00/full"
		when?:        _#defs."/definitions/24f1f/full"

		// List of event types to be logged.
		"logging-events"?: [...matchN(>=1, ["application-layer" | "bus" | "diagnostic" | "internal" | "statistic" | "system-variable" | "test", _#defs."/definitions/779cd/full"])]
		advanced?:         _#defs."/definitions/34a76/full"
		"toggle-trigger"?: _#defs."/definitions/8cc99/full"
		"test-trigger"?:   _#defs."/definitions/0a579/full"
	})

	// Sample point in percent.
	_#defs: "/definitions/a2e72/full": matchN(1, [math.MultipleOf(0.01) & >=50 & <=100, _#defs."/definitions/779cd/full"])

	// Ethernet Replay Blocks
	//
	// List of Ethernet replay blocks. Entries can be deactivated with
	// when.
	_#defs: "/definitions/a9292/full": [..._#defs."/definitions/b28c0/full"]

	_#defs: "/definitions/aa785/full": int & >=0 & <=9223372036854775807

	// Absolute or relative path to a logging file (.blf). Relative
	// path specifications are resolved relative to the configuration
	// file.
	_#defs: "/definitions/ac192/full": matchN(>=1, [=~"^.*\\.[bB][lL][fF]$", _#defs."/definitions/779cd/full" & string])

	// Functional mockup units
	//
	// List of functional mockup units. Entries can be deactivated
	// with when.
	_#defs: "/definitions/acf64/full": [..._#defs."/definitions/2c08a/full"]

	_#defs: "/definitions/adad4/full": matchN(1, [_#defs."/definitions/779cd/full", _#defs."/definitions/1030e/full"])

	// Network Security Profile Assignments
	//
	// List with security profile to network assignments. The security
	// profile is used for SecOC, Diagnostics and Backend Access.
	_#defs: "/definitions/af206/full": [...close({
		// The name of the network to which the security profile shall be
		// assigned.
		network!: matchN(1, [_#defs."/definitions/9a523/full", _#defs."/definitions/779cd/full"])
		"profile-id"!: _#defs."/definitions/adad4/full"
		when?:         _#defs."/definitions/24f1f/full"
	})]

	// List of defines to be passed to the VCDL importer.
	_#defs: "/definitions/b0390/full": [...matchN(>=1, [_#defs."/definitions/3e203/full", _#defs."/definitions/779cd/full"])]

	// Simulation Nodes
	//
	// List of simulation nodes. Entries can be deactivated with when.
	_#defs: "/definitions/b0cf3/full": [..._#defs."/definitions/46f81/full"]

	// XCP files
	//
	// List of XCP configuration files. Entries can be deactivated
	// with when.
	_#defs: "/definitions/b18cf/full": [..._#defs."/definitions/2b57a/full"]

	// List of IPv4 addresses with their subnet definition
	_#defs: "/definitions/b2008/full": [..._#defs."/definitions/b2008/local/ipv4-with-subnet"]

	// Subnet mask of an IPv4 Address
	_#defs: "/definitions/b2008/local/ipv4-subnet-mask": _#defs."/definitions/6dbd8/full"

	// Subnet prefix of an IPv4 Address
	_#defs: "/definitions/b2008/local/ipv4-subnet-prefix-length": matchN(1, [int & >=0 & <=32, _#defs."/definitions/779cd/full"])

	_#defs: "/definitions/b2008/local/ipv4-with-subnet": matchN(1, [close({
		address!:       _#defs."/definitions/4f043/full"
		name?:          _#defs."/definitions/8ab6a/full"
		"subnet-mask"!: _#defs."/definitions/b2008/local/ipv4-subnet-mask"
	}), close({
		address!:                _#defs."/definitions/4f043/full"
		name?:                   _#defs."/definitions/8ab6a/full"
		"subnet-prefix-length"!: _#defs."/definitions/b2008/local/ipv4-subnet-prefix-length"
	})])

	// Ethernet replay block
	//
	// A replay block for the Ethernet protocol.
	_#defs: "/definitions/b28c0/full": close({
		name!:        _#defs."/definitions/d8b1e/full"
		when?:        _#defs."/definitions/24f1f/full"
		"file-path"!: _#defs."/definitions/ac192/full"

		// Replay starts with measurement start.
		"replay-on-measurement-start"?: matchN(1, [bool, _#defs."/definitions/779cd/full"])

		// Sends the system variable values.
		"send-system-variables"?: matchN(1, [bool, _#defs."/definitions/779cd/full"])
		"start-timing-condition"?: _#defs."/definitions/548bf/full"
		"channel-mapping"?:        _#defs."/definitions/1150a/full"
	})

	// Absolute or relative path to a .arxml/.dbc/.ldf. Relative path
	// specifications are resolved relative to the configuration
	// file.
	_#defs: "/definitions/b29db/full": matchN(>=1, [=~"^.*\\.[Aa][Rr][Xx][Mm][Ll]$", =~"^.*\\.[Dd][Bb][Cc]$", =~"^.*\\.[Ll][Dd][Ff]$", _#defs."/definitions/779cd/full" & string])

	// VIO System
	//
	// VIO System settings. Entry can be deactivated with when.
	_#defs: "/definitions/b3d04/full": close({
		when?:        _#defs."/definitions/24f1f/full"
		"file-path"!: _#defs."/definitions/0d74c/full"

		// Absolute or relative path to the folder containing the Card
		// Capability Description files (.ccd) of the I/O cards. Relative
		// path specifications are resolved relative to the configuration
		// file.
		"ccd-folder"!: matchN(>=1, [string, _#defs."/definitions/779cd/full"])
	})

	_#defs: "/definitions/b7485/full": _#defs."/definitions/83eeb/full"

	// LIN Replay Blocks
	//
	// List of LIN replay blocks. Entries can be deactivated with
	// when.
	_#defs: "/definitions/bc531/full": [..._#defs."/definitions/e6bf5/full"]

	// Defines
	//
	// List of defines to be passed to CAPL, .NET, Python and VCDL.
	// Entries can be deactivated with when.
	_#defs: "/definitions/bf74a/full": [..._#defs."/definitions/689c5/full"]

	// Address configuration for an TCP/IP stack.
	_#defs: "/definitions/c32d7/full": close({
		"mac-address"?:   _#defs."/definitions/07d01/full"
		mtu?:             _#defs."/definitions/cb1c2/full"
		"ipv4-settings"?: _#defs."/definitions/182ef/full"
		"ipv6-settings"?: _#defs."/definitions/8b7a8/full"
		vlans?:           _#defs."/definitions/4e9a3/full"
	})

	// System Variables
	//
	// A list of system variable files. Entries can be deactivated
	// with when.
	_#defs: "/definitions/c47fa/full": [..._#defs."/definitions/8b228/full"]

	_#defs: "/definitions/c49a5/full": int & >=-9223372036854775808 & <=9223372036854775807

	// Assign node to a network. For an Ethernet network a TCP/IP
	// stack can be provided.
	_#defs: "/definitions/c6bb4/full": close({
		network!:                _#defs."/definitions/8ab6a/full"
		"tcp-ip-stack-adapter"?: _#defs."/definitions/c32d7/full"
	})

	// Maximum Transmission Unit.
	_#defs: "/definitions/cb1c2/full": matchN(1, [int & >=1 & <=1500, _#defs."/definitions/779cd/full"])

	// CAN replay block
	//
	// A replay block for the CAN protocol.
	_#defs: "/definitions/cf728/full": close({
		name!:        _#defs."/definitions/d8b1e/full"
		when?:        _#defs."/definitions/24f1f/full"
		"file-path"!: _#defs."/definitions/ac192/full"

		// Replay starts with measurement start.
		"replay-on-measurement-start"?: matchN(1, [bool, _#defs."/definitions/779cd/full"])

		// Sends the system variable values.
		"send-system-variables"?: matchN(1, [bool, _#defs."/definitions/779cd/full"])
		"start-timing-condition"?: _#defs."/definitions/548bf/full"
		"channel-mapping"?:        _#defs."/definitions/1150a/full"

		// Sends the tx messages.
		"send-tx-messages"?: matchN(1, [bool, _#defs."/definitions/779cd/full"])

		// Sends the rx messages.
		"send-rx-messages"?: matchN(1, [bool, _#defs."/definitions/779cd/full"])
	})

	// Configuration of a key slot node.
	_#defs: "/definitions/d15ff/full": matchN(2, [matchIf({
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
		mode!: matchN(>=1, ["deactivated", "automatic"])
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
		// "automatic": the key slot is possibly active. Any active frame
		// in the Tx buffer will be selected for this key slot, if marked
		// as start-up and/or sync frame.
		// "deactivated": the key slot is not used.
		// "manual": explicit definition of the key slot properties. If
		// set to "manual" the properties "usage", "slot", "mask" and
		// "leading-cold-start" are mandatory.
		mode!: matchN(1, ["automatic", "deactivated", "manual", _#defs."/definitions/779cd/full"])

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

	// Absolute or relative path to a .vmodule file. Relative paths
	// are resolved relative to the configuration file.
	// If no modeling library is found in the working directory, it is
	// searched in the global modeling libraries.
	_#defs: "/definitions/d2ba8/full": matchN(>=1, [=~"^.*\\.[vV][mM][oO][dD][uU][lL][eE]$", _#defs."/definitions/779cd/full" & string])

	// Absolute or relative path to a datasource file (.vcdl/.vcodm).
	// Relative path specifications are resolved relative to the
	// configuration file.
	_#defs: "/definitions/d3f0b/full": matchN(>=1, [=~"^.*\\.[vV][cC][dD][lL]$", =~"^.*\\.[vV][cC][oO][dD][mM]$", _#defs."/definitions/779cd/full" & string])

	// IPv4-Address of the Gateway
	_#defs: "/definitions/d420a/full": matchN(>=1, [_#defs."/definitions/779cd/full", _#defs."/definitions/6dbd8/full"])

	// FlexRay replay block
	//
	// A replay block for the FlexRay protocol.
	_#defs: "/definitions/d522d/full": close({
		name!:        _#defs."/definitions/d8b1e/full"
		when?:        _#defs."/definitions/24f1f/full"
		"file-path"!: _#defs."/definitions/ac192/full"
		network!:     _#defs."/definitions/8ab6a/full"

		// Replay starts with measurement start.
		"replay-on-measurement-start"?: matchN(1, [bool, _#defs."/definitions/779cd/full"])
		"channel-mapping"?: _#defs."/definitions/eff39/full"

		// List of nodes, whose transmitted messages should be replayed
		// from the logging file. If not set, all are active by default.
		"replay-nodes"?: [..._#defs."/definitions/8ab6a/full"]
	})

	_#defs: "/definitions/d8b1e/full": _#defs."/definitions/9a523/full"

	// SIL Kit
	//
	// SIL Kit settings. Entry can be deactivated with when.
	_#defs: "/definitions/dcb97/full": close({
		when?: _#defs."/definitions/24f1f/full"

		// The URI of the registry.
		"registry-uri"?: matchN(>=1, [=~"^[^:]+://[^:/]+(:[0-9]+)?(/[^?#/]+)*(\\?([^=#&]+=[^=#&]+)(&([^=#&]+=[^=#&]+))*)?(#.+)?", _#defs."/definitions/779cd/full" & string])

		// Name used by the simulation tool to join a simulation as a
		// participant at the start of a measurement.
		"participant-name"!: matchN(>=1, [string, _#defs."/definitions/779cd/full"])
		"config-file-path"?: _#defs."/definitions/89e83/full"

		// Time length of a single simulation step. Valid only when
		// "time-source" is set to "external-software".
		"simulation-step-in-micro-sec"?: matchN(1, [int & >=0 & <=9223372036854775, _#defs."/definitions/779cd/full"])

		// Maximum waiting time for the other simulation participants.
		// Valid only when "time-source" is set to "external-software".
		"life-cycle-event-timeout-in-sec"?: matchN(1, [int & >=0 & <=9223372036, _#defs."/definitions/779cd/full"])
	})

	// Absolute or relative path to a .vmodule. Relative path
	// specifications are resolved relative to the configuration
	// file.
	_#defs: "/definitions/de949/full": matchN(>=1, [=~"^.*\\.[vV][mM][oO][dD][uU][lL][eE]$", _#defs."/definitions/779cd/full" & string])

	// FlexRay Settings
	//
	// Settings related to diagnostics of FlexRay clusters.
	_#defs: "/definitions/deffc/full": close({
		"database-node"!: _#defs."/definitions/8ab6a/full"

		// The following protocol types can be selected:
		// "iso-10681-2"
		// "autosar-2-x"
		// "autosar-3-x"
		"transport-protocol-type"?: matchN(1, [string, _#defs."/definitions/779cd/full"])

		// List of appropriate PDUs from the database for requests and
		// responses used by the diagnostic implementation. Only PDUs
		// with service types "TPL", "DIAG-REQUEST", DIAG-RESPONSE" or
		// "DIAG-STATE" are available.
		"tester-pdus-phys"?: [...matchN(>=1, [string, _#defs."/definitions/779cd/full"])]

		// List of appropriate PDUs from the database for requests and
		// responses used by the diagnostic implementation. Only PDUs
		// with service types "TPL", "DIAG-REQUEST", DIAG-RESPONSE" or
		// "DIAG-STATE" are available.
		"tester-pdus-func"?: [...matchN(>=1, [string, _#defs."/definitions/779cd/full"])]

		// List of appropriate PDUs from the database for requests and
		// responses used by the diagnostic implementation. Only PDUs
		// with service types "TPL", "DIAG-REQUEST", DIAG-RESPONSE" or
		// "DIAG-STATE" are available.
		"ecu-pdus"?: [...matchN(>=1, [string, _#defs."/definitions/779cd/full"])]
	})

	// Absolute or relative path to a symbol mapping file (.vmap).
	// Relative path specifications are resolved relative to the
	// configuration file.
	_#defs: "/definitions/dfb26/full": matchN(>=1, [=~"^.*\\.[vV][mM][aA][pP]$", _#defs."/definitions/779cd/full" & string])

	// Absolute or relative path to an application model
	// (.can/.canencr/.cs/.sln/.py/.vmodule/.dll). Relative path
	// specifications are resolved relative to the configuration
	// file.
	_#defs: "/definitions/e033b/full": matchN(>=1, [=~"^.*\\.[Cc][Ss]$", =~"^.*\\.[Pp][Yy]$", =~"^.*\\.[Ss][Ll][Nn]$", =~"^.*\\.[Cc][Aa][Nn]$", =~"^.*\\.[Cc][Aa][Nn][Ee][Nn][Cc][Rr]$", =~"^.*\\.[vV][mM][oO][dD][uU][lL][eE]$", =~"^.*\\.[dD][lL][lL]$", _#defs."/definitions/779cd/full" & string])

	// Define to be passed to CAPL, .NET, Python and VCDL.
	_#defs: "/definitions/e173a/full": =~"^([a-zA-Z_]|([a-zA-Z_][a-zA-Z0-9_]*)?\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\})[a-zA-Z0-9_]*(=([+-]?(0|[1-9][0-9]*)|(\\$\\{[a-zA-Z_][a-zA-Z0-9_]*\\})|[Tt]rue|[Ff]alse))?$"

	// Datasources
	//
	// Defines datasources used by the application models
	// (.vcdl/.vcodm). Input files can be deactivated with when.
	_#defs: "/definitions/e1d24/full": close({
		when?:        _#defs."/definitions/24f1f/full"
		"file-path"!: _#defs."/definitions/66d5a/full"
		defines?:     _#defs."/definitions/b0390/full"
	})

	// Name of the database. It implicitly selects a network if the
	// names are matching. Must be a C-identifier (case sensitive)
	_#defs: "/definitions/e1d8f/full": =~"^[a-zA-Z_][a-zA-Z0-9_]*$"

	// Programming Modules
	//
	// Lists of programming modules to be used by the simulation.
	// Entries can be deactivated with when.
	_#defs: "/definitions/e46c0/full": [..._#defs."/definitions/17563/full"]

	// LIN replay block
	//
	// A replay block for the LIN protocol.
	_#defs: "/definitions/e6bf5/full": close({
		name!:        _#defs."/definitions/d8b1e/full"
		when?:        _#defs."/definitions/24f1f/full"
		"file-path"!: _#defs."/definitions/ac192/full"

		// Replay starts with measurement start.
		"replay-on-measurement-start"?: matchN(1, [bool, _#defs."/definitions/779cd/full"])

		// Sends the system variable values.
		"send-system-variables"?: matchN(1, [bool, _#defs."/definitions/779cd/full"])
		"start-timing-condition"?: _#defs."/definitions/548bf/full"
		"channel-mapping"?:        _#defs."/definitions/1150a/full"

		// Selects events to be replayed.
		// "all-responses": replay all the responses.
		// "master-responses-only": replay the responses only for frames
		// published by the Master node.
		// "master-requests-only": replay only 0x3c responses.
		// "no-headers": disable replay of the LIN frame headers.
		"replay-mode"?: matchN(1, ["all-responses" | "master-responses-only" | "master-requests-only" | "no-headers", _#defs."/definitions/779cd/full"])

		// Selects which events from "rx-responses", "tx-responses" and
		// "wakeup-signals" are replayed. If not set, the default value
		// depends on the value of replay-mode.
		// For "all-responses" or "master-responses-only": all events are
		// sent.
		// For "master-requests-only": only wakeup-events are sent.
		// For "no-headers": none of the events are sent.
		"send-events"?: [...matchN(>=1, ["tx-responses" | "rx-responses" | "wakeup-signals", _#defs."/definitions/779cd/full"])]
	})

	// Absolute or relative path to a VT System configuration file
	// (.vtcfg). Relative path specifications are resolved relative
	// to the configuration file.
	_#defs: "/definitions/ecbde/full": matchN(>=1, [=~"^.*\\.[vV][tT][cC][fF][gG]$", _#defs."/definitions/779cd/full" & string])

	// FlexRay cluster
	//
	// A cluster using the FlexRay protocol.
	_#defs: "/definitions/efd47/full": close({
		name!:     _#defs."/definitions/d8b1e/full"
		when?:     _#defs."/definitions/24f1f/full"
		database!: _#defs."/definitions/8ab6a/full"

		// Index of the Application Channel. Each bus type should provide
		// consecutive indices. Starts counting at 1. Value between 1 and
		// 32. Value "0" is not allowed.
		"application-channel"?: matchN(1, [int & >=1 & <=32, _#defs."/definitions/779cd/full"])
		mapping?:                  _#defs."/definitions/b7485/full"
		"key-slot-configuration"?: _#defs."/definitions/f6a56/full"
	})

	// CAN network settings
	//
	// Settings for the CAN network.
	_#defs: "/definitions/efe85/full": struct.MinFields(1) & close({
		// Bit rate of the CAN bus in kbit/s.
		// If this value is set, it has priority.
		// If this value is not set, the bit rate is read from the
		// database. If it is missing from the database, the default
		// value is used.
		"bit-rate-k-bit-s"?: matchN(1, [math.MultipleOf(0.001) & >=5.0 & <=2000, _#defs."/definitions/779cd/full"])
		"sample-point-in-percent"?: _#defs."/definitions/a2e72/full"
	})

	// Channel mapping
	//
	// The channel mapping for a FlexRay replay block.
	_#defs: "/definitions/eff39/full": close({
		// The default mapping of a channel if not explicitly mapped.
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

	_#defs: "/definitions/f26f2/full": >=-1.79769e+308 & <=1.79769e+308

	// User Files
	//
	// List of user files. Entries can be deactivated with when.
	_#defs: "/definitions/f4ed6/full": [..._#defs."/definitions/9541b/full"]

	// Via the key slot configuration it is possible to transmit two
	// start-up/sync frames. Thus an external start-up node is not
	// required for the start-up of a FlexRay cluster.
	_#defs: "/definitions/f6a56/full": close({
		"slot-1"?: _#defs."/definitions/d15ff/full"
		"slot-2"?: _#defs."/definitions/d15ff/full"
	})
}

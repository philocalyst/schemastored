package mypackage

import (
	"struct"
	"strings"
)

#Vhwdebugger_binding_schema: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	_#defs."/definitions/7d459/full"

	// Vector CANoe Hardware Debugger Binding Configuration Schema
	//
	// Schema for the debugger configuration of the Vector CANoe
	// hardware debugger binding
	_#defs: "/definitions/7d459/full": matchN(1, [_#defs."/definitions/b06cc/full" & {
		...
	}, _#defs."/definitions/a8e9a/full" & {
		...
	}])

	// Debugger Configuration Version 1.0
	//
	// Debugger configuration for the Vector CANoe hardware debugger
	// binding (version 1.0)
	_#defs: "/definitions/a8e9a/full": close({
		// Version
		//
		// The version of the configuration. Controls what features are
		// available
		version!: "1.0"

		// Default Debugger
		//
		// The default debugger if a distributed object is not assigned
		// explicitly. Must reference an element from the `debuggers`
		// list
		"default-debugger"?: =~"^[-_a-zA-Z0-9]+$"

		// Debugger Configurations
		//
		// List of all configured debuggers. The elements' key determines
		// the name of the debugger
		debuggers!: struct.MinFields(1) & close({
			{[=~"^[-_a-zA-Z0-9]+$"]: matchN(1, [close({
				// Debugger Connection Type
				type!: "lauterbach"

				// Target Reset
				//
				// Connecting to the target on measurement start will cause a
				// target reset. Must be supported by the target
				reset?: bool

				// Start Execution
				//
				// Connecting to the target on measurement start will start
				// execution of the program. Must be supported by the target
				run?: bool

				// Node Address
				//
				// The IP address of the node where the TRACE32 instance is
				// running
				node!: string

				// Node Port
				//
				// The port on which the TRACE32 instance is listening.
				port!: int & >=0 & <=65535

				// Lauterbach TRACE32 Settings
				//
				// Debugger specific settings for TRACE32 (Lauterbach)
				lauterbach?: close({
					// TRACE32 Package Length
					//
					// The UDP package length. Must match the package length
					// configured for the TRACE32 instance
					"pack-len"?: int & >=0 & <=1024
				})
			}), close({
				// Debugger Connection Type
				type!: "isystem"

				// Target Reset
				//
				// Connecting to the target on measurement start will cause a
				// target reset. Must be supported by the target
				reset?: bool

				// Start Execution
				//
				// Connecting to the target on measurement start will start
				// execution of the program. Must be supported by the target
				run?: bool

				// Node Address
				//
				// The IP address of the node where the winIDEA instance is
				// running
				node!: string

				// Node Port
				//
				// The port on which the winIDEA instance is listening.
				port!: int & >=0 & <=65535

				// iSYSTEM / TASKING winIDEA Settings
				//
				// Debugger specific settings for winIDEA (iSYSTEM / TASKING)
				isystem?: close({
					// Disable winIDEA GUI Polling
					//
					// Disables the polling of the winIDEA GUI. When set to `true`, it
					// can reduce jitter when communicating with the SIL Adapter on
					// the target. Makes interactive work with the GUI not possible
					"disable-winidea-polling"?: bool
				})
			})])
			}
		})
	})

	// Debugger Configuration Version 1.1
	//
	// Debugger configuration for the Vector CANoe hardware debugger
	// binding (version 1.1)
	_#defs: "/definitions/b06cc/full": close({
		// Version
		//
		// The version of the configuration. Controls what features are
		// available
		version!: "1.1"

		// Default Debugger
		//
		// The default debugger if a distributed object is not assigned
		// explicitly. Must reference an element from the `debuggers`
		// list
		"default-debugger"?: =~"^[-_a-zA-Z0-9]+$"

		// Debugger Configurations
		//
		// List of all configured debuggers. The elements' key determines
		// the name of the debugger
		debuggers!: struct.MinFields(1) & close({
			{[=~"^[-_a-zA-Z0-9]+$"]: matchN(1, [close({
				// Debugger Connection Type
				type!: "lauterbach"

				// Target Reset
				//
				// Connecting to the target on measurement start will cause a
				// target reset. Must be supported by the target
				reset?: bool

				// Start Execution
				//
				// Connecting to the target on measurement start will start
				// execution of the program. Must be supported by the target
				run?: bool

				// Auto Connect
				//
				// Automatically connects to the TRACE32 instance on measurement
				// start.
				"auto-connect"?: bool

				// Node Address
				//
				// The IP address of the node where the TRACE32 instance is
				// running
				node!: string

				// Node Port
				//
				// The port on which the TRACE32 instance is listening.
				port!: int & >=0 & <=65535

				// Lauterbach TRACE32 Settings
				//
				// Debugger specific settings for TRACE32 (Lauterbach)
				lauterbach?: close({
					// TRACE32 Package Length
					//
					// The UDP package length. Must match the package length
					// configured for the TRACE32 instance
					"pack-len"?: int & >=0 & <=1024
				})
			}), close({
				// Debugger Connection Type
				type!: "isystem"

				// Target Reset
				//
				// Connecting to the target on measurement start will cause a
				// target reset. Must be supported by the target
				reset?: bool

				// Start Execution
				//
				// Connecting to the target on measurement start will start
				// execution of the program. Must be supported by the target
				run?: bool

				// Auto Connect
				//
				// Automatically connects to the winIDEA instance on measurement
				// start.
				"auto-connect"?: bool

				// Node Address
				//
				// The IP address of the node where the winIDEA instance is
				// running
				node!: string

				// Node Port
				//
				// The port on which the winIDEA instance is listening.
				port!: int & >=0 & <=65535

				// iSYSTEM / TASKING winIDEA Settings
				//
				// Debugger specific settings for winIDEA (iSYSTEM / TASKING)
				isystem?: close({
					// Disable winIDEA GUI Polling
					//
					// Disables the polling of the winIDEA GUI. When set to `true`, it
					// can reduce jitter when communicating with the SIL Adapter on
					// the target. Makes interactive work with the GUI not possible
					"disable-winidea-polling"?: bool
				})
			}), close({
				// Debugger Connection Type
				type!: "gdb"

				// Target Reset
				//
				// Connecting to the target on measurement start will cause a
				// target reset. Must be supported by the target
				reset?: bool

				// Start Execution
				//
				// Connecting to the target on measurement start will start
				// execution of the program. Must always be true for GDB
				run!: true

				// Auto Connect
				//
				// Automatically connects to the GDB server on measurement start.
				"auto-connect"?: bool

				// Node Address
				//
				// The IP address of the node where the GDB server is running
				node!: string

				// Node Port
				//
				// The port on which the GDB server is listening.
				port!: int & >=0 & <=65535

				// GDB Settings
				//
				// Debugger specific settings for GDB
				gdb!: close({
					// GDB Client
					//
					// Absolute or relative path to the GDB client, which shall be
					// used by CANoe. Path is relative to this configuration file.
					// This is usually supplied with the compiler toolset
					"path-to-gdb-client"!: strings.MinRunes(1)

					// GDB Symbol File
					//
					// Absolute or relative path to the symbol file, which shall be
					// used by GDB. Path is relative to this configuration file.
					// Symbol file must match to the binary running on the target
					"path-to-symbol-file"!: strings.MinRunes(1)
				})
			})])
			}
		})
	})
}

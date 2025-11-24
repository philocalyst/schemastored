package mypackage

#Vtcfg_v19_0_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	#vtcfg

	// VT System Channel
	//
	// Describes a channel of a VT System module.
	#Channel: close({
		// Name
		//
		// User defined channel name.
		name!: =~"^[a-zA-Z_][0-9a-zA-Z_]*$"

		// Active Values
		//
		// A list of activated measurement values.
		"active-values"?: [...#ChannelActiveValue]

		// Start Values
		//
		// A list of start value settings.
		"start-values"?: [...#StartValue]

		// Comment
		//
		// User defined comment for this channel.
		comment?: string

		// Start State Enabled
		//
		// A flag indicating if the start state settings are actually
		// applied.
		"start-state-enabled"?: bool
	})

	// Channel Active Value
	//
	// Active measurement value on a channel.
	#ChannelActiveValue: close({
		// Name
		//
		// Name of the value.
		name!: string

		// Cycle Time
		//
		// Transmission cycle time for this value (e.g. 10ms).
		"cycle-time"?: string

		// Integration Time
		//
		// Integration time of this value (e.g. 10ms).
		"integration-time"?: string
	})

	// Condition
	//
	// Describes a constraint condition.
	#Condition: close({
		// Operation
		//
		// The operation that is to be constrained.
		operation?: "open" | "close" | "configured"

		// System Variable
		//
		// The system variable that is to be evaluated.
		sysvar?: string

		// Operator
		//
		// The operator that is used for comparison.
		operator!: "less-than" | "less-or-equal" | "equal" | "not-equal" | "greater-than" | "greater-or-equal" | "open" | "close" | "forbidden" | "configured"

		// Operand
		//
		// The operand that is used for comparison.
		operand?: number
	})

	// Connector
	//
	// Configures a VT2710 connector.
	#Connector: close({
		// Supply Mode
		//
		// Defines the supply mode for this VT2710 connector.
		"supply-mode"!: "internal" | "external"

		// Internal To External
		//
		// A flag indicating if the internal voltage is also sent to the
		// external voltage pins.
		"int-to-ext"!: bool

		// Pins
		//
		// A list of pin configurations.
		pins!: [...#Pin]
	})

	// Constraint
	//
	// Describes a constraint.
	#Constraint: close({
		// Value
		//
		// The value that shall be constrained.
		value!: string

		// Channel
		//
		// The channel number this constraint belongs to (1 ... n).
		channel!: int

		// Conditions
		//
		// List of constraint conditions.
		conditions!: [...#Condition]
	})

	// DIO Direction
	//
	// Direction of a DIO pin.
	#DioDirection: "input" | "output" | "mixed"

	// GUI Label
	//
	// Describes a label in the VT System Control Window (only CANoe
	// DE).
	#GUILabel: close({
		// Name
		//
		// Name of the label (must match any of the predefined label
		// names).
		name!: string

		// Text
		//
		// User defined text to show in the label.
		text!: matchN(>=1, [string, number])
	})

	// VT System Module
	//
	// Describes a VT System module.
	#Module: close({
		// ModuleType
		//
		// Type of the VT System Module, e.g. 1004.
		type!:             int
		"module-channel"!: #ModuleChannel

		// Channel
		//
		// Describes a single channel.
		channels?: [...#Channel]

		// Constraints
		//
		// Describes the constraints for all channels of the module.
		constraints?: [...#Constraint]

		// GUI Labels
		//
		// Specifies the labels shown in the VT System Control Window
		// (only for CANoe DE).
		"gui-labels"?: [...#GUILabel]

		// MDID
		//
		// Unique module identifier.
		mdid?: string

		// VDID
		//
		// Unique module identifier.
		vdid?: string

		// Interface
		//
		// Interface version of the module's firmware.
		interface?: int

		// Vendor ID
		//
		// Identifiers the vendor of this VT System module.
		"vendor-id"?:                int
		"module-specific-settings"?: #ModuleSpecificSettings
	})

	// Module Channel
	//
	// Describes the module channel of a VT System Module.
	#ModuleChannel: close({
		// Name
		//
		// User defined channel name.
		name!: =~"^[a-zA-Z_][0-9a-zA-Z_]*$"

		// Comment
		//
		// User defined comment.
		comment?: string

		// Start State Enabled
		//
		// A flag indicating if the start state is actually applied.
		"start-state-enabled"?: bool

		// Active Values
		//
		// A list of active measurement values.
		"active-values"?: [...#ModuleChannelActiveValue]

		// Start Values
		//
		// A list of start values.
		"start-values"?: [...#StartValue]
	})

	// Module Channel Active Value
	//
	// Describes a active measurement value on a module channel.
	#ModuleChannelActiveValue: close({
		// Name
		//
		// Name of the measurement value to activate.
		name!: string

		// Cycle Time
		//
		// Transmission cycle time of the measurement value (e.g. 10ms).
		"cycle-time"?: string

		// Integration Time
		//
		// Integration time of this value (e.g. 10ms).
		"integration-time"?: string
	})

	// Module Specific Settings
	//
	// Additional settings, which are required for certain modules
	// only.
	#ModuleSpecificSettings: close({
		// Supply Voltage
		//
		// VT2710: Supply voltage.
		"supply-voltage"?: number

		// Supply Voltage For LVDS
		//
		// VT2710: Supply voltage for LVDS.
		"supply-voltage-lvds"?: number

		// LVDS Supply Voltage Enabled
		//
		// VT2710: Enables the LVDS supply voltage.
		"supply-voltage-lvds-enabled"?: bool

		// LVDS Connector Usage 1
		//
		// VT2710: Sets the usage mode for LVDS connector 1.
		"lvds-connector-usage-1"?: "fpga" | "canoe"

		// LVDS Connector Usage 2
		//
		// VT2710: Sets the usage mode for LVDS connector 2.
		"lvds-connector-usage-2"?: "fpga" | "canoe"

		// Connectors
		//
		// VT2710: List of connector descriptions.
		connectors?: [...#Connector]

		// Smart Charging Mode
		//
		// VT5201: smart charging mode for this module.
		"smart-charging-mode"?: "evse" | "ev" | "legacy"

		// Piggy Type
		//
		// VT6306: Type of piggy to use.
		"piggy-type"?: "none" | "psi5-sent" | "eth-100-base-t1" | "eth-1000-base-t1"
	})

	// Pin
	//
	// Contains settings for a VT2710 pin.
	#Pin: close({
		"dio-direction"!:  #DioDirection
		"user-fpga-mode"!: #UserFPGAMode
		"used-for"!:       #UsedFor
	})

	// Start Value
	//
	// Describes a start value setting.
	#StartValue: close({
		// Name
		//
		// Name of the start value.
		name!:  string
		value!: #Value
	})

	// Used For
	//
	// Function assignment for a VT2710 pin.
	#UsedFor: "spi" | "i2c" | "dio" | "rs232" | "rs485" | "uart" | "fpga"

	// User FPGA Mode
	//
	// Specifies the FPGA mode for a VT2710 pin.
	#UserFPGAMode: "din" | "dout" | "i2c" | "rs232" | "rs485"

	// Value
	//
	// Value to set the start value to.
	#Value: matchN(>=1, [number, string])

	// VT System Control Window
	//
	// Section with internal settings for the VT System Control Window
	// (only CANoe DE).
	#VtsControlWindow: close({
		// Flip Rack Order
		//
		// Flag to invert the rendering order of racks in the GUI.
		"flip-rack-order"!: bool

		// Serialized Config
		//
		// Internal configuration string.
		"serialized-config"!: string
	})

	#vtcfg: close({
		// Version
		//
		// Version of the YAML file format, e.g. 19.0.0.
		version!: string

		// Modules
		//
		// List of VT System Modules.
		modules?: [...#Module]
		"vts-control-window"?: #VtsControlWindow
	})
}

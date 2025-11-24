// JSON schema for SIL Kit Participant configuration files
package mypackage

#Sil_kit_participant_configuration: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/sil-kit-participant-configuration.json")
	close({
		// The schema file
		$schema?: string

		// Version of the schema used to validate this document
		schemaVersion?: matchN(>=1, [int, string])
		Description?: #Description

		// Name of the participant
		ParticipantName?: string

		// Reconfigures the CanControllers of the participant
		CanControllers?: [...close({
			Name!:          #Name
			Network?:       #Network
			UseTraceSinks?: #UseTraceSinks
			Replay?:        #Replay
		})]

		// Reconfigures the LinControllers of the participant
		LinControllers?: [...close({
			Name!:          #Name
			Network?:       #Network
			UseTraceSinks?: #UseTraceSinks
			Replay?:        #Replay
		})]
		FlexrayControllers?: #FlexrayControllers

		// Reconfigures the EthernetControllers of the participant
		EthernetControllers?: [...close({
			Name!:          #Name
			Network?:       #Network
			UseTraceSinks?: #UseTraceSinks
			Replay?:        #Replay
		})]

		// Reconfigures the DataPublishers of the participant
		DataPublishers?: [...close({
			Name!:          #Name
			Topic?:         #Topic
			UseTraceSinks?: #UseTraceSinks
		})]

		// Reconfigures the DataSubscribers of the participant
		DataSubscribers?: [...close({
			Name!:          #Name
			Topic?:         #Topic
			UseTraceSinks?: #UseTraceSinks
		})]

		// Reconfigures the RpcClients of the participant
		RpcClients?: [...close({
			Name!:          #Name
			FunctionName?:  #RpcFunctionName
			UseTraceSinks?: #UseTraceSinks
		})]

		// Reconfigures the RpcServers of the participant
		RpcServers?: [...close({
			Name!:          #Name
			FunctionName?:  #RpcFunctionName
			UseTraceSinks?: #UseTraceSinks
		})]
		Logging?: #Logging

		// Node to configure properties to determine the health status of
		// the simulation
		HealthCheck?: close({
			// If a simulation step is not finished before this limit, a
			// warning is logged. Optional; Unit is in milliseconds
			SoftResponseTimeout?: int

			// If a simulation step is not finished before this limit, the
			// participant enters error state. Optional; Unit is in
			// milliseconds
			HardResponseTimeout?: int
		})

		// Configures the tracing service of the participant
		Tracing?: {
			TraceSinks?: [...close({
				// Name of the trace sink
				Name?: string

				// File path of output file
				OutputPath?: string

				// File format specifier
				Type?: "PcapFile" | "PcapPipe" | "Mdf4File"
			})]
			TraceSources?: [...close({
				// Name of the trace source
				Name?: string

				// File path of input file
				InputPath?: string

				// File format specifier
				Type?: "PcapFile" | "PcapPipe" | "Mdf4File"
			})]
			...
		}

		// Optional configuration for the extension loading mechanism
		Extensions?: close({
			SearchPathHints?: [...string]
		})

		// Optional configuration to include other participant
		// configurations files
		Includes?: {
			SearchPathHints?: [...string]
			Files?: [...string]
			...
		}

		// Optional configuration of the SIL Kit middleware
		Middleware?: close({
			RegistryUri?:          string
			ConnectAttempts?:      int
			TcpNoDelay?:           bool
			TcpQuickAck?:          bool
			TcpSendBufferSize?:    int
			TcpReceiveBufferSize?: int
		})
	})

	// Free text commenting on or summarizing this configuration.
	// Optional
	#Description: string

	#FlexrayClusterParameters: {
		// Number of attempts for a cold start before giving up (range
		// 2-31)
		gColdstartAttempts?: int & >=2 & <=31

		// Max cycle count value in a given cluster (range 7-63, must be
		// an odd integer)
		gCycleCountMax?: int & >=7 & <=63

		// Time offset for a static slot in macroticks (range 1 - 63)
		gdActionPointOffset?: int & >=1 & <=63

		// Duration of the idle phase within a dynamic slot in gdMiniSlots
		// (range 0 - 2)
		gdDynamicSlotIdlePhase?: int & >=0 & <=2

		// Duration of a mini slot in macroticks (2 - 63)
		gdMiniSlot?: int & >=2 & <=63

		// Time offset for a mini slot in macroticks (range 1- 31)
		gdMiniSlotActionPointOffset?: int & >=1 & <=31

		// Duration of a static slot in macroticks (range 3 - 664)
		gdStaticSlot?: int & >=3 & <=664

		// Duration of the symbol window in macroticks (range 0 - 162)
		gdSymbolWindow?: int & >=0 & <=162

		// Time offset for a static symbol windows in macroticks (range 1
		// - 63)
		gdSymbolWindowActionPointOffset?: int & >=1 & <=63

		// Duration of TSS (Transmission Start Sequence) in gdBits (range
		// 1 - 15)
		gdTSSTransmitter?: int & >=1 & <=15

		// Duration of LOW Phase of a wakeup symbol in gdBit (range 15 -
		// 60)
		gdWakeupTxActive?: int & >=15 & <=60

		// Duration of the idle of a wakeup symbol in gdBit (45 - 180)
		gdWakeupTxIdle?: int & >=45 & <=180

		// Upper limit for the startup listen timeout and wakeup listen
		// timeout in the presence of noise; Used as a multiplier of
		// pdListenTimeout (range 2 - 16)
		gListenNoise?: int & >=2 & <=16

		// Number of macroticks per cycle (range 8 - 16000)
		gMacroPerCycle?: int & >=8 & <=16000

		// Threshold used for testing the vClockCorrectionFailed counter
		// (range 1 - 15)
		gMaxWithoutClockCorrectionFatal?: int & >=1 & <=15

		// Threshold used for testing the vClockCorrectionFailed counter
		// (range 1 - 15)
		gMaxWithoutClockCorrectionPassive?: int & >=1 & <=15

		// Number of mini slots (range 0 - 7988)
		gNumberOfMiniSlots?: int & >=0 & <=7988

		// Number of static slots in a cycle (range 2 - 1023)
		gNumberOfStaticSlots?: int & >=2 & <=1023

		// Length of the payload of a static frame in 16-Bits words (range
		// 0 - 127)
		gPayloadLengthStatic?: int & >=0 & <=127

		// Maximum number of distinct sync frame identifiers present in a
		// given cluster (range 2 - 15)
		gSyncFrameIDCountMax?: int & >=2 & <=15
		...
	}

	#FlexrayController: close({
		Name!:                   #Name
		Network?:                #Network
		UseTraceSinks?:          #UseTraceSinks
		Replay?:                 #Replay
		ClusterParameters?:      #FlexrayClusterParameters
		NodeParameters?:         #FlexrayNodeParameters
		TxBufferConfigurations?: #FlexrayTxBufferConfigurations
	})

	// Reconfigures the FlexrayControllers of the participant
	#FlexrayControllers: [...#FlexrayController]

	#FlexrayNodeParameters: {
		// Controls the transition to halt state due to clock
		// synchronization errors. (values 0, 1)
		pAllowHaltDueToClock?: int & >=0 & <=1

		// Required number of consecutive even / odd cycle pairs for
		// normal passive to normal active (range 0 - 31)
		pAllowPassiveToActive?: int & >=0 & <=31

		// Channel(s) to which the controller is connected
		pChannels?: "A" | "B" | "AB" | "None"

		// Cluster drift damping factor for rate correction in microticks
		// (range 0 - 10)
		pClusterDriftDamping?: int & >=0 & <=10

		// Allowed deviation for startup frames during integration in
		// microticks (range 29 - 2743)
		pdAcceptedStartupRange?: int & >=29 & <=2743

		// Duration of listen phase in microticks (range 1926 - 2567692)
		pdListenTimeout?: int & >=1926 & <=2567692

		// Slot ID of the key slot (range 0 - 1023; value 0 means that
		// there is no key slot)
		pKeySlotId?: int & >=0 & <=1023

		// Shall the node enter key slot only mode after startup. (values
		// 0, 1) (AUTOSAR pSingleSlotEnabled)
		pKeySlotOnlyEnabled?: int & >=0 & <=1

		// Key slot is used for startup (values 0, 1)
		pKeySlotUsedForStartup?: int & >=0 & <=1

		// Key slot is used for sync (values 0, 1)
		pKeySlotUsedForSync?: int & >=0 & <=1

		// Last mini slot which can be transmitted (range 0 - 7988)
		pLatestTx?: int & >=0 & <=7988

		// Initial startup offset for frame reference point on channel A
		// (range 2 - 68 macroticks)
		pMacroInitialOffsetA?: int & >=2 & <=68

		// Initial startup offset for frame reference point on channel B
		// (range 2 - 68 macroticks)
		pMacroInitialOffsetB?: int & >=2 & <=68

		// Offset between secondary time reference and MT boundary (range
		// 0 - 239 microticks)
		pMicroInitialOffsetA?: int & >=0 & <=239

		// Offset between secondary time reference and MT boundary (range
		// 0 - 239 microticks)
		pMicroInitialOffsetB?: int & >=0 & <=239

		// Nominal number of microticks in the communication cycle (range
		// 960 - 1280000)
		pMicroPerCycle?: int & >=960 & <=1280000

		// Maximum permissible offset correction value (range 15 - 16082
		// microticks)
		pOffsetCorrectionOut?: int & >=15 & <=16082

		// Start of the offset correction phase within the NIT, (7 - 15999
		// macroticks)
		pOffsetCorrectionStart?: int & >=7 & <=15999

		// Maximum permissible rate correction value (range 3 - 3846
		// microticks)
		pRateCorrectionOut?: int & >=3 & <=3846

		// Channel used by the node to send a wakeup pattern
		pWakeupChannel?: "A" | "B"

		// Number of repetitions of the wakeup symbol (range 0 - 63, value
		// 0 or 1 prevents sending of WUP)
		pWakeupPattern?: int & >=0 & <=63

		// Duration of a FlexRay microtick
		pdMicrotick?: "12.5ns" | "25ns" | "50ns"

		// Number of samples per microtick (values 1, 2)
		pSamplesPerMicrotick?: int & >=1 & <=2
		...
	}

	#FlexrayTxBufferConfigurations: [...{
		// Channel(s)
		channels?: "A" | "B" | "AB" | "None"

		// The slot Id of frame
		slotId?: int & >=0 & <=65535

		// Base offset for cycle multiplexing (values 0 - 63)
		offset?: int & >=0 & <=63

		// Repetition for cycle multiplexing (values 1, 2, 4, 8, 16, 32,
		// 64)
		repetition?: int & >=0 & <=64

		// Set the PPindicator
		PPindicator?: bool

		// Header CRC, 11 bits
		headerCrc?: int

		// SingleShot or Continuous transmission mode
		transmissionMode?: "SingleShot" | "Continuous"
		...
	}]

	// Configures the properties of the SIL Kit Logging Service
	#Logging: close({
		// Enables receiving of remote log messages from other
		// participants
		LogFromRemotes?: bool
		FlushLevel?:     "Critical" | "Error" | "Warn" | "Info" | "Debug" | "Trace" | "Off"
		Sinks!: [...close({
			Type!:  "Remote" | "File" | "Stdout"
			Level?: "Critical" | "Error" | "Warn" | "Info" | "Debug" | "Trace" | "Off"

			// Log name; Results in the following filename:
			// <LogName>_%y-%m-%dT%h-%m-%s.txt
			LogName?: string
		})]
	})

	// Name of the endpoint
	#Name: string

	// Name of the network. Optional; Defaults to the endpoint name
	#Network: string

	#Replay: {
		// Name of a trace source used as a simulation message source for
		// this controller
		UseTraceSource?: string

		// Filter messages to use from the trace source by their
		// direction. May be Send, Receive or Both
		Direction?: "Send" | "Receive" | "Both"
		MdfChannel?: {
			// Name of an MDF channel in the trace source
			ChannelName?: string

			// Name of an MDF channel's source information object
			ChannelSource?: string

			// Path of an MDF channel's source information object
			ChannelPath?: string

			// Name of an MDF channel group
			GroupName?: string

			// Name of an MDF channel group's source information object
			GroupSource?: string

			// Path of an MDF channel group's source information object
			GroupPath?: string
			...
		}
		...
	}

	// Name of the RPC function called by RpcClients on RpcServers
	#RpcFunctionName: string

	// Name of the communication channel between DataPublisher and
	// DataSubscribers
	#Topic: string

	// Names of trace sinks to use
	#UseTraceSinks: [...]
}

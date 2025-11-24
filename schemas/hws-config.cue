// Hardware Sentry configuration file
package mypackage

#Hws_config: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/hws-config.json")
	close({
		collectPeriod?: #duration

		// Disables Hardware Sentry's alerts for all the monitored hosts
		// (Default: false).
		disableAlerts?: bool

		// Sets the cycle that Hardware Sentry uses to perform discoveries
		// and detect new components in your monitored environment. By
		// default, Hardware Sentry runs a discovery after 30 collects.
		discoveryCycle?: int

		// Sets Hardware Sentry's internal Exporter configuration.
		exporter?: {
			// Overrides Hardware Sentry's internal OTLP Exporter
			// configuration.
			otlp?: null | {
				// Sets Hardware Sentry's OTLP Exporter headers, such as the
				// `Authorization` header used to authenticate the Exporter with
				// the OTLP gRPC Receiver.
				headers?: {
					...
				}

				// Sets Hardware Sentry's OTLP Exporter trusted certificates file
				// (Default: security/otel.crt).
				trustedCertificatesFile?: string

				// Configures the OTLP Receiver endpoint (Default:
				// https://localhost:4317).
				endpoint?: string
				...
			}
			...
		}
		extraLabels?: #keyValuePairVariables

		// Adds additional static metrics to be exposed by Hardware
		// Sentry.
		extraMetrics?: {
			{[=~".*"]: number}
			...
		}
		hardwareProblemTemplate?: #hardwareProblemTemplate

		// Configures the hosts to monitor.
		hosts?: [...matchN(1, [{
			host!: _
			...
		}, {
			hostGroup!: _
			...
		}]) & {
			collectPeriod?: #duration

			// Disables Hardware Sentry's alerts for the monitored host
			// (Default: false).
			disableAlerts?: bool

			// Sets the cycle that Hardware Sentry uses to perform discoveries
			// and detect new components for the specific host. By default,
			// Hardware Sentry runs a discovery after 30 collects.
			discoveryCycle?: int

			// Sets the Connector(s) that must be excluded from the automatic
			// detection.
			excludedConnectors?: [...string]
			extraLabels?:             #keyValuePairVariables
			hardwareProblemTemplate?: #hardwareProblemTemplate

			// Configures a new host to be monitored.
			host?: {
				// Configures the hostname of the host to be monitored.
				hostname!: string

				// Configures the identifier of the host to be monitored
				// (Optional). By default, the host identifier is the hostname
				// property value.
				id?:   string
				type!: #hostType
				...
			}

			// Configures several hosts which share the same characteristics.
			hostGroup?: {
				// Configures the hostnames of the hosts to be monitored.
				hostnames!: matchN(1, [[...string], {
					{[=~"^[A-Za-z0-9.\\-_:]+$"]: {
						extraLabels?: #keyValuePairVariables
						...
					}}
					...
				}])
				type!: #hostType
				...
			}

			// Configures the HTTP protocol to access the host.
			http?: {
				// Enables HTTPS to access the host (Default: true).
				https?: bool

				// Sets the password used to establish the connection with the
				// host through the HTTP protocol.
				password?: string

				// Sets the HTTPS port number used to perform HTTP requests
				// (Default: 443).
				port?:    int
				timeout?: #duration

				// Sets the username used to establish the connection with the
				// host through the HTTP protocol.
				username?: string
				...
			}

			// Configures the IPMI protocol to access the host.
			ipmi?: {
				// Sets the password used to establish the connection with the
				// host through the IPMI protocol.
				password?: string
				timeout?:  #duration

				// Sets the username used to establish the connection with the
				// host through the IPMI protocol.
				username?: string
				...
			}
			loggerLevel?: #loggerLevel

			// Sets how long until the engine's discovery and collect
			// operations time out.
			operationTimeout?: int

			// Configures the OS Command protocol to access the host.
			osCommand?: {
				// Sets the sudo command to be used for the host to be monitored
				// (Default: sudo).
				sudoCommand?: string
				timeout?:     #duration

				// Sets if sudo needs to be used for the local OS Command
				// (Default: false).
				useSudo?: bool

				// Sets the list of commands for which sudo is required.
				useSudoCommands?: [...string]
				...
			}
			outputDirectory?: #outputDirectory

			// Sets the Connector(s) to use to monitor the host. No automatic
			// detection will be performed.
			selectedConnectors?: [...string]
			sequential?: #sequential

			// Configures the SNMP protocol to access the host.
			snmp?: {
				// Sets the SNMP Community string to use to perform SNMP v1
				// queries (Default: public).
				community?: string

				// SNMP v3 only - Sets the password to use for performing the SNMP
				// query.
				password?: string

				// Sets the SNMP port number used to perform SNMP queries
				// (Default: 161).
				port?: int

				// SNMP v3 only - Sets the type of encryption protocol.
				privacy?: "none" | "aes" | "des"

				// SNMP v3 only - Sets the password associated to the privacy
				// protocol.
				privacyPassword?: string
				timeout?:         #duration

				// SNMP v3 only - Sets the username to use for performing the SNMP
				// query.
				username?: string

				// Sets the version of the SNMP protocol (Default: v1).
				version?: "v1" | "v2c" | "v3-no-auth" | "v3-md5" | "v3-sha"
				...
			}

			// Configures the SSH protocol to access the host.
			ssh?: {
				// Sets the password to use for performing the SSH query.
				password?: string

				// Sets the private Key File to use to establish the connection to
				// the host through the SSH protocol.
				privateKey?: string

				// Sets the sudo command to be used.
				sudoCommand?: string
				timeout?:     #duration

				// Sets if sudo needs to be used for the SSH Command (Default:
				// false).
				useSudo?: bool

				// Sets the list of commands for which sudo is required.
				useSudoCommands?: [...string]

				// Sets the username to use for performing the SSH query.
				username?: string
				...
			}

			// Configures the WBEM protocol to access the host.
			wbem?: {
				namespace?: #namespace

				// Sets the password used to establish the connection with the
				// host through the WBEM protocol.
				password?: string

				// Sets the HTTPS port number used to perform WBEM queries
				// (Default: 5989 for HTTPS or 5988 for HTTP).
				port?:     int
				protocol?: #transportProtocols
				timeout?:  #duration

				// Sets the username used to establish the connection with the
				// host through the WBEM protocol.
				username?: string
				...
			}

			// Configures the WinRM protocol to access the host.
			winrm?: {
				// Sets an ordered list of authentication schemes (Default:
				// ["ntlm"]).
				authentications?: [..."ntlm" | "kerberos"]
				namespace?: #namespace

				// Sets the password used to establish the connection with the
				// host through the WinRM protocol.
				password?: string

				// Sets the port number used to perform WQL queries and commands
				// (Default: 5985 for HTTP or 5986 for HTTPS).
				port?:     int
				protocol?: #transportProtocols
				timeout?:  #duration

				// Sets the username used to establish the connection with the
				// host through the WinRM protocol.
				username?: string
				...
			}

			// Configures the WMI protocol to access the host.
			wmi?: {
				namespace?: #namespace

				// Sets the password used to establish the connection with the
				// host through the WMI protocol.
				password?: string
				timeout?:  #duration

				// Sets the username used to establish the connection with the
				// host through the WMI protocol.
				username?: string
				...
			}
			...
		}]

		// Sets the number of jobs that Hardware Sentry can run
		// simultaneously (Default: 20).
		jobPoolSize?: int
		loggerLevel?: #loggerLevel

		// Customizes the OpenTelemetry Collector sub-process.
		otelCollector?: {
			// Overrides the OpenTelemetry Collector command line.
			commandLine?: [...string]
			environment?: #keyValuePairVariables

			// Configures where to print the OpenTelemetry Collector's output
			// (Default: log).
			output?: "log" | "console" | "silent"

			// Configures the working directory of the OpenTelemetry
			// Collector.
			workingDir?: string

			// Disables the OpenTelemetry Collector (Default: false).
			disabled?: bool
			...
		}
		outputDirectory?: #outputDirectory

		// Displays the configured hostname in the Host Resource
		// `host.name` attribute instead of the resolved FQDN (Default:
		// false).
		resolveHostnameToFqdn?: bool
		sequential?:            #sequential
	})

	#duration: matchN(1, [int, =~"^[0-9]+\\s*[years|yrs|y|weeks|wks|w|days|d|hours|hrs|h|minutes|mins|m!seconds|secs|s|milliseconds|ms]*$"])

	#hardwareProblemTemplate: string

	#hostType: matchN(>=1, [=~"^lin|^lnx$|^win|^ms.*win|^microsoft.*w|^oob$|^out|^vmware|^mgmt|^management|^esx|^blade|^net|^switch|^sto|^san|vms|tru64|osf|hp.*ux|aix|rs6000|^sun|^ora|sol", "win" | "linux" | "network" | "oob" | "storage" | "aix" | "hpux" | "solaris" | "tru64" | "vmx"])

	#keyValuePairVariables: {
		{[=~".*"]: bool | number | string}
		...
	}

	#loggerLevel: "all" | "trace" | "debug" | "info" | "warn" | "error" | "fatal" | "off"

	// Forces a specific namespace for connectors that perform
	// namespace auto-detection (Advanced).
	#namespace: string

	#outputDirectory: string

	#sequential: bool

	#transportProtocols: "http" | "https"
}

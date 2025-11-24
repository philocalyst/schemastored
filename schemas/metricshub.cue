package mypackage

import "list"

#Metricshub: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/metricshub.json")

	// Job Pool Size
	jobPoolSize?: int
	loggerLevel?: #loggerLevel

	// Output directory
	outputDirectory?: string
	collectPeriod?:   #collectPeriod
	discoveryCycle?:  #discoveryCycle

	// Alerting System Configuration
	alertingSystemConfig?: {
		// If true, disables the alerting system
		disable?: bool

		// Problem alerts template
		problemTemplate?: string
		...
	}
	enableSelfMonitoring?:  #enableSelfMonitoring
	sequential?:            #sequential
	resolveHostnameToFqdn?: #resolveHostnameToFqdn
	jobTimeout?:            #jobTimeout

	// Customizes the OpenTelemetry Collector sub-process.
	otelCollector?: {
		// Overrides the OpenTelemetry Collector command line.
		commandLine?: [...string]

		// Configures the OpenTelemetry Collector environment variables.
		environment?: {
			...
		}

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

	// Internal OpenTelemetry SDK configuration
	otel?: {
		// Property used to configure the transport protocol to use on
		// OTLP log requests
		"otel.exporter.otlp.logs.protocol"?: "grpc" | "http/protobuf"

		// Property used to configure the transport protocol to use on
		// OTLP metric requests
		"otel.exporter.otlp.metrics.protocol"?: "grpc" | "http/protobuf"

		// Property used to configure the OTLP logs endpoint to connect
		// to. Must be a URL with a scheme of either http or https based
		// on the use of TLS
		"otel.exporter.otlp.logs.endpoint"?: string

		// Property used to configure the OTLP traces, metrics, and logs
		// endpoint to connect to
		"otel.exporter.otlp.endpoint"?: string

		// Property used to configure the path to the file containing
		// trusted certificates
		"otel.exporter.otlp.certificate"?: string

		// Property used to configure the OTLP metrics endpoint to connect
		// to
		"otel.exporter.otlp.metrics.endpoint"?: string

		// Property used to configure the path to the file containing
		// trusted certificates to use when verifying an OTLP metric
		// server's TLS credentials
		"otel.exporter.otlp.metrics.certificate"?: string

		// The transport protocol to use on OTLP trace, metric, and log
		// requests
		"otel.exporter.otlp.protocol"?: "grpc" | "http/protobuf"

		// Property used to configure the path to the file containing
		// trusted certificates to use when verifying an OTLP log
		// server's TLS credentials
		"otel.exporter.otlp.logs.certificate"?: string

		// Property used to configure the OpenTelemetry exporter for logs
		"otel.logs.exporter"?: string

		// Property used to configure the OpenTelemetry exporter for
		// metrics
		"otel.metrics.exporter"?: "otlp"
		{[!~"^(otel\\.exporter\\.otlp\\.logs\\.protocol|otel\\.exporter\\.otlp\\.metrics\\.protocol|otel\\.exporter\\.otlp\\.logs\\.endpoint|otel\\.exporter\\.otlp\\.endpoint|otel\\.exporter\\.otlp\\.certificate|otel\\.exporter\\.otlp\\.metrics\\.endpoint|otel\\.exporter\\.otlp\\.metrics\\.certificate|otel\\.exporter\\.otlp\\.protocol|otel\\.exporter\\.otlp\\.logs\\.certificate|otel\\.logs\\.exporter|otel\\.metrics\\.exporter)$"]: string}
	}

	// Top level attributes
	attributes?: [string]: number | string

	// Top level metrics
	metrics?: [string]: number | string
	resources?: #resources

	// Contains Resource Groups
	resourceGroups?: [string]: {
		loggerLevel?: #loggerLevel

		// Output directory
		outputDirectory?: string
		collectPeriod?:   #collectPeriod
		discoveryCycle?:  #discoveryCycle

		// Alerting System Configuration
		alertingSystemConfig?: {
			// If true, disables the alerting system
			disable?: bool

			// Problem alerts template
			problemTemplate?: string
			...
		}
		enableSelfMonitoring?:  #enableSelfMonitoring
		sequential?:            #sequential
		resolveHostnameToFqdn?: #resolveHostnameToFqdn
		jobTimeout?:            #jobTimeout

		// Resource group attributes
		attributes?: [string]: number | string | [...]

		// Resource group metrics
		metrics?: [string]: number | string
		resources?:           #resources
		stateSetCompression?: #stateSetCompression
		monitorFilters?:      #monitorFilters
		...
	}

	// MetricsHub License
	license?: {
		// The name of the product the license is for.
		product?: string

		// The name of the organization the license is for.
		organization?: string

		// The expiration date of the license in the format yyyy-MM-dd.
		expiresOn?: string

		// The maximum number of resources the license covers.
		resources?: int

		// The license key
		key?: string
		...
	}
	stateSetCompression?: #stateSetCompression

	// The path of the custom connectors directory, connectors will
	// also be loaded from the default directory.
	patchDirectory?: string
	monitorFilters?: #monitorFilters

	#collectPeriod: #duration

	#computes: [...matchN(1, [{
		type?: "add" | "divide" | "multiply" | "subtract"

		// Column Computed
		column?: int

		// Number Value
		value?: number | string
		...
	}, {
		type?: "and" | "prepend" | "append"

		// Column Computed
		column?: int

		// String Value
		value?: string
		...
	}, {
		type?: "arrayTranslate"

		// Column Computed
		column?: int

		// Translation Table Name
		translationTable?: string

		// Array Separator
		arraySeparator?: string

		// Result Separator
		resultSeparator?: string
		...
	}, {
		type?: "awk"

		// Awk Script Name
		script?: string

		// Exclude Lines Matching
		exclude?: string

		// Keep Lines Matching
		keep?: string

		// Column Separator
		separators?: string

		// Column Computed
		selectColumns?: string
		...
	}, {
		type?: "convert"

		// Column Computed
		column?:     int
		conversion?: "hex2Dec" | "array2SimpleStatus"
		...
	}, {
		type?: "duplicateColumn"

		// Column Computed
		column?: int
		...
	}, {
		type?: "excludeOnlyMatchingLines" | "keepOnlyMatchingLines"

		// Column Computed
		column?: int

		// Regular Expression To Match
		regExp?: string

		// Value List To Match
		valueList?: string
		...
	}, {
		type?: "extract"

		// Column Computed
		column?: int

		// Subcolumn Extracted
		subColumn?: int

		// Subcolumn Separators
		subSeparators?: string
		...
	}, {
		type?: "extractPropertyFromWbemPath"

		// Column Computed
		column?: int

		// Property Extracted
		property?: string
		...
	}, {
		type?: "json2Csv"

		// JSON Entry Key
		entryKey?: string

		// Properties To Capture
		properties?: string

		// Column Separator
		separator?: string
		...
	}, {
		type?: "perBitTranslation"

		// Column Computed
		column?: int

		// List Of Bits
		bitList?: string

		// Translation Table Name
		translationTable?: string
		...
	}, {
		type?: "replace"

		// Column Computed
		column?: int

		// Value Replaced
		existingValue?: string

		// New Value
		newValue?: string
		...
	}, {
		type?: "substring"

		// Column Computed
		column?: int

		// Starting Character Index
		start?: string

		// Substring Length
		length?: string
		...
	}, {
		type?: "translate"

		// Column Computed
		column?: int
		translationTable?: matchN(1, [string, {
			[string]: number | string
		}])
		...
	}, {
		type?: "xml2Csv"

		// XML Record Tag
		recordTag?: string

		// Properties To Capture
		properties?: string
		...
	}])]

	// Sets the cycle that MetricsHub uses to perform discoveries and
	// detect new components in your monitored environment. By
	// default, MetricsHub runs a discovery after 30 collects.
	#discoveryCycle: int

	#duration: matchN(1, [int, =~"^[0-9]+\\s*[years|yrs|y|weeks|wks|w|days|d|hours|hrs|h|minutes|mins|m!seconds|secs|s|milliseconds|ms]*$"])

	// Enables or disables self monitoring signals. E.g. job duration
	// metrics.
	#enableSelfMonitoring: bool

	// Execute For Each Entry
	#executeForEachEntryOf: {
		source?: string
		concatMethod?: matchN(1, ["list" | "json_array" | "json_array_extended", {
			concatStart?: string
			concatEnd?:   string
			...
		}])
		...
	}

	// The hostname to which the query is sent.
	#hostname: string | [...]

	// HTTP Method
	#httpMethod: "get" | "post" | "delete" | "put"

	#jobTimeout: #duration

	// Logger Level (Default: error)
	#loggerLevel: "all" | "trace" | "debug" | "info" | "warn" | "error" | "fatal" | "off"

	// Monitor inclusion or exclusion in data collection. This
	// parameter accepts '+<monitor_name>' for inclusion and
	// '!<monitor_name>' for exclusion.
	#monitorFilters: list.UniqueItems() & [...=~"^[+!]?[a-zA-Z0-9_.-]+$"] & [_, ...]

	// Forces a specific namespace for connectors that perform
	// namespace auto-detection (Advanced).
	#namespace: string

	// Resolve hostnames to FQDN (Default: false).
	#resolveHostnameToFqdn: bool

	// Contains Resources
	#resources: [string]: {
		loggerLevel?: #loggerLevel

		// Output directory
		outputDirectory?: string
		collectPeriod?:   #collectPeriod
		discoveryCycle?:  #discoveryCycle

		// Alerting System Configuration
		alertingSystemConfig?: {
			// If true, disables the alerting system
			disable?: bool

			// Problem alerts template
			problemTemplate?: string
			...
		}
		enableSelfMonitoring?:  #enableSelfMonitoring
		sequential?:            #sequential
		resolveHostnameToFqdn?: #resolveHostnameToFqdn
		jobTimeout?:            #jobTimeout

		// Resource attributes
		attributes?: [string]: number | string | [...]

		// Resource metrics
		metrics?: [string]: number | string

		// Protocols Used
		protocols?: {
			// Configures the HTTP protocol to access the host.
			http?: {
				// Sets the username used to establish the connection with the
				// host through the HTTP protocol.
				username?: string

				// Sets the password used to establish the connection with the
				// host through the HTTP protocol.
				password?: string
				timeout?:  #duration

				// Enables HTTPS to access the host (Default: true).
				https?: bool

				// Sets the HTTPS port number used to perform HTTP requests
				// (Default: 443).
				port?:     number
				hostname?: #hostname
				...
			}

			// Configures the IPMI protocol to access the host.
			ipmi?: {
				// Sets the username used to establish the connection with the
				// host through the IPMI protocol.
				username?: string

				// Sets the username used to establish the connection with the
				// host through the IPMI protocol.
				password?: string
				timeout?:  #duration

				// BMC Key used to establish the connection with the host through
				// the IPMI protocol.
				bmcKey?: string

				// Skip Authentication
				skipAuth?: bool
				hostname?: #hostname
				...
			}

			// Configures the OS Command protocol to access the host.
			osCommand?: {
				timeout?: #duration

				// Sets if sudo needs to be used for the local OS Command
				// (Default: false).
				useSudo?: bool

				// Sets the list of commands for which sudo is required.
				useSudoCommands?: [...string]

				// Sets the sudo command to be used for the host to be monitored
				// (Default: sudo).
				sudoCommand?: string
				hostname?:    #hostname
				...
			}

			// Configures the Ping protocol to access the host.
			ping?: {
				hostname?: #hostname
				timeout?:  #duration
				...
			}

			// Configures the SNMP protocol to access the host.
			snmp?: {
				// Sets the version of the SNMP protocol (Default: v1).
				version?: "v1" | "v2c"

				// Sets the SNMP Community string to use to perform queries
				// (Default: public).
				community?: string
				timeout?:   #duration

				// Sets the SNMP port number used to perform SNMP queries
				// (Default: 161).
				port?:           number
				hostname?:       #hostname
				retryIntervals?: #retryIntervals
				...
			}

			// Configures the SNMPv3 protocol to access the host.
			snmpv3?: {
				// Sets the username to use for performing the SNMPv3 query.
				username?: string

				// Sets the password to use for performing the SNMPv3 query.
				password?: string

				// Sets the privacy password to use for performing the SNMPv3
				// query.
				privacyPassword?: string
				timeout?:         #duration

				// Sets the SNMP port number used to perform SNMP queries
				// (Default: 161).
				port?: number

				// Sets the context name.
				contextName?: string

				// Sets the SNMPv3 authentication type. (MD5, SHA, SHA256, SHA512,
				// SHA384, SHA224 or NO_AUTH).
				authType?: "NO_AUTH" | "MD5" | "SHA" | "SHA256" | "SHA512" | "SHA224" | "SHA384"

				// Sets the SNMPv3 encryption type. (AES, DES or none).
				privacy?:        "DES" | "AES" | "none"
				retryIntervals?: #retryIntervals
				hostname?:       #hostname
				...
			}

			// Configures the SSH protocol to access the host.
			ssh?: {
				// Sets the username to use for performing the SSH query.
				username?: string

				// Sets the password to use for performing the SSH query.
				password?: string
				timeout?:  #duration

				// Sets the sudo command to be used.
				sudoCommand?: string

				// Sets if sudo needs to be used for the SSH Command (Default:
				// false).
				useSudo?: bool

				// Sets the list of commands for which sudo is required.
				useSudoCommands?: [...string]

				// Sets the private Key File to use to establish the connection to
				// the host through the SSH protocol.
				privateKey?: string
				hostname?:   #hostname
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
				hostname?: #hostname
				...
			}

			// Configures the WinRM protocol to access the host.
			winrm?: {
				namespace?: #namespace

				// Sets the password used to establish the connection with the
				// host through the WinRM protocol.
				password?: string

				// Sets the HTTPS port number used to perform WinRM queries
				// (Default: 5989 for HTTPS or 5988 for HTTP).
				port?:     int
				protocol?: #transportProtocols
				timeout?:  #duration

				// Sets the username used to establish the connection with the
				// host through the WinRM protocol.
				username?: string

				// Authentication Type
				authentications?: [..."ntlm" | "kerberos"]
				hostname?: #hostname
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
				hostname?: #hostname
				...
			}

			// Configuration for JDBC connection.
			jdbc?: {
				hostname?: #hostname
				timeout?:  #duration

				// Name used to authenticate against the database.
				username?: string

				// Password used to authenticate against the database.
				password?: string

				// The JDBC connection URL to access the database.
				url?: string

				// The type of database (e.g., postgresql, oracle, mssql,
				// informix, h2, mysql).
				type?: string

				// The port number used to connect to the database.
				port?: int & >=1 & <=65535

				// The name of the database instance to connect to on the server.
				database?: string
				...
			}
			...
		}

		// Custom connector configurations keyed by their ID including
		// variables (Advanced).
		additionalConnectors?: close({
			{[=~"^[a-zA-Z0-9_.-]+$"]: close({
				// Specifies the connector ID to use. Defaults to the key name if
				// not specified.
				uses?: string

				// Key-value pairs for connector-specific variables.
				variables?: [string]: string

				// Set to false for auto-detection only, defaults to true if not
				// specified.
				force?: bool
			})
			}
		})

		// Sets the Connector(s) to use or exclude, as well as connector
		// tags to be matched.
		connectors?: [...string]

		// Monitor Identity Properties
		monitors?: [string]: {
			// Discovery Monitor
			discovery?: {
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// ID
						id?: string

						// Display Name
						name?: string
						{[!~"^(id|name)$"]: string}
					}

					// Discovery Metrics
					metrics?: string
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}

			// Collect Monitor
			collect?: {
				sources?: #sources
				keys?: [...string]

				// Collect Instance Type
				type?: "monoInstance" | "multiInstance"

				// Collect Mapping
				mapping?: {
					source?: string

					// Collect Attributes
					attributes?: {
						// ID
						id?: string
						{[!~"^(id)$"]: string}
					}

					// Collect Metrics
					metrics?: [string]: string
					legacyTextParameters?: {
						StatusInformation?: string
						...
					}
					...
				}
				...
			}

			// Discovery Monitor
			simple?: {
				sources?: #sources

				// Discovery Mapping
				mapping?: {
					source?: string

					// Discovery Attributes
					attributes?: {
						// ID
						id?: string

						// Display Name
						name?: string
						{[!~"^(id|name)$"]: string}
					}

					// Discovery Metrics
					metrics?: [string]: string
					conditionalCollection?: {
						...
					}
					...
				}
				...
			}
			...
		}
		stateSetCompression?: #stateSetCompression
		monitorFilters?:      #monitorFilters
		...
	}

	// Result Content Expected
	#resultContent: "http_status" | "header" | "body" | "all"

	// An array of retry intervals (in milliseconds) between request
	// retries.
	#retryIntervals: [...int & >=0] & [_, ...]

	// Sequential mode. This forces all network calls to be ordered in
	// a sequential order.
	#sequential: bool

	// Contains Sources
	#sources: [string]: matchN(1, [{
		type?:                  "http"
		forceSerialization?:    bool
		computes?:              #computes
		executeForEachEntryOf?: #executeForEachEntryOf
		method?:                #httpMethod

		// HTTP Url
		url?: string

		// HTTP Path
		path?: string

		// HTTP Header
		header?: string

		// HTTP Body
		body?: string

		// HTTP Authentication Token
		authenticationToken?: string
		resultContent?:       #resultContent
		...
	}, {
		type?:               "ipmi"
		forceSerialization?: bool
		computes?:           #computes
		...
	}, {
		type?:                  "osCommand"
		forceSerialization?:    bool
		computes?:              #computes
		executeForEachEntryOf?: #executeForEachEntryOf

		// Command Line
		commandLine?: string

		// OS Command Timeout
		timeout?: number | string

		// Command Executed On Local Agent
		executeLocally?: bool

		// Exclude Lines Matching
		exclude?: string

		// Keep Lines Matching
		keep?: string

		// Begin At Line Number
		beginAtLineNumber?: int

		// End At Line Number
		endAtLineNumber?: int

		// Column Separator
		separator?: string

		// Columns Selected
		selectColumns?: string
		...
	}, {
		type?: "copy"

		// Source Copied
		from?:     string
		computes?: #computes
		...
	}, {
		type?: "static"

		// Source Value
		value?:    string
		computes?: #computes
		...
	}, {
		type?:                  "snmpGet"
		forceSerialization?:    bool
		computes?:              #computes
		executeForEachEntryOf?: #executeForEachEntryOf

		// OID Queried
		oid?: string
		...
	}, {
		type?:                  "snmpTable"
		forceSerialization?:    bool
		computes?:              #computes
		executeForEachEntryOf?: #executeForEachEntryOf

		// OID Queried
		oid?: string

		// Columns Selected
		selectColumns?: string
		...
	}, {
		type?:               "tableJoin"
		forceSerialization?: bool
		computes?:           #computes

		// Left Table
		leftTable?: string

		// Right Table
		rightTable?: string

		// Left Key Column
		leftKeyColumn?: int

		// Right Key Column
		rightKeyColumn?: int

		// Line Used If No Matches From Right Table
		defaultRightLine?: string

		// Is WBEM Identifier
		isWbemKey?: bool
		...
	}, {
		type?:               "tableUnion"
		forceSerialization?: bool
		computes?:           #computes

		// Tables To Be Concatenated
		tables?: [...string]
		...
	}, {
		type?:                  "wbem"
		forceSerialization?:    bool
		computes?:              #computes
		executeForEachEntryOf?: #executeForEachEntryOf

		// WBEM Query
		query?: string

		// WBEM Namespace
		namespace?: string
		...
	}, {
		type?:                  "wmi"
		forceSerialization?:    bool
		computes?:              #computes
		executeForEachEntryOf?: #executeForEachEntryOf

		// WMI Query
		query?: string

		// WMI Namespace
		namespace?: string
		...
	}, {
		type?:                  "internalDbQuery"
		forceSerialization?:    bool
		executeForEachEntryOf?: #executeForEachEntryOf

		// The list of tables to be used in the internal database query
		// (SQL)
		tables?: [...{
			// Source to be used as a table
			source?: string

			// Alias for the table
			alias?: string

			// SQL table columns
			columns?: [...{
				// Column name
				name?: string

				// SQL column type
				type?: string

				// Column number in the source
				number?: int
				...
			}]
			...
		}]
		computes?: #computes

		// Internal database SQL Query
		query?: string
		...
	}, {
		type?:               "sql"
		forceSerialization?: bool
		computes?:           #computes

		// SQL Query
		query?: string
		...
	}])

	// Represents the possible compression methods for the state set
	// metrics.
	#stateSetCompression: "none" | "suppressZeros"

	#transportProtocols: "http" | "https"
	...
}

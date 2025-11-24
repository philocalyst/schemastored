// Specmatic Configuration
//
// Configuration file for Specmatic, a contract-driven testing
// tool
// https://specmatic.io/documentation/
package mypackage

#Specmatic: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/specmatic.json")
	close({
		// Configuration version for Specmatic
		version!: "VERSION_2"

		// Array of contract configurations
		contracts!: [...#ContractConfig]
		auth?:     #Auth
		pipeline?: #Pipeline

		// Environment-specific configurations
		environments?: [string]: #Environment

		// Custom hooks configuration
		hooks?: [string]: string
		repository?:     #RepositoryInfo
		report?:         #ReportConfigurationDetails
		security?:       #SecurityConfiguration
		test?:           #TestConfiguration
		stub?:           #StubConfiguration
		virtualService?: #VirtualServiceConfiguration

		// List of example file paths
		examples?: [...string]
		workflow?: #WorkflowConfiguration

		// Whether to ignore inline examples in specifications
		ignoreInlineExamples?: null | bool

		// Path to additional example parameters file
		additionalExampleParamsFilePath?: null | string
		attributeSelectionPattern?:       #AttributeSelectionPattern

		// Whether all patterns are mandatory
		allPatternsMandatory?: null | bool

		// Default values for patterns
		defaultPatternValues?: {
			...
		}
	})

	// API coverage report configuration
	#APICoverage: close({
		OpenAPI?: #APICoverageConfiguration
	})

	// OpenAPI coverage configuration
	#APICoverageConfiguration: close({
		successCriteria?: #SuccessCriteria

		// List of endpoints to exclude from coverage
		excludedEndpoints?: null | [...string]
	})

	// Pattern for selecting attributes in API responses
	#AttributeSelectionPattern: close({
		// Default fields to include
		default_fields?: null | [...string]

		// Query parameter key for field selection
		query_param_key?: null | string
	})

	// Authentication configuration
	#Auth: close({
		// Path to file containing bearer token
		"bearer-file"?: string

		// Environment variable name containing bearer token
		"bearer-environment-variable"?: null | string
	})

	// ContractConfig
	//
	// Defines a contract source and its provides/consumes
	// configuration.
	#ContractConfig: close({
		// Git contract source details.
		git?: close({
			// URL of the git repository.
			url?: null | string

			// Branch name in the git repository.
			branch?: null | string
		})

		// Filesystem contract source details.
		filesystem?: close({
			// Directory path for contract files.
			directory?: string
		})

		// List of specs provided for testing. Each entry can be a string
		// or an object.
		provides?: [...matchN(1, [string, close({
			// List of spec file paths.
			specs!: [...string]

			// Host for the test base URL.
			host?: string

			// Port for the test base URL.
			port?: int

			// Resiliency test configuration.
			resiliencyTests?: close({
				// Resiliency test suite to enable.
				enable?: "all" | "positiveOnly" | "none"
			})
		})])]

		// List of specs consumed for stubbing. Each entry can be a string
		// or an object.
		consumes?: [...matchN(1, [string, close({
			// List of spec file paths.
			specs!: [...string]

			// Full base URL for the stub.
			baseUrl?: string

			// Host for the stub base URL.
			host?: string

			// Port for the stub base URL.
			port?: int

			// Base path for the stub base URL.
			basePath?: string
		})])]
	})

	// Environment-specific configuration
	#Environment: close({
		// Base URLs for different services
		baseurls?: null | {
			[string]: string
		}

		// Environment variables
		variables?: null | {
			[string]: string
		}
	})

	// OpenAPI security configuration
	#OpenAPISecurityConfiguration: close({
		// Security scheme configurations
		securitySchemes?: [string]: #SecuritySchemeConfiguration
	})

	// Azure DevOps pipeline configuration
	#Pipeline: close({
		// Pipeline provider type
		provider?: "azure"

		// Azure DevOps organization name
		organization?: string

		// Azure DevOps project name
		project?: string

		// Pipeline definition ID
		definitionId?: int
	})

	// Report generation configuration
	#ReportConfigurationDetails: close({
		// List of report formatters
		formatters?: null | [...#ReportFormatterDetails]
		types?: #ReportTypes
	})

	// Configuration for a specific report formatter
	#ReportFormatterDetails: close({
		// Type of report formatter
		type?: "text" | "html" | "ctrf"

		// Layout style for the report
		layout?: "table"

		// Whether to generate a lite version of the report
		lite?: null | bool

		// Title for the report
		title?: null | string

		// Path to logo image for the report
		logo?: null | string

		// Alt text for the logo
		logoAltText?: null | string

		// Heading for the report
		heading?: null | string

		// Directory to output the report
		outputDirectory?: null | string
	})

	// Configuration for different report types
	#ReportTypes: close({
		APICoverage?: #APICoverage
	})

	// Repository information
	#RepositoryInfo: close({
		// Repository provider type
		provider?: string

		// Name of the collection
		collectionName?: string
	})

	// Configuration for resiliency tests
	#ResiliencyTestsConfig: close({
		// Level of resiliency tests to enable
		enable?: "all" | "positiveOnly" | "none"
	})

	// Security configuration
	#SecurityConfiguration: close({
		OpenAPI?: #OpenAPISecurityConfiguration
	})

	// Configuration for a security scheme
	#SecuritySchemeConfiguration: close({
		// Type of security scheme
		type?: "oauth2" | "basicAuth" | "bearer" | "apiKey"

		// Authentication token
		token?: null | string

		// Authentication value
		value?: null | string
	})

	// Stub/mock server configuration
	#StubConfiguration: close({
		// Whether to enable generative stubbing
		generative?: null | bool

		// Delay to add to stub responses in milliseconds
		delayInMilliseconds?: null | int

		// Path to dictionary file for generative stubbing
		dictionary?: null | string

		// Whether to include mandatory and requested keys in response
		includeMandatoryAndRequestedKeysInResponse?: null | bool

		// Timeout for stub server startup in milliseconds
		startTimeoutInMilliseconds?: null | int

		// Hot reload configuration
		hotReload?: null | string
	})

	// Success criteria for API coverage
	#SuccessCriteria: close({
		// Minimum coverage percentage threshold
		minThresholdPercentage?: null | int

		// Maximum number of missed endpoints allowed
		maxMissedEndpointsInSpec?: null | int

		// Whether to enforce the success criteria
		enforce?: null | bool
	})

	// Test execution configuration
	#TestConfiguration: close({
		resiliencyTests?: #ResiliencyTestsConfig

		// Whether to validate response values
		validateResponseValues?: null | bool

		// Whether to allow extensible schema validation
		allowExtensibleSchema?: null | bool

		// Test timeout in milliseconds
		timeoutInMilliseconds?: null | int
	})

	// Virtual service configuration
	#VirtualServiceConfiguration: close({
		// List of keys that cannot be patched
		nonPatchableKeys?: [...string]
	})

	// Workflow configuration for ID management
	#WorkflowConfiguration: close({
		// ID operation configurations
		ids?: [string]: #WorkflowIDOperation
	})

	// Configuration for ID operations in workflow
	#WorkflowIDOperation: close({
		// JSONPath expression to extract ID
		extract?: null | string

		// JSONPath expression to use extracted ID
		use?: null | string
	})
}

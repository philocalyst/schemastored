// CI configuration for Amdocs Bill Experience projects
package mypackage

import (
	"list"
	"net"
)

#Bxci_schema_3_x: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/bxci.schema-3.x.json")

	// Project properties
	project!: close({
		// Project's name (used by Jenkins, Docker and Sonar)
		name?: string

		// Project type
		type?: "npm" | "maven" | "mvn"

		// ID of a managed maven or npm Jenkins file
		settings?: string
	})
	config?: close({
		jenkins_runtime?: close({
			// Specifies how to build the Docker container (from an existing
			// image or from a local Dockerfile)
			docker!: close({
				// Prebuilt Docker image (has precedence over dockerfile)
				image?:      string
				dockerfile?: #dockerfile
			})
		})

		// Describes on which branch names a build will be run
		branch?: close({
			branch_pattern?: #branchPattern

			// Disables branch name validation
			disable_validation?: bool
		})
		build?: close({
			// Whether Jenkins workspace should be cleaned after the build
			clean_workspace_after_run?: bool

			// Commit age threshold. Disables automated builds older than this
			// parameter. When 0, this feature is disabled
			commit_time_threshold?: matchN(1, [0 & int, =~"^\\d+[mhd]$"])
			checkmarx?:       #checkmarx
			static_analysis?: #sonar
		})

		// Cache configuration for projects built inside Docker containers
		cache?: close({
			repository?: #binaryRepository

			// List of cache types
			items?: [...#cacheItem]
		})
	})

	// Additional services required by the project or application.
	services?: list.UniqueItems() & [..."Postgres" | "Postgis" | "Redis" | "Mssql" | "Mysql" | "Mongodb" | "Elasticsearch"]

	// Custom environment variables to be added to the pipeline
	environment?: {
		[=~"^[A-Za-z_][A-Za-z0-9_]*$"]: _
	}

	// Jenkins environment variables that are passed to the Docker
	// container
	jenkinsEnvironment?: list.UniqueItems() & [...=~"^[A-Za-z_][A-Za-z0-9_]*$"]

	// Stages
	//
	// Defines the stages and steps required to build the project.
	stages?: {
		{[=~"^\\w+( \\w+)*$"]: #stage}
		...
	}

	// Describes artifacts generated after all the stages have been
	// run
	output?: close({
		package?: #outputPackage
		docker?:  #outputDocker
		helm?:    #outputHelm
	})

	// List of artifacts to archive (wildcards allowed). Check out
	// https://www.jenkins.io/doc/pipeline/steps/core/#archiveartifacts-archive-the-artifacts
	archive?: [...]
	timeout?: #timeout

	// Binary repository details
	#binaryRepository: close({
		// Repository URL
		address!:     net.AbsURL
		credentials!: #credentials
	})

	// Regular expression for validating branch names
	#branchPattern: string

	#cacheItem: close({
		// Cache type
		type!: "maven" | "npm" | "local"

		// Sets whether this cache type is enabled
		enabled!: bool

		// Location of the cache in the Jenkins workspace
		source?: string

		// Location of the cache directory inside the Docker container
		target?: string
	})

	// CheckMarx
	#checkmarx: close({
		// Sets whether the scan should be run
		enabled?:        bool
		branch_pattern?: #branchPattern

		// Fully qualified team name for the project
		groupId?: string

		// Scan preset for the project
		preset?: string

		// Language encoding ID associated to the source code character
		// encoding (5: Multi-Language Scan)
		sourceEncoding?: string

		// Checkmarx Server URL or IP address
		serverUrl?: string

		// Jenkins credentials ID
		credentialsId?: string
		isProxy?:       bool

		// Enables the use of the default server credentials or disables
		// and provides server and credentials that override the defaults
		useOwnServerCredentials?: bool

		// Unique project name. Will be inferred from the repository name
		// if not provided
		projectName?: string

		// Specifies which exclusions settings to use: global (Jenkins
		// global settings) or job (current pipeline)
		exclusionsSetting?: "job" | "global"

		// Comma separated list of folders to be excluded from the CxSAST
		// scan
		excludeFolders?: string

		// Defines the include/exclude wildcard patterns. Does not have
		// effect when "exclusionsSetting" is set to "global"
		filterPattern?: string

		// Sets whether debug logs are visible in the job output
		hideDebugLogs?: bool

		// Sets whether the scan should be executed synchronously
		// (default). The Synchronous mode allows viewing scan results in
		// Jenkins
		waitForResultsEnabled?: bool

		// Sets whether the scan should fail if the number of
		// vulnerabilities is above the configured thresholds. This
		// option is only available if the waitForResultsEnabled
		// parameter is enabled
		vulnerabilityThresholdEnabled?: bool

		// Sets the maximum number of High vulnerabilities allowed
		highThreshold?: int

		// Sets the maximum number of Medium vulnerabilities allowed
		mediumThreshold?: int

		// Sets the maximum number of Low vulnerabilities allowed
		lowThreshold?: int
	})

	// Dockerfile context. If not set defaults to dockerfile file path
	// (parent folder)
	#context: string

	// Jenkins credentials ID
	#credentials: string

	#dockerReleaseChannel: close({
		channel!: #releaseChannel
		branch!:  #releaseChannelBranch

		// Docker registry. Must include protocol (http|https) and port
		registry!:    net.AbsURL
		credentials!: #credentials
	})

	// Dockerfile path
	#dockerfile: string

	// Fail Fast
	//
	// Forces parallel stages to all be aborted when one of them fails
	#failFast: bool

	#helmReleaseChannel: close({
		channel!: #releaseChannel
		branch!:  #releaseChannelBranch

		// Helm chart repository. Must include protocol, host, port (if
		// needed) and path
		repository!:  net.AbsURL
		credentials!: #credentials
	})

	#outputDocker: close({
		images!: [...#outputDockerImage]
		publish?: #outputDockerPublish
		multiArch?: {
			// Whether the multi-arch build should be enabled
			enabled?: bool
			architectures?: [...string]
			...
		}
	})

	#outputDockerBuildArgs: matchN(1, [{
		// ARG name
		key!: string

		// Value of the ARG
		value!:                string
		additionalProperties?: _|_
		...
	}, {
		// ARG name
		key!: string

		// Environment variable whose value will be used to set the ARG
		env!:                  =~"^[A-Za-z_][A-Za-z0-9_]*$"
		additionalProperties?: _|_
		...
	}]) & {
		// ARG name
		key?: string

		// Environment variable whose value will be used to set the ARG
		env?: =~"^[A-Za-z_][A-Za-z0-9_]*$"

		// Value of the ARG
		value?: string
		...
	}

	#outputDockerImage: matchN(>=1, [{
		dockerfile!: #dockerfile
		...
	}, {
		context!: #context
		...
	}]) & close({
		// Docker image name
		name!:       string
		dockerfile?: #dockerfile
		context?:    #context

		// Docker build args
		//
		// List of build args (--build-arg) to pass in docker build
		args?: [...#outputDockerBuildArgs]

		// Vulnerability scan
		//
		// Configuration for running vulnerability scans on published
		// Docker images
		vulnerability_scan?: {
			// Whether the vulnerability scan step should be run
			enabled?: bool
			...
		}
	})

	#outputDockerPublish: [...#dockerReleaseChannel]

	#outputHelm: close({
		charts?: [...#outputHelmChart]
		publish!: #outputHelmPublish
	})

	#outputHelmChart: close({
		// Path to the Helm chart directory
		path!: string

		// List of files to update
		updates?: [...#outputHelmUpdates]
	})

	#outputHelmPublish: [...#helmReleaseChannel]

	#outputHelmUpdates: close({
		// Name (including path from Helm object path) of the file to be
		// updated. Only supports yaml files
		file!: string

		// A list of properties to update. It can be updated with a fixed
		// value or environment variable
		properties!: [...#outputHelmUpdatesProperties]
	})

	#outputHelmUpdatesProperties: matchN(1, [close({
		// Yaml property (full path) to be updated
		key!: string

		// Environment variable whose value will be used to update the
		// property
		env!:                  =~"^[A-Za-z_][A-Za-z0-9_]*$"
		additionalProperties?: _|_
	}), close({
		// Yaml property (full path) to be updated
		key!: string

		// Value to update the given property
		value!: string
	})])

	#outputPackage: close({
		publish!: #outputPackagePublish
	})

	#outputPackagePublish: [...#packagePublishChannel]

	#packagePublishChannel: close({
		channel!: #releaseChannel
		branch!:  #releaseChannelBranch

		// NPM registry (env variable or registry URL)
		registry?:    string
		credentials?: #credentials

		// Maven repository for deploying releases
		maven_releases_repo?: string

		// Maven repository for deploying snapshots
		maven_snapshots_repo?: string

		// Optional params for npm publish or mvn deploy command.
		params?: string
	})

	// Parallel Stage
	#parallelStage: close({
		when?:      #when
		fail_fast?: #failFast

		// List of stages to be executed in parallel
		parallel!: {
			{[=~"^\\w+( \\w+)*$"]: #singleStage}
			...
		}
	})

	// Release channel name
	#releaseChannel: string

	#releaseChannelBranch: #branchPattern

	// Stage
	#singleStage: close({
		steps!: #steps
		when?:  #when
	})

	#sonar: close({
		enabled?: bool

		// Waits for analysis result and breaks the build when the project
		// fails for some quality gates
		breaks_build?: bool

		// Indicates whether sonnar server supports branch analysis, to
		// provide dedicated parameters.
		branch_analysis?: bool

		// Indicates on which branches static analysis will be performed.
		branch_pattern?: string

		// Prebuilt Docker image for running scan into it. If not
		// specified, it will use the same image used for main build.
		image?:   string
		timeout?: #timeout

		// Comma separated list of wildcard patterns defining files to be
		// excluded from the SonarQube scan
		exclusions?: string
	})

	#stage: matchN(>=1, [#singleStage & {
		...
	}, #parallelStage & {
		...
	}]) & close({
		when?:      #when
		steps?:     #steps
		fail_fast?: #failFast

		// Parallel
		parallel?: {
			{[=~"^\\w+( \\w+)*$"]: #singleStage}
			...
		}
	})

	// Steps
	//
	// List of steps to run
	#steps: [...]

	// Timeout in seconds
	#timeout: int

	// When
	//
	// Condition that should be met to run this step
	#when: {
		branch?: #branchPattern
		...
	}
	...
}

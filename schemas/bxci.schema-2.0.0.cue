// CI configuration for Amdocs Bill Experience projects
package mypackage

import (
	"list"
	"net"
)

#Bxci_schema_2_0_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/bxci.schema-2.0.0.json")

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
			checkmarx?:                 #checkmarx
			static_analysis?:           #sonar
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

	// Defines the stages and steps required to build the project.
	stages!: {
		{[=~"^\\w+( \\w+)*$"]: #stage}
		...
	}

	// Describes artifacts generated after all the stages have been
	// run
	output?: close({
		docker?: #outputDocker
		helm?:   #outputHelm
	})

	// List of artifacts to archive (wildcards allowed). Check out
	// https://www.jenkins.io/doc/pipeline/steps/core/#archiveartifacts-archive-the-artifacts
	archive?: [...]
	timeout?: #timeout

	// Regular expression for validating branch names
	#branchPattern: string

	#checkmarx: close({
		enabled?:                 bool
		groupId?:                 string
		preset?:                  string
		projectName?:             string
		branch_pattern?:          #branchPattern
		useOwnServerCredentials?: bool
		serverUrl?:               string
		credentialsId?:           string
		generatePdfReport?:       bool
		sourceEncoding?:          string
		isProxy?:                 bool
		waitForResultsEnabled?:   bool
	})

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

	#helmReleaseChannel: close({
		channel!: #releaseChannel
		branch!:  #releaseChannelBranch

		// Helm chart repository. Must include protocol, host, port (if
		// needed) and path
		repository!:  net.AbsURL
		credentials!: #credentials
	})

	#outputDocker: {
		dockerfile!: #dockerfile

		// Image name for the generated docker image. Cannot include tag.
		// Tag will be automatically generated based on project version.
		image_name!: string
		publish?:    #outputDockerPublish
		...
	}

	#outputDockerPublish: [...#dockerReleaseChannel]

	#outputHelm: close({
		// Path to the folder with all required chart config files
		path!: string

		// Updates that must be done before packing Helm chart. It's a
		// list of objects that specifies which updates must be done on
		// which files
		updates!: [...#outputHelmUpdates]
		publish!: #outputHelmPublish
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

	#outputHelmUpdatesProperties: matchN(1, [matchN(0, [null | bool | number | string | [...] | {
		value!: _
		...
	}]) & {
		env!: _
		...
	}, matchN(0, [null | bool | number | string | [...] | {
		env!: _
		...
	}]) & {
		value!: _
		...
	}]) & close({
		// Yaml property (full path) to be updated
		key!: string

		// Environment variable whose value will be used to update the
		// property
		env?: =~"^[A-Za-z_][A-Za-z0-9_]*$"

		// Value to update the given property
		value?: string
	})

	// Release channel name
	#releaseChannel: string

	#releaseChannelBranch: #branchPattern

	#sonar: close({
		enabled?: bool

		// Waits for analysis result and breaks the build when the project
		// fails for some quality gates.
		breaks_build?: bool
		timeout?:      #timeout
	})

	#stage: close({
		// List of steps to run
		steps!: [...]

		// Condition that should be met to run this step
		when?: {
			branch?: #branchPattern
			...
		}
	})

	// Timeout in seconds
	#timeout: int
	...
}

// Defines the .NET Aspire 8.0 deployment manifest JSON schema.
package mypackage

#Aspire_8_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/aspire-8.0.json")

	// Contains the set of resources deployable as part of this
	// manifest. Each property is a distinct resource.
	resources!: [string]: matchN(1, [close({
		type!: "dockerfile.v0"

		// The file path to the Dockerfile to be built into a container
		// image.
		path!: string

		// A directory path used as the context for building the
		// Dockerfile into a container image.
		context!:   string
		env?:       #env
		bindings?:  #bindings
		buildArgs?: #buildArgs
	}), close({
		type!: "container.v0"

		// A string representing the container image to be used.
		image!: string

		// The entrypoint to use for the container image when executed.
		entrypoint?:       string
		args?:             #args
		connectionString?: #connectionString
		env?:              #env
		bindings?:         #bindings
		bindMounts?:       #bindMounts
		volumes?:          #volumes
		build?:            _|_
	}), matchN(1, [{
		type!:  _
		build!: _
		...
	}, {
		type!:  _
		image!: _
		...
	}]) & close({
		type?: "container.v1"

		// A string representing the container image to be used.
		image?: string

		// The entrypoint to use for the container image when executed.
		entrypoint?: string
		deployment?: matchN(1, [#."resource.azure.bicep.v0", #."resource.azure.bicep.v1"])
		args?:             #args
		build?:            #build
		connectionString?: #connectionString
		env?:              #env
		bindings?:         #bindings
		bindMounts?:       #bindMounts
		volumes?:          #volumes
	}), close({
		type!: "project.v0"

		// The path to the project file. Relative paths are interpreted as
		// being relative to the location of the manifest file.
		path!:     string
		args?:     #args
		env?:      #env
		bindings?: #bindings
	}), close({
		type!: "project.v1"

		// The path to the project file. Relative paths are interpreted as
		// being relative to the location of the manifest file.
		path!: string
		deployment?: matchN(1, [#."resource.azure.bicep.v0", #."resource.azure.bicep.v1"])
		args?:     #args
		env?:      #env
		bindings?: #bindings
	}), close({
		type!: "executable.v0"

		// The path to the working directory. Should be interpreted as
		// being relative to the AppHost directory.
		workingDirectory!: string

		// The path to the command. Should be interpreted as being
		// relative to the AppHost directory.
		command!:  string
		args?:     #args
		env?:      #env
		bindings?: #bindings
	}), close({
		type?:             "value.v0"
		connectionString!: #connectionString
	}), close({
		type?:             "parameter.v0"
		value!:            #value
		connectionString?: #connectionString

		// Defines a set of input values which need to be either generated
		// or prompted by the deployment tool. This is typically used for
		// environment specific configuration values or secrets.
		inputs!: [string]: close({
			// The type of the value to be prompted or generated. Currently
			// only 'string'' is supported.
			type!: "string"

			// Flag indicating whether the value should be treated as a
			// secret. Deployment tools should note this value to take
			// appropriate precautions when prompting, storing, and
			// transmitting this value.
			secret?: bool
			default?: matchN(1, [{
				generate!: {
					// The minimum length of the generated value.
					minLength!: number

					// Indicates whether lower case characters are allowed in the
					// generated value.
					lower?: bool

					// Indicates whether upper case characters are allowed in the
					// generated value.
					upper?: bool

					// Indicates whether numeric characters are allowed in the
					// generated value.
					numeric?: bool

					// Indicates whether special characters are allowed in the
					// generated value.
					special?: bool

					// Specifies the minimum number of lower case characters that must
					// appear in the generated value.
					minLower?: number

					// Specifies the minimum number of upper case characters that must
					// appear in the generated value.
					minUpper?: number

					// Specifies the minimum number of numeric characters that must
					// appear in the generated value.
					minNumeric?: number

					// Specifies the minimum number of special characters that must
					// appear in the generated value.
					minSpecial?: number
					...
				}
				additionalProperties?: _|_
				...
			}, {
				// The default value to use if the parameter is not provided at
				// deployment time.
				value!: string
				...
			}])
		})
	}), close({
		type?: "dapr.v0"

		// Dapr specific configuration.
		dapr!: close({
			application!: string
			appId!:       string
			components!: [...string]
		})
	}), close({
		type?: "dapr.component.v0"
		daprComponent!: close({
			type?: string
		})
	}), #."resource.azure.bicep.v0" & {
		...
	}, #."resource.azure.bicep.v1" & {
		...
	}, close({
		type!:         "aws.cloudformation.stack.v0"
		"stack-name"!: string
		references?: [...close({
			"target-resource"?: string
		})]
	}), close({
		type!:            "aws.cloudformation.template.v0"
		"stack-name"!:    string
		"template-path"!: string
		references?: [...close({
			"target-resource"?: string
		})]
	}), matchN(0, [null | bool | number | string | [...] | {
		type?: "parameter.v0" | "container.v0" | "container.v1" | "dockerfile.v0" | "project.v0" | "project.v1" | "value.v0" | "executable.v0" | "azure.bicep.v0" | "azure.bicep.v1" | "aws.cloudformation.template.v0" | "aws.cloudformation.stack.v0" | "dapr.component.v0" | "dapr.v0"
		...
	}]) & {
		type!: string
		...
	}]) & {
		type!: string
		...
	}

	// Represents a resource that is deployed using Azure Bicep.
	#: "resource.azure.bicep.v0": close({
		type?: "azure.bicep.v0"

		// Path to the Bicep file to be used for deployment.
		path!:             string
		connectionString?: #connectionString

		// A list of parameters which are passed to Azure deployment.
		params?: [string]: bool | number | string | [...] | {
			...
		}
	})

	#: "resource.azure.bicep.v1": matchN(2, [#."resource.azure.bicep.v0", {
		type?: "azure.bicep.v1"
		scope?: {
			// The name of the resource group to deploy the resource to.
			resourceGroup?: string
			...
		}
		...
	}]) & {
		...
	}

	// List of arguments to used when launched.
	#args: [...string]

	// A list of bind mounts associated with this resource when
	// deployed.
	#bindMounts: [...close({
		// The source path on the host which is mounted into the
		// container.
		source!: string

		// The target within the container where the volume is mounted.
		target!: string

		// Flag indicating whether the mount is read-only.
		readOnly!: bool
	})]

	// A list of port bindings for the resource when it is deployed.
	#bindings: [string]: close({
		// The scheme used in URIs for this binding.
		scheme!: "http" | "https" | "tcp" | "udp"

		// The protocol used for this binding (only 'tcp' or 'udp' are
		// valid).
		protocol!: "tcp" | "udp"

		// Additional information describing the transport (e.g. HTTP/2).
		transport!: "http" | "http2" | "tcp"

		// A flag indicating whether this binding is exposed externally
		// when deployed.
		external?: bool

		// The port that the workload (e.g. container) is listening on.
		targetPort?: number

		// The port that the workload (e.g. container) is exposed as to
		// other resources and externally.
		port?: number
	})

	// An object that captures properties that control the building of
	// a container image.
	#build: close({
		// The path to the context directory for the container build. Can
		// be relative of absolute. If relative it is relative to the
		// location of the manifest file.
		context!: string

		// The path to the Dockerfile. Can be relative or absolute. If
		// relative it is relative to the manifest file.
		dockerfile!: string

		// A list of build arguments which are used during container
		// build.
		args?: [string]: string

		// A list of build arguments which are used during container
		// build.
		secrets?: [string]: matchN(1, [{
			type!: "env"

			// If provided use as the value for the environment variable when
			// docker build is run.
			value!: string
			...
		}, {
			type!: "file"

			// Path to secret file. If relative, the path is relative to the
			// manifest file.
			source!: string
			...
		}]) & {
			type!: _
			...
		}
	})

	// A list of build arguments which are used during container build
	// (for dockerfile.v0 resource type).
	#buildArgs: [string]: string

	// A connection string that can be used to connect to this
	// resource.
	#connectionString: string

	// A list of environment variables which are inserted into the
	// resource at runtime.
	#env: [string]: string

	// A value that can be referenced via an expression in the
	// manifest
	#value: string

	// A list of volumes associated with this resource when deployed.
	#volumes: [...close({
		// The name of the volume.
		name!: string

		// The target within the container where the volume is mounted.
		target!: string

		// Flag indicating whether the mount is read-only.
		readOnly!: bool
	})]
	...
}

// CodeShip Pro services configuration
//
// codeship-services.yml is where you configure each service you
// need to run your CI/CD builds with CodeShip.
package mypackage

#Codeship_services: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/codeship-services.json")
	[string]: #ExternalService
	// CodeShip Pro Service
	//
	// The definition of a service in a CodeShip Pro build, which can
	// have steps run on it or have other services depend on it
	#ExternalService: matchN(1, [{
		build!: _
		...
	}, {
		image!: _
		...
	}]) & close({
		// If true, the docker socket will be exposed in this service.
		add_docker?: bool

		// How to build the image for this service. Mutually exclusive
		// with 'image'. Can either be just a path containing a
		// Dockerfile, or a build definition.
		build?: matchN(1, [#externalBuild, string])

		// Whether the image for this service should be rebuilt from
		// scratch for each run, or if the latest build of the service's
		// image from the configured cache branch (defaulting to
		// 'master') should be used.
		cached?: bool
		cap_add?: [...string]
		cap_drop?: [...string]

		// The command to run when launching the service, overriding the
		// 'CMD' in the image. Optional.
		command?:    string
		cpuset?:     string
		cpu_shares?: int

		// The branch to use for caching. Defaults to 'master'
		default_cache_branch?: string
		dns?: [...string]
		dns_search?: [...string]

		// The name of another defined service that provides the Docker
		// configuration for building and running this service. Optional.
		dockercfg_service?: string

		// A specific Dockerfile to use, rather than the one in the build
		// context
		dockerfile?: string
		domainname?: string

		// The location of a Docker configuration file encrypted by Jet to
		// be used with building and running this service. Optional.
		encrypted_dockercfg_path?: string

		// The location of one or more files, encrypted with Jet,
		// containing environment variables to be made available to this
		// service and steps running on it. Optional.
		encrypted_env_file?: matchN(1, [[...string], string])

		// A list of encrypted key/value pairs to be used in the
		// environment for this service and steps running on it.
		// Optional.
		encrypted_environment?: [...string]
		entrypoint?: matchN(1, [[...string], string])

		// The location of one or more files containing environment
		// variables to be made available to this service and steps
		// running on it. Optional.
		env_file?: matchN(1, [[...string], string])

		// Either a map of key/value pairs or a list of 'KEY=VALUE' pairs
		// to be used in the environment for this service and steps
		// running on it. Optional.
		environment?: matchN(1, [[...string], {
			...
		}])
		expose?: [...string]
		extra_hosts?: [...string]
		hostname?: string

		// A pre-existing image to use for this service. Mutually
		// exclusive with 'build'
		image?: string
		links?: [...string]

		// A list of other services that this service depends on. Use this
		// instead of 'links'
		depends_on?: [...string]
		mem_limit?:  string
		privileged?: bool

		// A list of ports that should be exposed to other services. The
		// ports should be defined like '9999', as strings
		ports?: [...string]
		read_only?: bool
		restart?:   string
		security_opt?: [...string]
		user?: string

		// A list of origin/destination pairs of directories or files
		// relative to the build context and where they should be mounted
		// in the service. Optional.
		volumes?: [...string]

		// A list of other services which should have their defined
		// volumes mounted into this service as well. Optional.
		volumes_from?: [...string]
		working_dir?: string
	})

	// Image Build
	//
	// Configuration of how to build the image for this service
	#externalBuild: close({
		// DEPRECATED: Use 'context' instead.
		path?: string

		// DEPRECATED: Use 'dockerfile' instead
		dockerfile_path?: string

		// The output image name for this image. Optional.
		image?: string

		// The directory used as the Docker build context. Defaults to the
		// same directory as the codeship-services.yml file
		context?: string

		// A specific Dockerfile to use rather than the 'Dockerfile'
		// present in the build context. Optional.
		dockerfile?: string
		configure?:  #externalBuildConfigure

		// Build args to pass to Docker. Optional.
		args?: matchN(1, [[...string], {
			...
		}])

		// One or more files, encrypted with Jet, to have their contents
		// decrypted and passed to Docker as build args. Optional.
		encrypted_args_file?: matchN(1, [[...string], string])

		// A list of encrypted key/value pairs to be used as build args to
		// Docker. Optional.
		encrypted_args?: matchN(1, [[...string], string])
	})

	#externalBuildConfigure: close({
		service?: string
		command?: string
	})
}

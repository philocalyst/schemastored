// mtad.yaml v3.3
//
// MTA deployment descriptor schema v3.3. Contains Cloud Foundry
// specific types and parameters.
package mypackage

#Mtad: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/mtad.json")

	// Used to indicate to an MTA processing tool (e.g. a deployer),
	// which schema version was taken as the base when authoring a
	// descriptor.
	"_schema-version"!: =~"^(\\d+\\.)?(\\d+\\.)?(\\*|\\d+)$"

	// A globally unique ID of this MTA. Unlimited string of unicode
	// characters.
	ID!: =~"^[A-Za-z0-9_\\-\\.]+$"

	// Application version. Shall follow the semantic versioning
	// standard.
	version!: =~"^(0|[1-9]\\d*)\\.(0|[1-9]\\d*)\\.(0|[1-9]\\d*)(-(0|[1-9]\\d*|\\d*[a-zA-Z-][0-9a-zA-Z-]*)(\\.(0|[1-9]\\d*|\\d*[a-zA-Z-][0-9a-zA-Z-]*))*)?(\\+[0-9a-zA-Z-]+(\\.[0-9a-zA-Z-]+)*)?$"

	// A non-translatable description of this MTA. This is not a text
	// for application users.
	description?: string

	// The provider or vendor of this software.
	provider?: string

	// A copyright statement from the provider.
	copyright?: string

	// Global parameters related to the MTA application.
	parameters?: {
		...
	}
	"parameters-metadata"?: #."properties-metadata"
	hooks?:                 #hooks

	// A list of modules to be deployed by the MTA application.
	modules?: [...{
		// The module name which must be unique and cannot be the same as
		// any provided property set or resource name.
		name!: =~"^[A-Za-z0-9_\\-\\.]+$"
		type!: #."module-type"

		// A free text describing this module.
		description?: string

		// The path to a folder that contains the module artifacts.
		path?: string

		// A list containing the names of the modules that must be
		// deployed prior to this one.
		"deployed-after"?: [...string]

		// A collection of key-value pairs that are available to the
		// module at runtime.
		properties?: {
			...
		}
		"properties-metadata"?: #."properties-metadata"
		parameters?:            #."module-parameters"
		"parameters-metadata"?: #."properties-metadata"
		hooks?:                 #hooks
		requires?:              #."module-requires"
		provides?:              #."module-provides"
		...
	}]

	// A list of resources to be deployed by the MTA application.
	resources?: [...{
		// The resource name which must be unique and cannot be the same
		// as any provided property set or resource name.
		name!: =~"^[A-Za-z0-9_\\-\\.]+$"
		type?: #."resource-type"

		// If a resource is declared to be active, it is allocated and
		// bound according to declared requirements. Default value is
		// true.
		active?: bool

		// A resource can be declared to be optional, if the MTA can
		// compensate for its non-existence. Default value is false.
		optional?: bool

		// A free text describing this resource.
		description?: string

		// A list containing the names of the resources that must be
		// processed prior to this one.
		"processed-after"?: [...string]

		// Property names and values make up the configuration data which
		// is to be provided to requiring modules at runtime.
		properties?: {
			...
		}
		"properties-metadata"?: #."properties-metadata"
		parameters?:            #."resource-parameters"
		"parameters-metadata"?: #."properties-metadata"
		hooks?:                 #hooks
		requires?:              #."resource-requires"
		...
	}]

	// A list of custom module type definitions that will be used by
	// the MTA application.
	"module-types"?: [...{
		// An MTA internal name of the module type that will be specified
		// in the 'type' element of modules consuming it.
		name!: =~"^[A-Za-z0-9_\\-\\.]+$"

		// The name of the extended type. Can be another module type
		// defined in this descriptor or one of the default types
		// supported by the deployer.
		extends!: string

		// A collection of key-value pairs that will be inherited by all
		// modules of this type.
		properties?: {
			...
		}
		"properties-metadata"?: #."properties-metadata"

		// Configuration parameters that will be inherited in all modules
		// of this type.
		parameters?: {
			...
		}
		"parameters-metadata"?: #."properties-metadata"
		...
	}]

	// A list of custom resource type definitions that will be used by
	// the MTA application.
	"resource-types"?: [...{
		// An MTA internal name of the resource type that will be
		// specified in the 'type' element of resources consuming it.
		name!: =~"^[A-Za-z0-9_\\-\\.]+$"

		// The name of the extended type. Can be another resource type
		// defined in this descriptor or one of the default types
		// supported by the deployer.
		extends!: string

		// A collection of key-value pairs that will be inherited by all
		// resources of this type.
		properties?: {
			...
		}
		"properties-metadata"?: #."properties-metadata"

		// Configuration parameters that will be inherited in all
		// resources of this type.
		parameters?: {
			...
		}
		"parameters-metadata"?: #."properties-metadata"
		...
	}]

	#: "generic-memory": =~"^[1-9][0-9]*(M|MB|G|GB|m|mb|g|gb)$"

	#: "hooks-parameters": {
		// Defines the name of the Cloud Foundry task that should be
		// executed.
		name?: string

		// Defines the actual command that is executed as a Cloud Foundry
		// task.
		command!:      string
		memory?:       #."generic-memory"
		"disk-quota"?: #."generic-memory"
		...
	}

	#: "module-parameters": {
		"app-features"?: #."module-parameters-app-features"

		// The name of the application in the Cloud Foundry environment to
		// be deployed for this module, based on the module name.
		"app-name"?: string

		// Apply namespace to application name.
		"apply-namespace"?: bool

		// The name or the URL of a custom buildpack required by the
		// application.
		buildpack?:  string
		buildpacks?: #."module-parameters-buildpacks"

		// A custom command required to start the application.
		command?: string

		// Specifies whether [true|false] a service broker should be
		// registered for the application module; default value is:
		// false.
		"create-service-broker"?: bool

		// Defines the memory allocated to the application.
		"dependency-type"?: "hard" | "soft"
		"disk-quota"?:      #."generic-memory"
		docker?:            #."module-parameters-docker"

		// The domain on which the application will be available later.
		domain?:  string
		domains?: #."module-parameters-domains"

		// Enables use of SSH within an application. Supported for the
		// Diego container runtime environment only.
		"enable-ssh"?: bool

		// Defines how the module will be monitored for availability.
		"health-check-type"?: "port" | "process" | "http"

		// The timeout is the amount of time (in seconds) allowed to
		// elapse between starting up an app and the first healthy
		// response.
		"health-check-timeout"?: int

		// The timeout in seconds for individual health check requests for
		// http and port health checks.
		"health-check-invocation-timeout"?: int

		// A http health check defaults to using '/' as its endpoint, but
		// you can specify a custom endpoint.
		"health-check-http-endpoint"?: =~"^/.+"

		// The hostname or subdomain where an application is available
		// later.
		host?:  string
		hosts?: #."module-parameters-hosts"

		// The idle domain on which the idle application will be available
		// during blue-green deploy.
		"idle-domain"?:  string
		"idle-domains"?: #."module-parameters-domains"

		// The hostname or subdomain where the idle application will be
		// available during blue-green deploy.
		"idle-host"?:  string
		"idle-hosts"?: #."module-parameters-hosts"

		// The number of application instances that will be started during
		// the deployment.
		instances?:       >=0
		"keep-existing"?: #."module-parameters-keep-existing"

		// When specified on module level, it indicates if the existing
		// routes of the module's corresponding application should be
		// kept even if they are not defined within the deployment and/or
		// extension descriptors.When specified on global level, under
		// the parameters section of the descriptor, it indicates if the
		// existing routes of all applications within that MTA should be
		// kept.The module-level variant of the parameter has priority
		// over the global parameter.This parameter is typically used
		// when users want to keep the routes they have mapped manually
		// by using the cf map-route command. We discourage this
		// approach, as manual operations could lead to inconsistent
		// deployment results and difficult troubleshooting. We recommend
		// you to define all routes in the deployment and/or extension
		// descriptors, which allows for their automatic management.
		"keep-existing-routes"?: bool
		memory?:                 #."generic-memory"

		// Defines if a route should be assigned to the application.
		"no-route"?: bool

		// Start/do not start the application during deployment. This
		// parameter setting overrides the command-line option
		// --no-start. If you explicitly set the no-start to false for
		// the module foo in the example provided, then the module foo is
		// started on deployment, even if you also specify the
		// command-line option --no-start with the cf deploy command.
		"no-start"?:              bool
		"restart-on-env-change"?: #."module-parameters-restart-on-env-change"
		routes?:                  #."module-parameters-routes"

		// The name of the service broker in the Cloud Foundry environment
		// to be created and registered for the specified application
		// module.
		"service-broker-name"?: string

		// The password used for authentication by the XS controller at
		// the service broker when performing service-related requests.
		// The parameter is mandatory if create-service-broker: true.
		"service-broker-password"?: string

		// Makes the service plans of the broker visible only within the
		// targeted space.
		"service-broker-space-scoped"?: bool

		// Specifies the value of the service broker universal resource
		// locator (URL) to register; service requests are sent to this
		// URL. The parameter is mandatory if create-service-broker:
		// true.
		"service-broker-url"?: string

		// The name of the user required for authentication by the XS
		// controller at the service broker when performing
		// service-related requests. The parameter is mandatory if
		// create-service-broker: true.
		"service-broker-user"?: string

		// Skip the deployment of the application.
		"skip-deploy"?: bool

		// Use this parameter to define which prebuilt root file system
		// (rootfs) you want to use.
		stack?: string

		// Defines how long, in seconds, your application can take during
		// staging before the MTA operation times out.
		"stage-timeout"?: >=0

		// Defines how long, in seconds, your application can take to
		// start before the MTA operation times out.
		"start-timeout"?: >=0
		tasks?:           #."module-parameters-tasks"

		// Defines how long, in seconds, your application can take to
		// execute a task before the MTA operation times out.
		"task-execution-timeout"?: >=0

		// Defines how long, in seconds, you can upload your application
		// binary before the MTA operation times out.
		"upload-timeout"?: >=0
		...
	}

	#: "module-parameters-app-features": {
		// Enable SSH access to the application.
		ssh?: bool

		// Enable file-based VCAP service bindings for the app.
		"file-based-vcap-services"?: bool
		...
	}

	#: "module-parameters-buildpacks": [...string]

	#: "module-parameters-docker": {
		// An image parameter is a docker image from the Docker Hub or
		// somewhere else. eg. cloudfoundry/test-app
		image?: string

		// The username is optional, but if a Docker image from a private
		// repository is uploaded, then it is mandatory.
		username?: string

		// The password is optional, but if a Docker image from a private
		// repository is uploaded, then it is mandatory.
		password?: string
		...
	}

	#: "module-parameters-domains": [...string]

	#: "module-parameters-hosts": [...string]

	#: "module-parameters-keep-existing": {
		// Keep the existing environment
		env?: bool

		// Keep the existing Service bindings
		"service-bindings"?: bool

		// Keep the existing routes
		routes?: bool
		...
	}

	#: "module-parameters-restart-on-env-change": [...null | bool | number | string | [...] | {
		// Restart on vcap-application env change
		"vcap-application"?: bool

		// Restart on vcap-services env change
		"vcap-services"?: bool

		// Restart on user-provided env change
		"user-provided"?: bool
		...
	}]

	#: "module-parameters-routes": [...{
		route!:         string
		protocol?:      ("http1" | "http2") & string
		"no-hostname"?: bool

		// Apply namespace to application routes.
		"apply-namespace"?: bool
		...
	}]

	#: "module-parameters-tasks": [...{
		// The task name.
		name!: string

		// The command to be executed.
		command!:      string
		memory?:       #."generic-memory"
		"disk-quota"?: #."generic-memory"
		...
	}]

	#: "module-provides": [...{
		// An MTA internal name which can used by a requiring module.
		name!: =~"^[A-Za-z0-9_\\-\\.]+$"

		// Indicates, that the provided properties shall be made publicly
		// available by the deployer. Default value is false.
		public?: bool

		// Property names and values make up the configuration data which
		// is to be provided to requiring modules at runtime
		properties?: {
			...
		}
		"properties-metadata"?: #."properties-metadata"
		parameters?:            #."module-provides-parameters"
		"parameters-metadata"?: #."properties-metadata"
		...
	}]

	#: "module-provides-parameters": {
		visibility?: [...#."resource-configuration-target"]
		...
	}

	#: "module-requires": [...{
		// An MTA internal name which must match either a provided name, a
		// resource name, or a module name within the same MTA.
		name!: =~"^[A-Za-z0-9_\\-\\.]+$"

		// All required and found configuration data sets will be
		// assembled into a JSON array and provided to the module by the
		// lookup name as specified by the value of 'list'.
		list?: string

		// Required properties can be mapped from provided properties.
		// Provided property values can be accessed by
		// "~{<provided-property-name>}". Such expressions can be part of
		// an arbitrary string
		properties?: {
			...
		}
		"properties-metadata"?: #."properties-metadata"
		parameters?:            #."module-requires-parameters"
		"parameters-metadata"?: #."properties-metadata"
		...
	}]

	#: "module-requires-parameters": {
		// Specify that the resource would be used as a target for the
		// module content deployment.
		"content-target"?: bool

		// Provide a binding name for the association between an
		// application and a service instance.
		"binding-name"?: string
		...
	}

	#: "module-type": matchN(>=1, ["application" | "binary" | "business-logging" | "com.sap.application.content" | "com.sap.html5.application-content" | "com.sap.portal.site-content" | "com.sap.xs.hdi" | "com.sap.xs.hdi-dynamic" | "custom" | "dotnet_core" | "go" | "java" | "java.tomcat" | "java.tomee" | "javascript.nodejs" | "nodejs" | "php" | "python" | "ruby" | "staticfile", string])

	#: "properties-metadata": [string]: {
		// Default value is true.
		overwritable?: bool

		// Default value is false.
		optional?: bool
		...
	}

	#: "resource-configuration-target": {
		// The org in which the configuration will be looked for
		org?: string

		// The space in which the configuration will be looked for
		space?: string
		...
	}

	#: "resource-fail-on-service-update": {
		// Specifies whether the deployment should fail if updating the
		// service instance parameters fails.
		parameters?: bool

		// Specifies whether the deployment should fail if updating the
		// service plan fails.
		plan?: bool

		// Specifies whether the deployment should fail if updating the
		// service tags fails.
		tags?: bool
		...
	}

	#: "resource-parameters": {
		// Name of the service to create.
		service?: matchN(>=1, ["application-logs" | "auditlog" | "rabbitmq" | "autoscaler" | "portal-services" | "fs-storage" | "hana" | "jobscheduler" | "xsuaa" | "connectivity" | "destination" | "feature-flags" | "redis" | "ml-foundation-services" | "mongodb" | "objectstore" | "postgresql", string])

		// Apply namespace to service name.
		"apply-namespace"?: bool

		// Used when consuming an existing service key. Specifies the name
		// of the service key. See Consumption of existing service keys
		// for more information.
		"service-key-name"?: string

		// Service instance name. Default value is the resource name.
		"service-name"?: string

		// The name of the service broker to be used.
		"service-broker"?: string

		// Name of the service plan to be used.
		"service-plan"?: string

		// Some services employ a list of custom tags, which provide an
		// easier way for applications to parse <VCAP_SERVICES> for
		// credentials. You can provide custom tags when creating a
		// service instance. For more information, see Service Tags.
		"service-tags"?: [...string]

		// A globally unique ID (GUID) for your Fiori LaunchPad site.
		siteId?: string

		// Map value, containing the service creation configuration, for
		// example, url and user credentials (user and password).
		config?: {
			...
		}

		// URL to which logs for bound applications are streamed.
		"syslog-drain-url"?:       string
		"skip-service-updates"?:   #."resource-skip-service-updates"
		"fail-on-service-update"?: #."resource-fail-on-service-update"

		// When used for cross-MTA dependency resolution the provider-nid
		// is always 'mta'.
		"provider-nid"?: "mta"

		// The resource from the provider MTA
		// <mta-id>:<mta-provides-dependency-name>.
		"provider-id"?: string

		// The version of the provider MTA.
		version?: =~"^(0|[1-9]\\d*)\\.(0|[1-9]\\d*)\\.(0|[1-9]\\d*)(-(0|[1-9]\\d*|\\d*[a-zA-Z-][0-9a-zA-Z-]*)(\\.(0|[1-9]\\d*|\\d*[a-zA-Z-][0-9a-zA-Z-]*))*)?(\\+[0-9a-zA-Z-]+(\\.[0-9a-zA-Z-]+)*)?$"
		target?:  #."resource-configuration-target"
		...
	}

	#: "resource-requires": [...{
		// An MTA internal name which must match either a provided name,
		// or a resource name within the same MTA.
		name!: =~"^[A-Za-z0-9_\\-\\.]+$"

		// Required properties can be mapped from provided properties.
		// Provided property values can be accessed by
		// "~{<provided-property-name>}". Such expressions can be part of
		// an arbitrary string
		properties?: {
			...
		}
		"properties-metadata"?: #."properties-metadata"

		// Parameters can be used to influence the behavior of tools which
		// interpret this descriptor. Parameters are not made available
		// to the resource at runtime. Provided property values can be
		// accessed by "~{<provided-property-name>}". Such expressions
		// can be part of an arbitrary string
		parameters?: {
			...
		}
		"parameters-metadata"?: #."properties-metadata"
		...
	}]

	#: "resource-skip-service-updates": {
		// The configuration parameters which will be passed to the
		// service broker.
		parameters?: bool

		// The service plan.
		plan?: bool

		// The custom tags for a service instance.
		tags?: bool

		// URL to which logs for bound applications are streamed.
		"syslog-drain-url"?: bool
		...
	}

	#: "resource-type": matchN(>=1, ["org.cloudfoundry.managed-service" | "org.cloudfoundry.existing-service" | "org.cloudfoundry.existing-service-key" | "org.cloudfoundry.user-provided-service" | "configuration", string])

	#hooks: [...{
		// An internal name which can be used for documentation purposes
		// and shown by the deployer.
		name!: =~"^[A-Za-z0-9_\\-\\.]+$"

		// Defines the type of action that should be executed by the
		// deployer.
		type!: "task"

		// A list of strings that define the points at which the hook must
		// be executed.
		phases?: [..."deploy.application.before-stop" | "blue-green.application.before-stop.idle" | "blue-green.application.before-stop.live" | "deploy.application.after-stop" | "blue-green.application.after-stop.idle" | "blue-green.application.after-stop.live" | "deploy.application.before-unmap-routes" | "blue-green.application.before-unmap-routes.live" | "blue-green.application.before-unmap-routes.idle" | "deploy.application.before-start" | "blue-green.application.before-start.idle" | "blue-green.application.before-start.live"]
		parameters?:            #."hooks-parameters"
		"parameters-metadata"?: #."properties-metadata"

		// List of names either matching a resource name or a provided
		// dependency name provided within the same MTA that are required
		// by this hook.
		requires?: [...{
			// An MTA internal name which must match either a provided name,
			// or a resource name within the same MTA.
			name!: =~"^[A-Za-z0-9_\\-\\.]+$"

			// Parameters can be used to influence the behavior of tools which
			// interpret this descriptor. Parameters are not made available
			// to the hook at runtime. Provided property values can be
			// accessed by "~{<provided-property-name>}". Such expressions
			// can be part of an arbitrary string
			parameters?: {
				...
			}
			"parameters-metadata"?: #."properties-metadata"
			...
		}]
		...
	}]
	...
}

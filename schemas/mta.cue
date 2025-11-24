// com.sap.mta.mta-schema_3.3
//
// MTA DESCRIPTOR SCHEMA
package mypackage

#Mta: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/mta.json")

	// The schema version that is being used for authoring a
	// descriptor. The schema version should comply with the semantic
	// versioning standard.
	"_schema-version"!: string

	// An application ID, that may contain any number of unicode
	// characters and should be unique in the target runtime
	// environment.
	ID!: =~"^[A-Za-z0-9_\\-\\.]+$"

	// A free text describing this application.
	description?: string

	// The application version that should comply with the semantic
	// versioning standard.
	version!: =~"^(0|[1-9]\\d*)\\.(0|[1-9]\\d*)\\.(0|[1-9]\\d*)(-(0|[1-9]\\d*|\\d*[a-zA-Z-][0-9a-zA-Z-]*)(\\.(0|[1-9]\\d*|\\d*[a-zA-Z-][0-9a-zA-Z-]*))*)?(\\+[0-9a-zA-Z-]+(\\.[0-9a-zA-Z-]+)*)?$"

	// The provider or vendor of this application.
	provider?: string

	// A copyright statement from the provider.
	copyright?: string

	// A list of modules.
	modules?: [...{
		// The MTA module name which must be unique and cannot be the same
		// as any provided property set or resource name.
		name!: =~"^[A-Za-z0-9_\\-\\.]+$"

		// The module type that defines the design-time tools for the
		// module.
		type!: string

		// A free text describing this module.
		description?: string

		// The path to a folder that contains the module artifacts.
		path?: string

		// A list of modules that must be deployed before deploying the
		// current module.
		"deployed-after"?: [...string]
		properties?:            #properties
		"properties-metadata"?: #."properties-metadata"
		parameters?:            #."module-parameters"
		"parameters-metadata"?: #."parameters-metadata"
		hooks?:                 #hooks

		// The build parameters define how the module is built by the
		// corresponding tool.
		"build-parameters"?: {
			...
		}

		// It is possible to define parameters in external files. The
		// "includes" section is used to point to those files.
		includes?: [...{
			// The name of an "includes" section. This name is used by a
			// builder to generate a parameter section in the deployment
			// descriptor.
			name!: string

			// A path pointing to a file that contains a map of parameters,
			// either in JSON or in YAML format.
			path!: string
			...
		}]

		// Used to define the named property sets that other modules and
		// resources can require.
		provides?: [...{
			// The name of the property set that the module provides. The
			// provided name must be unique and cannot be the same as any
			// resource or module name.
			name!: =~"^[A-Za-z0-9_\\-\\.]+$"

			// Configures the accessibility of the provided property set; if
			// set to "true", it is publicly accessible and can be consumed
			// by other MTA projects.
			public?:                bool
			properties?:            #properties
			"properties-metadata"?: #."properties-metadata"
			...
		}]

		// A list of property sets provided by other modules and/or
		// resources (providers) that this module requires.
		requires?: [...{
			// The name of a provided property set or resource (provider) that
			// this module requires.
			name!: =~"^[A-Za-z0-9_\\-\\.]+$"

			// A "group" can be used to combine properties from multiple
			// providers into one runtime lookup object, such as an
			// environment variable. As of schema version 2.1, this property
			// is DEPRECATED.
			group?: string

			// Defines a name for a runtime lookup object, such as an
			// environment variable, if the required property set contains
			// multiple values; for example, if used to consume configuration
			// data from outside this MTA project.
			list?:                  string
			properties?:            #properties
			"properties-metadata"?: #."properties-metadata"
			parameters?:            #parameters
			"parameters-metadata"?: #."parameters-metadata"

			// It is possible to define parameters in external files. The
			// "includes" section is used to point to those files.
			includes?: [...{
				// The name of an "includes" section. This name is used by a
				// builder to generate a parameter section in the deployment
				// descriptor.
				name!: string

				// A path pointing to a file that contains a map of parameters,
				// either in JSON or in YAML format.
				path!: string
				...
			}]
			...
		}]
		...
	}]

	// A list of resources that are required by the modules of this
	// MTA project.
	resources?: [...{
		// The resource name which must be unique and cannot be the same
		// as any provided property set or module name.
		name!: =~"^[A-Za-z0-9_\\-\\.]+$"

		// A type of resource supported by deployment tools in the target
		// environment.
		type?: string

		// A free text describing this resource.
		description?:           string
		properties?:            #properties
		"properties-metadata"?: #."properties-metadata"
		parameters?:            #parameters
		"parameters-metadata"?: #."parameters-metadata"

		// It is possible to define parameters in external files. The
		// "includes" section is used to point to those files.
		includes?: [...{
			// The name of an "includes" section. This name is used by a
			// builder to generate a parameter section in the deployment
			// descriptor.
			name!: string

			// A path pointing to a file that contains a map of parameters,
			// either in JSON or in YAML format.
			path!: string
			...
		}]

		// If the resource is set to optional and the deployment tools are
		// unable to allocate it, then the tools will issue a warning and
		// continue the deployment process.
		optional?: bool

		// A list containing the names of the resources that must be
		// processed prior to this one.
		"processed-after"?: [...string]

		// If a resource is declared to be inactive, the resource will not
		// be allocated during the deployment process.
		active?: bool

		// A list of property sets provided by other modules and/or
		// resources (providers) that this resource requires.
		requires?: [...{
			// The name of a provided property set or resource (provider) that
			// this resource requires.
			name!:                  =~"^[A-Za-z0-9_\\-\\.]+$"
			properties?:            #properties
			"properties-metadata"?: #."properties-metadata"
			parameters?:            #parameters
			"parameters-metadata"?: #."parameters-metadata"

			// It is possible to define parameters in external files. The
			// "includes" section is used to point to those files.
			includes?: [...{
				// The name of an "includes" section. This name is used by a
				// builder to generate a parameter section in the deployment
				// descriptor.
				name!: string

				// A path pointing to a file that contains a map of parameters,
				// either in JSON or in YAML format.
				path!: string
				...
			}]
			...
		}]
		...
	}]
	parameters?:            #parameters
	"parameters-metadata"?: #."parameters-metadata"

	// It is possible to define parameters in external files. The
	// "includes" section is used to point to those files.
	includes?: [...{
		// The name of an "includes" section. This name is used by a
		// builder to generate a parameter section in the deployment
		// descriptor.
		name!: string

		// A path pointing to a file that contains a map of parameters,
		// either in JSON or in YAML format.
		path!: string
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

		// Skip the deployment of the application.
		"skip-deploy"?: bool
		...
	}

	#: "module-parameters-app-features": {
		// Enable SSH access to the application.
		ssh?: bool

		// Enable file-based VCAP service bindings for the app.
		"file-based-vcap-services"?: bool
		...
	}

	#: "parameters-metadata": {
		overwritable?: bool
		optional?:     bool
		...
	}

	#: "properties-metadata": {
		overwritable?: bool
		optional?:     bool
		datatype?:     "str" | "int" | "float" | "bool"
		...
	}

	#hooks: [...{
		// An internal name which can be used for documentation purposes
		// and shown by the deployer.
		name!: =~"^[A-Za-z0-9_\\-\\.]+$"

		// Defines the type of action that should be executed by the
		// deployer.
		type?: "task"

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

	// It is possible to define parameters in external files. The
	// "includes" section is used to point to those files.
	#includes: [...{
		// The name of an "includes" section. This name is used by a
		// builder to generate a parameter section in the deployment
		// descriptor.
		name!: string

		// A path pointing to a file that contains a map of parameters,
		// either in JSON or in YAML format.
		path!: string
		...
	}]

	#parameters: {
		...
	}

	#properties: {
		...
	}
	...
}

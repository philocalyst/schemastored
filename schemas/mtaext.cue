// .mtaext v3.3
//
// MTA extension descriptor schema v3.3
package mypackage

#Mtaext: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/mtaext.json")

	// Used to indicate to an MTA processing tool (e.g. a deployer),
	// which schema version was taken as the base when authoring a
	// descriptor.
	"_schema-version"!: =~"^[1-9]\\d*(\\.\\d+){0,2}$"

	// A globally unique ID of this MTA extension descriptor.
	// Unlimited string of unicode characters.
	ID!: =~"^[A-Za-z0-9_\\-\\.]+$"

	// A globally unique ID of the MTA or the MTA extension which
	// shall be extended by this descriptor.
	extends!: =~"^[A-Za-z0-9_\\-\\.]+$"

	// A non-translatable description of this MTA extension. This is
	// not a text for application users.
	description?: string

	// The provider or vendor.
	provider?: string

	// Global parameters that will be added to the application.
	parameters?: {
		...
	}
	hooks?: #hooks

	// List of the existing modules that will be modified by the
	// extension.
	modules?: [...{
		// The module name which must match an existing module defined by
		// the deployment descriptor.
		name!: =~"^[A-Za-z0-9_\\-\\.]+$"

		// A collection of key-value pairs that are available to the
		// module at runtime.
		properties?: {
			...
		}
		parameters?: #."module-parameters"
		hooks?:      #hooks

		// List of the existing required dependencies that will be
		// modified by the extension.
		requires?: [...{
			// The dependency name which must match an existing required
			// dependency defined by the deployment descriptor.
			name!: =~"^[A-Za-z0-9_\\-\\.]+$"

			// Required properties can be mapped from provided properties.
			// Provided property values can be accessed by
			// "~{<provided-property-name>}". Such expressions can be part of
			// an arbitrary string
			properties?: {
				...
			}

			// Parameters can be used to influence the behavior of tools which
			// interpret this descriptor. Parameters are not made available
			// to the module at runtime. Provided property values can be
			// accessed by "~{<provided-property-name>}". Such expressions
			// can be part of an arbitrary string
			parameters?: {
				...
			}
			...
		}]

		// List of the existing provided dependencies that will be
		// modified by the extension.
		provides?: [...{
			// The dependency name which must match an existing provided
			// dependency defined by the deployment descriptor.
			name!: =~"^[A-Za-z0-9_\\-\\.]+$"

			// Property names and values make up the configuration data which
			// is to be provided to requiring modules at runtime
			properties?: {
				...
			}

			// Parameters can be used to influence the behavior of tools which
			// interpret this descriptor. Parameters are not made available
			// to the module at runtime. Provided property values can be
			// accessed by "~{<provided-property-name>}". Such expressions
			// can be part of an arbitrary string
			parameters?: {
				...
			}
			...
		}]
		...
	}]

	// List of the existing resources that will be modified by the
	// extension.
	resources?: [...{
		// The resource name which must match an existing resource defined
		// by the deployment descriptor.
		name!: =~"^[A-Za-z0-9_\\-\\.]+$"

		// If a resource is declared to be active, it is allocated and
		// bound according to declared requirements. Default value is
		// true.
		active?: bool

		// Property names and values make up the configuration data which
		// is to be provided to requiring modules at runtime.
		properties?: {
			...
		}

		// Parameters can be used to influence the behavior of tools which
		// interpret this descriptor. Parameters are not made available
		// to requiring modules at runtime. Untyped resources cannot have
		// parameters.
		parameters?: {
			...
		}
		hooks?: #hooks

		// List of the existing required dependencies that will be
		// modified by the extension.
		requires?: [...{
			// The name of the existing required dependency that will be
			// modified.
			name!: =~"^[A-Za-z0-9_\\-\\.]+$"

			// Required properties can be mapped from provided properties.
			// Provided property values can be accessed by
			// "~{<provided-property-name>}". Such expressions can be part of
			// an arbitrary string
			properties?: {
				...
			}

			// Parameters can be used to influence the behavior of tools which
			// interpret this descriptor. Parameters are not made available
			// to the resource at runtime. Provided property values can be
			// accessed by "~{<provided-property-name>}". Such expressions
			// can be part of an arbitrary string
			parameters?: {
				...
			}
			...
		}]
		...
	}]

	// A list of existing module type definitions that will be
	// modified by the extension.
	"module-types"?: [...{
		// The name of the existing module type that will be modified.
		name!: =~"^[A-Za-z0-9_\\-\\.]+$"

		// A collection of key-value pairs that will be inherited by all
		// modules of this type.
		properties?: {
			...
		}

		// Configuration parameters that will be inherited in all modules
		// of this type.
		parameters?: {
			...
		}
		...
	}]

	// A list of existing resource type definitions that will be
	// modified by the extension.
	"resource-types"?: [...{
		// The name of the existing resource type that will be modified.
		name!: =~"^[A-Za-z0-9_\\-\\.]+$"

		// A collection of key-value pairs that will be inherited by all
		// modules of this type.
		properties?: {
			...
		}

		// Configuration parameters that will be inherited in all
		// resources of this type.
		parameters?: {
			...
		}
		...
	}]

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

	#hooks: [...{
		// The name of the existing hook that will be modified by this
		// extension.
		name!: =~"^[A-Za-z0-9_\\-\\.]+$"

		// Configuration parameters that are used when executing the hook
		// to the target runtime environment.
		parameters?: {
			...
		}

		// List of the existing required dependencies that will be
		// modified by this extension.
		requires?: [...{
			// The name of the existing required dependencies that will be
			// modified.
			name!: =~"^[A-Za-z0-9_\\-\\.]+$"

			// Parameters can be used to influence the behavior of tools which
			// interpret this descriptor. Parameters are not made available
			// to the hook at runtime. Provided property values can be
			// accessed by "~{<provided-property-name>}". Such expressions
			// can be part of an arbitrary string
			parameters?: {
				...
			}
			...
		}]
		...
	}]
	...
}

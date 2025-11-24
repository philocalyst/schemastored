// Pulumi Project
//
// A schema for Pulumi project files.
package mypackage

import "strings"

#Pulumi: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/pulumi.json")

	// Name of the project containing alphanumeric characters,
	// hyphens, underscores, and periods.
	name!: strings.MinRunes(1)

	// Description of the project.
	description?: null | string

	// Author is an optional author that created this project.
	author?: null | string

	// Website is an optional website for additional info about this
	// project.
	website?: null | string

	// License is the optional license governing this project's usage.
	license?: null | string

	// ProjectRuntimeInfo
	runtime!: matchN(1, [strings.MinRunes(1), close({
		// Name
		name?: strings.MinRunes(1)

		// Options
		options?: {
			...
		}
	})])

	// Path to the Pulumi program. The default is the working
	// directory.
	main?: null | string

	// A map of configuration keys to their types. Using config
	// directory location relative to the location of Pulumi.yaml is
	// a deprecated use of this key. Use stackConfigDir instead.
	config?: null | {
		// If true this configuration value should be encrypted.
		secret?: bool
		{[!~"^(secret)$"]: matchN(1, [string, int, bool, [...], #configTypeDeclaration])}
	}

	// Config directory location relative to the location of
	// Pulumi.yaml.
	stackConfigDir?: null | string

	// Backend of the project.
	backend?: null | close({
		// URL is optional field to explicitly set backend url
		url?: string
	})

	// Additional project options.
	options?: null | close({
		// Set to "always" to refresh the state before performing a Pulumi
		// operation.
		refresh?: "always"
	})

	// ProjectTemplate
	//
	// ProjectTemplate is a Pulumi project template manifest.
	template?: null | close({
		// Description of the template.
		description?: null | string

		// Quickstart contains optional text to be displayed after
		// template creation.
		quickstart?: null | string

		// Important indicates the template is important and should be
		// listed by default.
		important?: null | bool

		// Config to apply to each stack in the project.
		config?: null | {
			[string]: {
				// Description of the config.
				description?: null | string

				// Default value of the config.
				default?: _

				// Boolean indicating if the configuration is labeled as a secret.
				secret?: null | bool
				...
			}
		}
	})

	// Override for the plugin selection. Intended for use in
	// developing pulumi plugins.
	plugins?: {
		// Plugins for resource providers.
		providers?: [...#pluginOptions]

		// Plugins for policy analyzers.
		analyzers?: [...#pluginOptions]

		// Plugins for languages.
		languages?: [...#pluginOptions]
		...
	}

	#configItemsType: matchIf({
		type?: "array"
		...
	}, {
		...
	}, _) & {
		type!: matchN(1, [#simpleConfigType, #configItemsType])
		items?: #configItemsType
		...
	}

	// ConfigTypeDeclaration
	#configTypeDeclaration: close({
		type?:        #simpleConfigType
		items?:       #configItemsType
		description?: string
		secret?:      bool
		default?:     _
		value?:       _
	})

	// PluginOptions
	#pluginOptions: close({
		// Name of the plugin
		name!: string

		// Path to the plugin folder
		path!: string

		// Version of the plugin, if not set, will match any version the
		// engine requests.
		version?: string
	})

	// SimpleConfigType
	#simpleConfigType: "string" | "integer" | "boolean" | "array"
	...
}

// JSON schema for component.json files
package mypackage

import "struct"

#Component: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	_schema
	_schema: {
		@jsonschema(id="https://json.schemastore.org/component.json")

		// Indicates whether the component should be treated as private
		// and not published to public registries.
		private?: bool

		// The name of the component. Must be lowercase, can contain
		// hyphens and underscores.
		name?: =~"^[0-9a-z-_]+$"

		// Type of the component (e.g., 'component', 'block', 'template').
		type?: string

		// URL to the component.
		url?: string

		// The repository location in the format 'username/repository'.
		repo?: string

		// A brief description of the component's purpose and
		// functionality.
		description?: string

		// The semantic version number of the component (e.g., '1.0.0').
		version?: string

		// Framework compatibility (e.g., 'react', 'vue', 'angular',
		// 'svelte', 'alpinejs', 'laravel', 'web-components').
		framework?: string

		// An array of keywords that describe the component, used for
		// search and categorization.
		keywords?: [_, ...] & [...string]

		// The primary entry point file of the component.
		main?: string

		// Scripts that are part of the component. Can be specified as an
		// array of files or an object with named entries.
		scripts?: matchN(1, [[_, ...] & [...string | {
			...
		}], struct.MinFields(1) & {
			[string]: string
		}])

		// Styles that are part of the component. Can be specified as an
		// array of files or an object with named entries.
		styles?: matchN(1, [[_, ...] & [...string | {
			...
		}], struct.MinFields(1) & {
			[string]: string
		}])

		// Json data that are part of the component. Can be specified as
		// an array of files or an object with named entries.
		json?: matchN(1, [[_, ...] & [...string | {
			...
		}], struct.MinFields(1) & {
			[string]: string
		}])

		// Image assets that are part of the component. Can be specified
		// as an array of files or an object with named entries.
		images?: matchN(1, [[_, ...] & [...string | {
			...
		}], struct.MinFields(1) & {
			[string]: string
		}])

		// Fonts that are part of the component. Can be specified as an
		// array of files or an object with named entries.
		fonts?: matchN(1, [[_, ...] & [...string | {
			...
		}], struct.MinFields(1) & {
			[string]: string
		}])

		// Additional files that are part of the component. Can be
		// specified as an array of files or an object with named
		// entries.
		files?: matchN(1, [[_, ...] & [...string | {
			...
		}], struct.MinFields(1) & {
			[string]: string
		}])

		// Dependencies that are required by the component. Can be
		// specified as an array of files or an object with named
		// entries.
		dependencies?: matchN(1, [[_, ...] & [...string | {
			...
		}], struct.MinFields(1) & {
			[string]: string
		}])

		// Local dependencies that are required by the component. Can be
		// specified as an array of files or an object with named
		// entries.
		locals?: matchN(1, [[_, ...] & [...string | {
			...
		}], struct.MinFields(1) & {
			[string]: string
		}])

		// Remote dependencies that are required by the component. Can be
		// specified as an array of files or an object with named
		// entries.
		remotes?: matchN(1, [[_, ...] & [...string | {
			...
		}], struct.MinFields(1) & {
			[string]: string
		}])

		// Custom file paths configuration for the component.
		paths?: matchN(1, [[_, ...] & [...string | {
			...
		}], struct.MinFields(1) & {
			[string]: string
		}])

		// Templates that can be imported to be used within the component.
		templates?: matchN(1, [[_, ...] & [...string | {
			...
		}], struct.MinFields(1) & {
			[string]: string
		}])

		// Path to or URL of a demonstration of the component.
		demo?:        string
		development?: _schema

		// The license identifier under which the component is distributed
		// (e.g., 'MIT', 'Apache-2.0').
		license?: string
		...
	}
}

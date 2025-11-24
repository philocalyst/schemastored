// JSON schema for Drupal migration files
package mypackage

import "list"

#Drupal_migration: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/drupal-migration.json")

	// The migration ID (machine name)
	id?: string

	// The human-readable label for the migration
	label?: string

	// Whether the migration is auditable
	audit?: bool

	// List of tags, used by the plugin manager for filtering
	migration_tags?: list.UniqueItems() & [...string]

	// Deriver class
	deriver?: string

	// The source plugin configuration
	source?: {
		// Source plugin ID
		plugin!: string
		...
	}

	// The configuration describing the process plugins
	process?: {
		...
	}

	// The destination plugin configuration
	destination?: {
		// Destination plugin ID
		plugin!: null | string
		...
	}

	// Migrations to run before this migration
	migration_dependencies?: {
		// List of migration IDs that must be run before this migration
		required?: list.UniqueItems() & [...string]

		// List of migration IDs that, if they exist, must be run before
		optional?: list.UniqueItems() & [...string]
		...
	}

	// The migration's dependencies
	dependencies?: close({
		config?: list.UniqueItems() & [...string]
		module?: list.UniqueItems() & [...string]
		theme?: list.UniqueItems() & [...string]
		content?: list.UniqueItems() & [...string]
		enforced?: close({
			config?: list.UniqueItems() & [...string]
			module?: list.UniqueItems() & [...string]
			theme?: list.UniqueItems() & [...string]
			content?: list.UniqueItems() & [...string]
		})
	})

	// List of plugin providers
	provider?: list.UniqueItems() & [...string]

	// Class for migration implementation
	class?: null | string
	...
}

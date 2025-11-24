// JSON schema for Drupal permissions file
package mypackage

import "list"

#Drupal_permissions: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/drupal-permissions.json")

	// List of permission callbacks
	permission_callbacks?: list.UniqueItems() & [...string]
	{[!~"^(permission_callbacks)$"]: close({
		// The human-readable name of the permission
		title!: string

		// A description of what the permission does
		description?: string

		// Restrict access to this permission to trusted users
		//
		// This should be used for permissions that have inherent security
		// risks across a variety of potential use cases (for example,
		// the "administer filters" and "bypass node access" permissions
		// provided by Drupal core).
		"restrict access"?: bool
	})
	}
}

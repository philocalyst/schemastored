// JSON schema for Drupal breakpoints file
package mypackage

import "list"

#Drupal_breakpoints: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/drupal-breakpoints.json")
	[string]: close({
		// A human readable label for the breakpoint
		label?: string

		// Media query text proper
		mediaQuery?: string

		// Positional weight (order) for the breakpoint
		weight?: int

		// Supported pixel resolution multipliers
		multipliers?: list.UniqueItems() & [...=~"^\\d+(\\.\\d+)?x$"]

		// Breakpoint group
		group?: string
	})
}

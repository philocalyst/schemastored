// JSON schema for SchemaStore.org catalog files
package mypackage

import (
	"list"
	"net"
)

#Schema_catalog: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/schema-catalog.json")
	close({
		// Link to https://json.schemastore.org/schema-catalog.json
		$schema!: "https://json.schemastore.org/schema-catalog.json"

		// A list of JSON schema references.
		schemas!: [...close({
			// A Minimatch glob expression for matching up file names with a
			// schema.
			fileMatch?: list.UniqueItems() & [...string]

			// An absolute URL to the schema location
			url!: net.AbsURL

			// The name of the schema
			name!: string

			// A description of the schema
			description!: string

			// A set of specific version to schema mappings
			versions?: [string]: net.AbsURL
		})]

		// The schema version of the catalog
		version!: number
	})
}

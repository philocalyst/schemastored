// An Artifact Hub config file
package mypackage

import "list"

#Artifacthub_repo: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/artifacthub-repo.json")
	close({
		// An identifier of the Artifact Hub repository where the packages
		// will be published to
		repositoryID?: string

		// Repository owners
		owners?: list.UniqueItems() & [...close({
			// A repository owner name
			name?: string

			// A repository owner email
			email?: string
		})]

		// Packages that should not be indexed by Artifact Hub
		ignore?: list.UniqueItems() & [...close({
			// A package name
			name!: string

			// Regular expression
			version?: string
		})]
	})
}

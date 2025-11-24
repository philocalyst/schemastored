// JSON schema for Drupal services file
package mypackage

import "list"

#Drupal_services: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/drupal-services.json")
	close({
		// Service parameters
		parameters?: {
			...
		}
		services?: [string]: {
			// Service class
			class?: string

			// Parent service to extend
			parent?: string

			// A factory to create the object
			factory?: string | [...]

			// Service name to decorate
			decorates?: string

			// A flag indicating that the service is deprecated
			deprecated?: string

			// Lazy service instantiation
			lazy?: bool

			// Shared service
			shared?: bool

			// Abstract service
			abstract?: bool

			// A flag indication that the service cannot be accessed directly
			// from the container object
			public?: bool

			// A shortcut to access some services
			alias?: string

			// Service arguments
			arguments?: list.UniqueItems()

			// A callable to configure a service after its instantiation
			configurator?: [...string]

			// List of tags tell Drupal that your service can be processed in
			// some special way
			tags?: [...{
				name?:                   string
				call?:                   string
				alias?:                  string
				required?:               bool
				tag?:                    string
				priority?:               int
				default_backend?:        string
				responder?:              bool
				format?:                 string
				applies_to?:             string
				provider_id?:            string
				needs_incoming_request?: bool
				scheme?:                 string
				...
			}]

			// Methods to set optional dependencies
			calls?: list.UniqueItems()
			...
		}
	})
}

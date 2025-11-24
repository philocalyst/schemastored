// Microsoft ServiceHub Configuration
package mypackage

import "list"

#Servicehub_config_schema: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/servicehub.config.schema.json")

	// Specifies the location of the controller executable and
	// activation parameters.
	controller!: {
		// Array of environment variable names. These variables are
		// mixed-up into hash that determines the location service pipe
		// name. The order is significant.
		contextEnvironmentVariables?: list.UniqueItems() & [...string]
		executable!: string
		args?: [...string]

		// An object with properties like "environment variable name":
		// "value" that describes what environment variables to set for
		// the Hub Controller.
		additionalEnvironmentVariables?: close({
			{[=~"^[A-Za-z0-9_/\\.]+$"]: string}
		})
		...
	}
	hosts!:    _
	services!: _
	...
}

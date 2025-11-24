package mypackage

#Pterodactyl: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/pterodactyl.json")
	close({
		// A comment to ignore
		"_comment"?: string
		meta?: {
			...
		}
		exported_at?: string

		// The egg's name
		name?: string

		// The egg's author
		author?: string

		// The egg's description
		description?: string

		// A list of features to use
		features?: [...string]

		// Object containing key-value pairs of a pretty Docker image name
		// and its URL
		docker_images?: {
			...
		}
		file_denylist?: [...string]

		// Command to run on startup
		startup?: string

		// Object to store configuration
		config?: {
			...
		}

		// A list of possible scripts to execute
		scripts?: {
			{[=~"^[_a-zA-Z][a-zA-Z0-9_-]*$"]: {
				// Container to run script in
				container?: string

				// Entrypoint of script
				entrypoint?: string
				...
			}}
			...
		}

		// Object of variables that can be used to change the startup
		// command
		variables?: [...close({
			// Name of the variable.
			name?: string

			// Description of the variable.
			description?: string

			// The environment variable that corresponds to this variable.
			// This can be referenced in the startup command.
			env_variable?: string

			// Default value of the variable.
			default_value?: string

			// Setting to true allows a user to view the field on the
			// front-end, as well as the assigned value of that variable.
			// They will be able to see it replaced in their startup command.
			user_viewable?: bool

			// Set to true if the variable is editable by the user
			user_editable?: bool

			// Rules to validate the variable against.
			rules?:      string
			field_type?: string
		})]
	})
}

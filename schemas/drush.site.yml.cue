// JSON Schema for Drush site aliases
package mypackage

#Drush_site_yml: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/drush.site.yml.json")
	[string]: {
		// The Drupal root for this site
		root?: string

		// The fully-qualified domain name of the remote system hosting
		// the Drupal instance
		host?: string

		// Site URI
		//
		// The value of uri should always be the same as when the site is
		// being accessed from a web browser
		uri?: string

		// The username to log in as when using ssh or rsync
		user?: string

		// The operating system of the remote server
		os?: "Windows" | "Linux"

		// Contains settings used to control how ssh commands are
		// generated when running remote commands
		ssh?: {
			// Additional commandline options for the ssh command itself
			options?: string

			// A flag to force Drush to always or never create a tty
			tty?: bool
			...
		}

		// Aliases for common rsync targets
		paths?: {
			// Path to the remote Drush command
			"drush-script"?: string

			// A list of paths where Drush will search for alias files
			"alias-path"?: [...string]
			files?: string
			{[!~"^(drush-script|alias-path|files)$"]: string}
		}

		// Contains options for specific commands
		command?: [string]: {
			...
		}
		docker?: {
			// The name of the container to run on
			service?: string
			exec?: {
				...
			}
			...
		}

		// Vagrant transport
		vagrant?: null
		...
	}
}

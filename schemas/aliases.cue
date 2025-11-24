// alias
//
// An alias of the current directory
// https://github.com/sebglazebrook/aliases#usage
package mypackage

import "strings"

#Aliases: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/aliases.json")
	close({
		{[=~"^[^ ]+$"]: close({
			// command
			//
			// A command of the current alias
			// https://github.com/sebglazebrook/aliases#usage
			command!: strings.MinRunes(1)

			// confirm
			//
			// Whether to confirm a command execution of the current alias
			// https://github.com/sebglazebrook/aliases#usage
			confirm?: bool

			// confirmation message
			//
			// A confirmation message of the current alias
			// https://github.com/sebglazebrook/aliases#usage
			confirmation_message?: strings.MinRunes(1)

			// conditional
			//
			// A conditional of the current alias
			// https://github.com/sebglazebrook/aliases#usage
			conditional?: strings.MinRunes(1)

			// backout seconds
			//
			// A backout of the current alias
			// https://github.com/sebglazebrook/aliases#usage
			backout_seconds?: int & >=0

			// conditional
			//
			// A unit test of the current alias
			// https://github.com/sebglazebrook/aliases#usage
			unit_test?: strings.MinRunes(1)

			// quiet
			//
			// Whether to display a command before execution of the current
			// alias
			// https://github.com/sebglazebrook/aliases#usage
			quiet?: bool
		})
		}
	})
}

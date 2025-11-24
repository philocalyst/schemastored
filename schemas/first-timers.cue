// first-timers-bot
//
// A bot that helps onboarding new open-source contributors.
package mypackage

#First_timers: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/first-timers.json")
	close({
		// Labels
		//
		// Sets the labels if "first-timers-only" is not what you are
		// looking for.
		labels?: [...string]

		// Template
		//
		// The path to your template, relative from the repository root.
		template?: string

		// Repository
		//
		// Specify a different repository than where the problem is. The
		// bot must be installed on the configured repository.
		repository?: string
	})
}

// WebContainer project configuration
//
// https://developer.stackblitz.com/docs/platform/project-config/
package mypackage

#Stackblitzrc: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/stackblitzrc.json")
	close({
		// Install npm dependencies when opening the project.
		//
		// Defaults to true. Set to false to disable.
		installDependencies?: bool

		// Execute a custom command when opening the project.
		//
		// If not provided, a command may be inferred based on the project
		// files (e.g. running `npm start`).
		startCommand?: matchN(>=1, [bool, string])

		// Expose environment variables to the terminal.
		env?: {
			[=~"^[a-zA-Z_]+[a-zA-Z0-9_]*$"]: _
		} & {
			[string]: matchN(>=1, [bool, string, number])
		}
	})
}

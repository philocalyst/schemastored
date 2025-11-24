// taskipy
//
// tasks runner for python projects
package mypackage

import "strings"

#Partial_taskipy: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/partial-taskipy.json")
	close({
		// tasks
		//
		// task definitions
		tasks?: close({
			{[=~"^.+$"]: #Task}
		})

		// variables
		//
		// variables used in your tasks
		variables?: close({
			{[=~"^[0-9a-zA-Z_-]+$"]: matchN(1, [#VariableValue, #Variable])}
		})
		settings?: #Settings
	})

	// command
	//
	// command as a string
	#Command: strings.MinRunes(1)

	// current working directory
	//
	// Set the working directory of the task relative to the root of
	// the project (where the pyproject.toml file is)
	#Cwd: strings.MinRunes(1)

	// settings
	//
	// global scope settings for taskipy
	#Settings: close({
		use_vars?: #UseVars
		cwd?:      #Cwd
	})

	#Task: matchN(1, [#Command, {
		cmd!:      #Command
		help?:     strings.MinRunes(1)
		use_vars?: #UseVars
		cwd?:      #Cwd
		...
	}])

	// use variables
	//
	// use variables flag
	#UseVars: bool

	#Variable: {
		var?:       #VariableValue
		recursive?: bool
		...
	}

	// variable value
	#VariableValue: strings.MinRunes(1)
}

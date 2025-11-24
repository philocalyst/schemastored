// workflow
//
// A workflow
package mypackage

import (
	"strings"
	"list"
)

#Warp_workflows: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/warp-workflows.json")
	close({
		// name
		//
		// A name of the current workflow
		// https://github.com/warpdotdev/warp-workflows/blob/main/FORMAT.md#name
		name!: strings.MinRunes(1)

		// command
		//
		// A command of the current workflow
		// https://github.com/warpdotdev/warp-workflows/blob/main/FORMAT.md#command
		command!: strings.MinRunes(1)

		// tags
		//
		// Tags of the current workflow
		// https://github.com/warpdotdev/warp-workflows/blob/main/FORMAT.md#tags
		tags?: list.UniqueItems() & [...strings.MinRunes(1)]
		description?: #."nullable-string"
		source_url?:  #url
		author?:      #."nullable-string"
		author_url?:  #url

		// shells
		//
		// Shells where the current workflow is valid
		// https://github.com/warpdotdev/warp-workflows/blob/main/FORMAT.md#shells
		shells?: list.UniqueItems() & [..."Zsh" | "zsh" | "Bash" | "bash" | "Fish" | "fish"]

		// arguments
		//
		// Arguments of the current workflow
		// https://github.com/warpdotdev/warp-workflows/blob/main/FORMAT.md#arguments
		arguments?: list.UniqueItems() & [...close({
			// name
			//
			// A name of the current argument
			// https://github.com/warpdotdev/warp-workflows/blob/main/FORMAT.md#argumentsname
			name!:        strings.MinRunes(1)
			description?: #."nullable-string"

			// default value
			//
			// A default value of the current argument
			// https://github.com/warpdotdev/warp-workflows/blob/main/FORMAT.md#argumentsdefault_value
			default_value?: null | bool | number | string
		})]
	})

	#: "nullable-string": matchN(1, [strings.MinRunes(1), null])

	#url: matchN(1, [strings.MinRunes(1) & =~"^https?://.+", null])
}

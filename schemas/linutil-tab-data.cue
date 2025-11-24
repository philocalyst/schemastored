// tab data
//
// Tab data
package mypackage

import (
	"list"
	"strings"
)

#Linutil_tab_data: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/linutil-tab-data.json")
	close({
		name!: #."string-property"

		// multi_selectable
		//
		// Whether the tab entries should be able to multi select
		multi_selectable?: bool

		// data
		//
		// The data of a tab
		data!: list.UniqueItems() & [_, ...] & [...close({
			name?:        #."string-property"
			script?:      #."string-property"
			description?: #."string-property"
			task_list?:   #."string-property"

			// preconditions
			//
			// Preconditions of a tab entry
			preconditions?: list.UniqueItems() & [_, ...] & [...close({
				// matches
				//
				// Whether to require the condition to match or not for a
				// precondition entry
				matches?: bool

				// data
				//
				// The data of a tab precondition entry
				data?: close({
					environment?: #."string-property"

					// command_exists
					//
					// The command pre-condition of a data
					command_exists?: null
					file?:           #."string-property"
				})

				// values
				//
				// The values of a tab precondition entry
				values?: list.UniqueItems() & [_, ...] & [...string]
			})]

			// entries
			//
			// The entries of a tab entry
			entries?: list.UniqueItems() & [_, ...] & [...close({
				name?:   #."string-property"
				script?: #."string-property"

				// matches
				//
				// Whether to require the condition to match or not for an entry
				matches?:     bool
				description?: #."string-property"
				task_list?:   #."string-property"
			})]
		})]
	})

	#: "string-property": strings.MinRunes(1) & =~"[^ ]"
}

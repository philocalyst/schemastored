// pattern manifest
package mypackage

import (
	"strings"
	"list"
	"struct"
)

#Pattern: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/pattern.json")
	close({
		// Unique id of this pattern
		id?: strings.MinRunes(1)

		// Machine readable name of the pattern
		name!: strings.MinRunes(1) & =~"^[a-z]+(?:-[a-z]+)*$"

		// Human readable name of the pattern
		displayName?: strings.MinRunes(1)

		// Semantic version of the pattern
		version!: =~"^\\d+\\.\\d+\\.\\d+(-[a-z]*){0,1}$"

		// Available semantic versions of the pattern
		versions?: [_, ...] & [...=~"^\\d+\\.\\d+\\.\\d+(-[a-z]*){0,1}$"]

		// Stability flag of the pattern
		flag?: =~"^alpha|beta|rc|stable$"

		// Array of tags describing the pattern
		tags?: list.UniqueItems() & [_, ...] & [...strings.MinRunes(1)]

		// Custom data object supplied by user
		data?: struct.MinFields(1)

		// Custom meta data object supplied by user
		meta?: struct.MinFields(1)

		// Custom options object supplied by user
		options?: struct.MinFields(1)

		// Dependencies of the pattern
		patterns?: struct.MinFields(1) & {
			{[=~"^.+$"]: =~"^(/)?([^/\u0000]+(/)?)+$"}
			...
		}

		// Dependencies of the pattern used for demo purposes
		demoPatterns?: null | bool | number | string | [...] | struct.MinFields(1) & {
			{[=~"^.+$"]: =~"^(/)?([^/\u0000]+(/)?)+$"}
			...
		}

		// Options for overriding of core pattern behaviour
		overrides?: struct.MinFields(1) & {
			// Custom mapping between patternplate files and paths to use in
			// exchange for this pattern
			files?: struct.MinFields(1) & {
				{[=~"^.+$"]: =~"^(/)?([^/\u0000]+(/)?)+$"}
				...
			}

			// Custom url to use as demo for this pattern
			demo?: string
			...
		}

		// Technical values saved by patternplate core
		"_patternplate"?: {
			...
		}
	})
}

// JSON schema for any Grunt task
package mypackage

import "list"

#Grunt_task: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/grunt-task")
	options?: {
		...
	}
	{[!~"^(options)$"]: matchN(>=1, [#fileFormat, #dynamic])}

	#dynamic: {
		// Must be set to true to use properties other than 'src' and
		// 'dest'
		expand?: bool

		// All 'src' matches are relative to (but don't include) this path
		cwd?: string

		// Destination path prefix.
		dest?: string

		// Replace any existing extension with this value in generated
		// 'dest' paths.
		ext?: string

		// Used to indicate where the period indicating the extension is
		// located.
		extDot?: "first" | "last"

		// The 'filter' property can help you target files with a greater
		// level of detail
		filter?: "isFile" | "isDirectory" | "isBlockDevice" | "isCharacterDevice" | "isSymbolicLink" | "isFIFO" | "isSocket"

		// Remove all path parts from generated 'dest' paths
		flatten?: bool

		// If set, patterns without slashes will be matched against the
		// basename of the path if it contains slashes. For example,
		// 'a?b' would match the path '/xyz/123/acb', but not
		// '/xyz/acb/123'.
		matchBase?: bool

		// If set to 'true' then the operation will include non-matching
		// patterns. Combined with grunt's '--verbose' flag, this option
		// can help debug file path issues.
		nonull?: bool

		// This function is called for each matched 'src' file, (after
		// extension renaming and flattening).
		rename?: string

		// Pattern(s) to match, relative to the 'cwd'.
		src!: list.UniqueItems() & [_, ...] & [...string]
		...
	}

	#fileFormat: null | bool | number | string | [...] | {
		files?: matchN(1, [{
			[string]: string | list.UniqueItems() & [_, ...] & [...string]
		}, [...#dynamic]])
		...
	}
}

// JSON schema for Visual Studio's file nesting feature
package mypackage

import (
	"list"
	"struct"
)

#Vs_nesting: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/vs-nesting.json")

	// Determines if this is the root nesting config file and no
	// further inheritance is required.
	root?: bool

	// Contains a collection of nesting rule providers specified in
	// the order to be applied.
	dependentFileProviders?: {
		// Add nesting rules in the order to be applied by corresponding
		// provider, where each rule entry has a form 'child: collection
		// of potential parents'.
		add?: #providers

		// Remove specified nesting rules if they are merged from higher
		// level nesting settings.
		remove?: matchN(1, [#providers, "*"])
		...
	}

	#: "ext-ext": close({
		{[=~"^(\\.[^/\\\\]+|\\*)$"]: list.UniqueItems() & [...#fileExtension]}
	})

	#: "file-ext": close({
		{[=~"^([^/\\\\|:><\"?\\*]+|\\*)$"]: list.UniqueItems() & [...#fileExtension]}
	})

	#: "file-file": close({
		{[=~"^[^/\\\\|:><\"?\\*]+$"]: list.UniqueItems() & [...#fileName]}
	})

	#fileExtension: null | bool | number | =~"^\\.[^/\\\\]+$" | [...] | {
		...
	}

	#fileName: null | bool | number | =~"^[^/\\\\|:><\"?\\*]+$" | [...] | {
		...
	}

	#providers: {
		// If this exist, files with an additional extension should nest
		// under file without additional extension. Example:
		// file.html.css nest under file.html
		addedExtension?: struct.MaxFields(0)

		// If this exists, files with "extra" extension part in the file
		// name should nest under files without it, but having same name
		// and last extension. Example: file.min.js nest under file.js.
		pathSegment?: close({
			// Add nesting rules in the order to be applied by corresponding
			// provider, where each rule entry has a form 'child: collection
			// of potential parents'.
			add?: null | bool | number | string | [...] | {
				".*"?: list.UniqueItems() & [...#fileExtension]
				...
			}

			// Remove specified nesting rules if they are merged from higher
			// level nesting settings.
			remove?: matchN(1, [{
				[string]: list.UniqueItems() & [...#fileExtension]
			}, "*"])
		})

		// Nest files with specific extensions under other specific
		// extensions
		extensionToExtension?: null | bool | number | string | [...] | close({
			// Add nesting rules in the order to be applied by corresponding
			// provider, where each rule entry has a form 'child: collection
			// of potential parents'.
			add?: #."ext-ext"

			// Remove specified nesting rules if they are merged from higher
			// level nesting settings.
			remove?: matchN(1, [#."ext-ext", "*"])
		})

		// Nest specific file names under other specific file names
		fileToFile?: null | bool | number | string | [...] | close({
			// Add nesting rules in the order to be applied by corresponding
			// provider, where each rule entry has a form 'child: collection
			// of potential parents'.
			add?: #."file-file"

			// Remove specified nesting rules if they are merged from higher
			// level nesting settings.
			remove?: matchN(1, [#."file-file", "*"])
		})

		// Nest files with specified suffixes under files with specified
		// extensions.
		fileSuffixToExtension?: null | bool | number | string | [...] | close({
			// Add nesting rules in the order to be applied by corresponding
			// provider, where each rule entry has a form 'child: collection
			// of potential parents'.
			add?: #."file-ext"

			// Remove specified nesting rules if they are merged from higher
			// level nesting settings.
			remove?: matchN(1, [#."file-ext", "*"])
		})

		// A greedy version of 'extensionToExtension' and has * as the
		// only child key
		allExtensions?: close({
			// Add nesting rules in the order to be applied by corresponding
			// provider, where each rule entry has a form 'child: collection
			// of potential parents'.
			add?: null | bool | number | string | [...] | {
				".*"?: list.UniqueItems() & [...#fileExtension]
				...
			}

			// Remove specified nesting rules if they are merged from higher
			// level nesting settings.
			remove?: matchN(1, [{
				".*"?: [...#fileExtension]
				...
			}, "*"])
		})
		...
	}
	...
}

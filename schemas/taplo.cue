// Taplo Configuration Schema
package mypackage

import "net"

#Taplo: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/taplo.json")
	close({
		// Files to exclude (ignore).
		//
		// A list of Unix-like
		// [glob](https://en.wikipedia.org/wiki/Glob_(programming)) path
		// patterns. Globstars (`**`) are supported.
		//
		// Relative paths are **not** relative to the configuration file,
		// but rather depends on the tool using the configuration.
		//
		// This has priority over `include`.
		exclude?: null | [...string]

		// Formatting options.
		formatting?: matchN(>=1, [#OptionsIncomplete, null])

		// Files to include.
		//
		// A list of Unix-like
		// [glob](https://en.wikipedia.org/wiki/Glob_(programming)) path
		// patterns. Globstars (`**`) are supported.
		//
		// Relative paths are **not** relative to the configuration file,
		// but rather depends on the tool using the configuration.
		//
		// Omitting this property includes all files, **however an empty
		// array will include none**.
		include?: null | [...string]
		plugins?: null | {
			[string]: #Plugin
		}

		// Rules are used to override configurations by path and keys.
		rule?: [...#Rule]

		// Schema validation options.
		schema?: matchN(>=1, [#SchemaOptions, null])
	})

	// All the formatting options.
	#OptionsIncomplete: {
		// Align consecutive comments after entries and items vertically.
		//
		// This applies to comments that are after entries or array items.
		align_comments?: null | bool

		// Align entries vertically.
		//
		// Entries that have table headers, comments, or blank lines
		// between them are not aligned.
		align_entries?: null | bool

		// If `align_comments` is true, apply the alignment in cases where
		// there's only one comment.
		align_single_comments?: null | bool

		// The maximum amount of consecutive blank lines allowed.
		allowed_blank_lines?: null | int & >=0.0

		// Automatically collapse arrays if they fit in one line.
		//
		// The array won't be collapsed if it contains a comment.
		array_auto_collapse?: null | bool

		// Automatically expand arrays to multiple lines once they exceed
		// the configured `column_width`.
		array_auto_expand?: null | bool

		// Put trailing commas for multiline arrays.
		array_trailing_comma?: null | bool

		// Target maximum column width after which arrays are expanded
		// into new lines.
		//
		// This is best-effort and might not be accurate.
		column_width?: null | int & >=0.0

		// Omit whitespace padding inside single-line arrays.
		compact_arrays?: null | bool

		// Omit whitespace around `=`.
		compact_entries?: null | bool

		// Omit whitespace padding inside inline tables.
		compact_inline_tables?: null | bool

		// Use CRLF line endings
		crlf?: null | bool

		// Indent entries under tables.
		indent_entries?: null | bool

		// Indentation to use, should be tabs or spaces but technically
		// could be anything.
		indent_string?: null | string

		// Indent subtables if they come in order.
		indent_tables?: null | bool

		// Expand values (e.g.) inside inline tables where possible.
		inline_table_expand?: null | bool

		// Alphabetically reorder array values that are not separated by
		// blank lines.
		reorder_arrays?: null | bool

		// Alphabetically reorder keys that are not separated by blank
		// lines.
		reorder_keys?: null | bool

		// Add trailing newline to the source.
		trailing_newline?: null | bool
		...
	}

	// A plugin to extend Taplo's capabilities.
	#Plugin: {
		// Optional settings for the plugin.
		settings?: _
		...
	}

	// A rule to override options by either name or file.
	#Rule: close({
		// Files that are excluded from this rule.
		//
		// A list of Unix-like
		// [glob](https://en.wikipedia.org/wiki/Glob_(programming)) path
		// patterns.
		//
		// Relative paths are **not** relative to the configuration file,
		// but rather depends on the tool using the configuration.
		//
		// This has priority over `include`.
		exclude?: null | [...string]

		// Formatting options.
		formatting?: matchN(>=1, [#OptionsIncomplete, null])

		// Files this rule is valid for.
		//
		// A list of Unix-like
		// [glob](https://en.wikipedia.org/wiki/Glob_(programming)) path
		// patterns.
		//
		// Relative paths are **not** relative to the configuration file,
		// but rather depends on the tool using the configuration.
		//
		// Omitting this property includes all files, **however an empty
		// array will include none**.
		include?: null | [...string]

		// Keys the rule is valid for in a document.
		//
		// A list of Unix-like
		// [glob](https://en.wikipedia.org/wiki/Glob_(programming))
		// dotted key patterns.
		//
		// This allows enabling the rule for specific paths in the
		// document.
		//
		// For example:
		//
		// - `package.metadata` will enable the rule for everything inside
		// the `package.metadata` table, including itself.
		//
		// If omitted, the rule will always be valid for all keys.
		keys?: null | [...string]

		// The name of the rule.
		//
		// Used in `taplo::<name>` comments.
		name?: null | string

		// Schema validation options.
		schema?: matchN(>=1, [#SchemaOptions, null])
	})

	// Options for schema validation and completion.
	//
	// Schemas in rules with defined keys are ignored.
	#SchemaOptions: close({
		// Whether the schema should be enabled or not.
		//
		// Defaults to true if omitted.
		enabled?: null | bool

		// A local file path to the schema, overrides `url` if set.
		//
		// URLs are also accepted here, but it's not a guarantee and might
		// change in newer releases. Please use the `url` field instead
		// whenever possible.
		path?: null | string

		// A full absolute URL to the schema.
		//
		// The url of the schema, supported schemes are `http`, `https`,
		// `file` and `taplo`.
		url?: null | net.AbsURL
	})
}

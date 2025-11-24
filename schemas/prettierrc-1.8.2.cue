// Schema for .prettierrc
package mypackage

#Prettierrc_1_8_2: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/prettierrc-1.8.2.json")
	matchN(2, [#optionsDefinition & {
		...
	}, #overridesDefinition & {
		...
	}])

	#optionsDefinition: null | bool | number | string | [...] | {
		// Include parentheses around a sole arrow function parameter.
		arrowParens?: "avoid" | "always"

		// Print spaces between brackets in object literals.
		bracketSpacing?: bool

		// Insert @format pragma into file's first docblock comment.
		insertPragma?: bool

		// Put the > of a multi-line JSX element at the end of the last
		// line instead of being alone on the next line.
		jsxBracketSameLine?: bool

		// Specify which parser to use.
		parser?: "babylon" | "flow" | "typescript" | "postcss" | "json" | "graphql" | "markdown"

		// Specify the line length that the printer will wrap on.
		printWidth?: int

		// How to wrap prose.
		proseWrap?: "always" | "never" | "preserve"

		// Require either '@prettier' or '@format' to be present in the
		// file's first docblock comment in order for it to be formatted.
		requirePragma?: bool

		// Print semicolons at the ends of statements.
		semi?: bool

		// Use single quotes instead of double quotes.
		singleQuote?: bool

		// Specify the number of spaces per indentation-level.
		tabWidth?: int

		// Print trailing commas wherever possible.
		trailingComma?: "none" | "all" | "es5"

		// Indent lines with tabs instead of spaces.
		useTabs?: bool
		...
	}

	#overridesDefinition: null | bool | number | string | [...] | {
		// Provide a list of patterns to override prettier configuration.
		overrides?: [...close({
			// Include these files in this override.
			files!: matchN(1, [string, [...string]])

			// Exclude these files from this override.
			excludeFiles?: matchN(1, [string, [...string]])
			options?: #optionsDefinition
		})]
		...
	}
}

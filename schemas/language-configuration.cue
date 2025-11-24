// Language configuration
//
// Configuration file for language features in VS Code and Visual
// Studio.
package mypackage

#Language_configuration: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/language-configuration.json")

	// The language's comment settings.
	comments?: {
		// The line comment token, like `// this is a comment`.
		lineComment?:  string
		blockComment?: #charPair
		...
	}

	// The language's brackets.
	brackets?: [...#charPair]

	// The language's auto closing pairs. The 'close' character is
	// automatically inserted with the 'open' character is typed.
	autoClosingPairs?: [...matchN(>=1, [#charPair, {
		open!:  string
		close!: string
		notIn?: [...string]
		...
	}])]

	// What characters must be after the cursor for bracket or quote
	// autoclosing to occur.
	autoCloseBefore?: string

	// The language's surrounding pairs. When the 'open' character is
	// typed on a selection, the selected string is surrounded by the
	// open and close characters.
	surroundingPairs?: [...matchN(>=1, [#charPair, {
		open!:  string
		close!: string
		...
	}])]

	// The language's folding rules.
	folding?: {
		// Region markers used by the language.
		markers?: {
			start?: matchN(>=1, [string, #regexp])
			end?: matchN(>=1, [string, #regexp])
			...
		}
		...
	}

	// The language's word definition.
	wordPattern?: matchN(>=1, [string, #regexp])

	// The language's indentation settings.
	indentationRules?: {
		// If a line matches this pattern, then all the lines after it
		// should be unindented once (until another rule matches).
		decreaseIndentPattern!: matchN(>=1, [string, #regexp])

		// If a line matches this pattern, then all the lines after it
		// should be indented once (until another rule matches).
		increaseIndentPattern!: matchN(>=1, [string, #regexp])

		// If a line matches this pattern, then only the next line after
		// it should be indented once.
		indentNextLinePattern?: matchN(>=1, [string, #regexp])

		// If a line matches this pattern, then its indentation should not
		// be changed and it should not be evaluated against the other
		// rules.
		unIndentedLinePattern?: matchN(>=1, [string, #regexp])
		...
	}

	// The language's rules to be evaluated when pressing Enter.
	onEnterRules?: [...{
		beforeText!: matchN(>=1, [string, #regexp])
		afterText?: matchN(>=1, [string, #regexp])
		previousLineText?: matchN(>=1, [string, #regexp])
		action!: {
			indent!:     "none" | "indent" | "indentOutdent" | "outdent"
			appendText?: string
			removeText?: int & >=1
			...
		}
		...
	}]

	#charPair: [string, string] & [_, _, ...]

	#regexp: {
		pattern!: string
		flags?:   string
		...
	}
	...
}

package mypackage

#Postcssrc: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/postcssrc.json")
	close({
		// A special syntax parser (for example, SCSS).
		parser?: matchN(1, [string, false])

		// A special syntax output generator (for example, Midas).
		stringifier?: matchN(1, [string, false])

		// An object providing a syntax parser and a stringifier.
		syntax?: matchN(1, [string, false])

		// Source map options.
		map?: false | "absolute" | "inline" | "sourcesContent"

		// The input file name (most runners set it automatically).
		from?: string

		// The output file name (most runners set it automatically).
		to?: string
		plugins?: matchN(1, [[...#ConfigPlugin], {
			[string]: #ConfigPlugin
		}])
	})

	#ConfigPlugin: matchN(1, [{
		...
	}, false])
}

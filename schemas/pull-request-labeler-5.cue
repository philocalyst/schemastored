// Pull Request Labeler
//
// A GitHub Action for automatically labelling pull requests.
package mypackage

#Pull_request_labeler_5: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/pull-request-labeler-5.json")
	[string]: [...matchN(>=1, [close({
		// All
		all!: [...#match]
	}), close({
		// Any
		any!: [...#match]
	}), #match])]
	// Match
	#match: matchN(1, [{
		"changed-files"!: _
		...
	}, {
		"base-branch"!: _
		...
	}, {
		"head-branch"!: _
		...
	}]) & close({
		"changed-files"?: [...matchN(1, [{
			"any-glob-to-any-file"!: _
			...
		}, {
			"any-glob-to-all-files"!: _
			...
		}, {
			"all-globs-to-any-file"!: _
			...
		}, {
			"all-globs-to-all-files"!: _
			...
		}]) & close({
			"any-glob-to-any-file"?:   #stringOrStringArray
			"any-glob-to-all-files"?:  #stringOrStringArray
			"all-globs-to-any-file"?:  #stringOrStringArray
			"all-globs-to-all-files"?: #stringOrStringArray
		})]
		"base-branch"?: #stringOrStringArray
		"head-branch"?: #stringOrStringArray
	})

	#stringOrStringArray: matchN(1, [string, [...string]])
}

// Pull Request Labeler
//
// A GitHub Action for automatically labelling pull requests.
package mypackage

#Pull_request_labeler: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/pull-request-labeler.json")
	[string]: string | [...matchN(>=1, [string, null | bool | number | string | [...] | {
		// Any
		any?: [...string]

		// All
		all?: [...string]
		...
	}])]
}

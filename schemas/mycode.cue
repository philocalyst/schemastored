// JSON schema for mycode.js files
package mypackage

import "strings"

#Mycode: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/mycode.json")

	// Script that is executed by passing a string to the
	// host-provided eval function.
	Eval?: #classification

	// Script that is executed by passing a string to the 'Function'
	// constructor.
	Function?: #classification

	// Script that is executed by passing a string to the
	// 'setTimeout', 'setImmediate', or 'setInterval' functions.
	ScriptBlock?: #classification

	// An array of urls or files that are classified as 'MyCode'.
	MyCode?: #includes

	// An array of urls or files that are classified as 'LibraryCode'.
	Libraries?: #includes

	// An array of urls or files that are classified as
	// 'UnrelatedCode'.
	Unrelated?: #includes

	#classification: "MyCode" | "LibraryCode" | "UnrelatedCode"

	#includes: [...strings.MinRunes(1)]
	...
}

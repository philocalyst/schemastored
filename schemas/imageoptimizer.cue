// Schema for imageoptimizer.json files
package mypackage

import "strings"

#Imageoptimizer: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/imageoptimizer.json")

	// An array of optimization rules
	optimizations?: [_, ...] & [...{
		// An array of globbing patterns of files/folders to include in
		// the optimization
		includes!: [...strings.MinRunes(1)]

		// An array of globbing patterns of files/folders to exclude in
		// the optimization
		excludes?: [...strings.MinRunes(1)]

		// When set to true, images are compressed a lot more but with a
		// slight quality loss that may not be visible to the human eye.
		lossy?: bool
		...
	}]
	...
}

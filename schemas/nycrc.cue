package mypackage

#Nycrc: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/nycrc.json")

	// Name of configuration to extend from.
	extends?: string

	// Whether or not to instrument all files (not just the ones
	// touched by your test suite).
	all?: bool

	// Check whether coverage is within thresholds, fail if not
	"check-coverage"?: bool

	// List of extensions that nyc should attempt to handle in
	// addition to .js
	extension?: [...string]

	// List of files to include for coverage.
	include?: [...string]

	// List of files to exclude for coverage.
	exclude?: [...string]

	// The names of custom reporter to show coverage results.
	reporter?: [...string]

	// Where to put the coverage report files.
	"report-dir"?: string

	// Don't show files with 100% statement, branch, and function
	// coverage
	"skip-full"?: bool

	// Directory to output raw coverage information to.
	"temp-dir"?: string
	...
}

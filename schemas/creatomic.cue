// JSON schema for Creatomic configuration file
package mypackage

#Creatomic: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/creatomic.json")

	// Control whether tslint is enabled for TypeScript files or not.
	"tslint.enable"?: bool

	// Control whether tslint is enabled for JavaScript files or not.
	"tslint.jsEnable"?: bool

	// An additional rules directory
	"tslint.rulesDirectory"?: string | [...string]

	// Validate a file when there is only a default tslint
	// configuration is found
	"tslint.validateWithDefaultConfig"?: bool

	// The path to the rules configuration file
	"tslint.configFile"?: string

	// Control if TypeScript definition files should be ignored
	"tslint.ignoreDefinitionFiles"?: bool

	// Configure glob patterns of file paths to exclude from linting
	"tslint.exclude"?: string | [...string]

	// Run the linter on save (onSave) or on type (onType)
	"tslint.run"?: "onSave" | "onType"

	// A path added to NODE_PATH when resolving the tslint module.
	"tslint.nodePath"?: string

	// Turns auto fix on save on or off, or defines which rules (e.g.
	// `no-var-keyword`) to auto fix on save.
	"tslint.autoFixOnSave"?: bool | [...string]

	// Always show rule failures as warnings, independent of the
	// tslint configuration.
	"tslint.alwaysShowRuleFailuresAsWarnings"?: bool
	...
}

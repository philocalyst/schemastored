// A MUSE program descriptor file
package mypackage

#Amx_muse: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/amx-muse.json")

	// Program ID
	//
	// Globally unique program ID, special characters are not allowed
	id!: =~"^[a-zA-z0-9_-]+$"

	// Program Description
	//
	// A description of the program that may be used by user
	// interfaces
	description?: string

	// Auto-start Disabled
	//
	// Disable the auto-start of the script on system boot
	disabled?: bool

	// Environment Variables
	//
	// Name/Value pairs that can be used to set configuration of a
	// program
	envvars?: [string]: string

	// Program Scope
	//
	// The scope (location) to which the script belongs. Leave blank
	// for global scope
	scope?: =~"^[a-zA-z0-9_\\.-]*$"

	// Programming Language
	//
	// The language the program is written in
	provider!: "groovy" | "javascript" | "python"

	// Program File Name
	//
	// The file name of the main entry point of the program. Defaults
	// to index.<extension>
	script?: string
	...
}

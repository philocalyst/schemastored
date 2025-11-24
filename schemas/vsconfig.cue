// JSON schema for Visual Studio component configuration files
package mypackage

import "strings"

#Vsconfig: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/vsconfig.json")

	// The version of the component configuration file format.
	version?: =~"^(\\d+\\.)?(\\d+\\.)?(\\d+\\.)?(\\d+)$"

	// An array of Visual Studio component names.
	components!: [...strings.MinRunes(1)]

	// An array of Visual Studio extensions. These can be URLs to
	// marketplace extensions or paths to private VSIX files.
	extensions?: [...strings.MinRunes(1)]
	...
}

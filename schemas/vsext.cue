// JSON schema for Visual Studio extension pack manifests
package mypackage

import "strings"

#Vsext: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/vsext.json")

	// A unique identifier for the extension pack. This is to uniquely
	// identify the extension pack and will not be shown to the user.
	id?: strings.MinRunes(1)

	// The name of the extension pack.
	name?: strings.MinRunes(1)

	// A short description of the extension pack.
	description?: strings.MinRunes(1)

	// The version of the extension pack.
	version!: =~"^(\\d+\\.)?(\\d+\\.)?(\\d+\\.)?(\\d+)$"

	// A list of extension objects.
	extensions?: [...null | bool | number | string | [...] | {
		// The name of the extension.
		name?: strings.MinRunes(1)

		// The unique ID of the extension.
		vsixId!: strings.MinRunes(1)
		...
	}]
	...
}

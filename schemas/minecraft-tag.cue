// Minecraft Data Pack Tag
//
// A tag's for a Minecraft data pack config schema
package mypackage

#Minecraft_tag: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/minecraft-tag.json")
	replace?: bool

	// Values
	values!: [...matchN(1, [matchN(>=1, [=~"^[a-z0-9_.-]+:[a-z0-9_.-]+", =~"^#[a-z0-9_.-]+:[a-z0-9_.-]+"]), {
		id?: matchN(>=1, [=~"^[a-z0-9_.-]+:[a-z0-9_.-]+", =~"^#[a-z0-9_.-]+:[a-z0-9_.-]+"])

		// Whether it's required for the current data pack
		required?: bool
		...
	}])]
	...
}

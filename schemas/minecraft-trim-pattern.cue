// Minecraft Data Pack Trim Pattern
//
// A trim pattern for a Minecraft data pack config schema
package mypackage

#Minecraft_trim_pattern: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/minecraft-trim-pattern.json")
	asset_id!: string
	description!: {
		color?:     string
		translate!: string
		...
	}
	template_item!: string
	...
}

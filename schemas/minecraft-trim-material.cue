// Minecraft Data Pack Trim Material
//
// A trim material for a Minecraft data pack config schema
package mypackage

#Minecraft_trim_material: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/minecraft-trim-material.json")
	asset_name!: string
	description!: {
		color!:     string
		translate!: string
		...
	}
	ingredient!:       string
	item_model_index!: number
	...
}

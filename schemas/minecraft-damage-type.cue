// Minecraft Data Pack Damage Type
//
// A damage type's for a Minecraft data pack config schema
package mypackage

#Minecraft_damage_type: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/minecraft-damage-type.json")
	message_id!:         string
	scaling!:            "never" | "always" | "when_caused_by_living_non_player"
	exhaustion!:         number
	effects?:            "hurt" | "thorns" | "drowning" | "burning" | "poking" | "freezing"
	death_message_type?: "default" | "fall_variants" | "intentional_game_design"
	...
}

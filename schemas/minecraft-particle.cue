// Minecraft Resource Pack Particle
//
// A particle for a Minecraft resource pack config schema
package mypackage

#Minecraft_particle: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/minecraft-particle.json")
	textures!: [...string]
	...
}

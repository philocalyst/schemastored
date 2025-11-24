// Minecraft Data Pack Dimension Type
//
// Configuration file defining a dimension type for a data pack
// for Minecraft.
package mypackage

import "math"

#Minecraft_dimension_type: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/minecraft-dimension-type.json")

	// Name
	//
	// The resource location used for the dimension type.
	name?: string

	// Ultrawarm
	//
	// Whether the dimensions behaves like the nether (water
	// evaporates and sponges dry) or not. Also lets stalactites drip
	// lava and causes lava to spread faster and thinner.
	ultrawarm?: bool

	// Natural
	//
	// When true, nether portals can spawn zombified piglins. When
	// false, compasses spin randomly, and using a bed to set the
	// respawn point or sleep, is disabled.
	natural?: bool

	// Coordinate Scale
	//
	// The multiplier applied to coordinates when traveling to the
	// dimension.
	coordinate_scale?: number

	// Has Skylight
	//
	// Whether the dimension has skylight access or not.
	has_skylight?: bool

	// Has Ceiling
	//
	// Whether the dimension has a bedrock ceiling or not.
	has_ceiling?: bool

	// Ambient Light
	//
	// How much light the dimension has.
	ambient_light?: number

	// Fixed Time
	//
	// If this is set to a number, the time of the day is the
	// specified value.
	fixed_time?: matchN(>=1, [bool, int & >=0 & <=24000])

	// Piglin Safe
	//
	// Whether piglins shake and transform to zombified piglins.
	piglin_safe?: bool

	// Bed Words
	//
	// When false, the bed blows up when trying to sleep.
	bed_works?: bool

	// Respawn Anchor Works
	//
	// Whether players can charge and use respawn anchors.
	respawn_anchor_works?: bool

	// Has Raids
	//
	// Whether players with the Bad Omen effect can cause a raid.
	has_raids?: bool

	// Logical Height
	//
	// The maximum height to which chorus fruits and nether portals
	// can bring players within this dimension. This excludes portals
	// that were already built above the limit as they still connect
	// normally.
	logical_height?: int

	// Minimum Y
	//
	// The minimum height in which blocks can exist within this
	// dimension.
	min_y?: int & math.MultipleOf(16) & >=-2032 & <=2031

	// Height
	//
	// The total height in which blocks can exist within this
	// dimension.
	height?: int & math.MultipleOf(16) & >=0 & <=4096

	// Infiniburn
	//
	// A resource location defining what block tag to use for
	// infiniburn.
	infiniburn?: string

	// Effects
	//
	// Determines the dimension effect used for this dimension.
	effects?: "minecraft:overworld" | "minecraft:the_nether" | "minecraft:the_end"
	...
}

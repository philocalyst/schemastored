// Minecraft Data Pack Dimension
//
// Configuration file defining a dimension for a data pack for
// Minecraft.
package mypackage

import "math"

#Minecraft_dimension: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/minecraft-dimension.json")

	// Type
	//
	// The namespaced ID of the dimension type.
	type?: matchN(>=1, ["minecraft:overworld" | "minecraft:overworld_caves" | "minecraft:the_nether" | "minecraft:the_end", #dimensionType])

	// generator
	//
	// Generation settings used for that dimension.
	generator?: matchN(2, [matchIf({
		type?: "minecraft:flat"
		...
	}, {
		// superflat options
		//
		// Superflat settings.
		settings?: {
			// Layers
			//
			// Layer settings.
			layers?: [...{
				// Height
				//
				// The number of blocks in the layer.
				height?: int

				// Block
				//
				// The block the layer is made of.
				block?: string
				...
			}]

			// Biome
			//
			// The single biome of the world.
			biome?: string

			// Lakes
			//
			// Whether or not to generate lakes. If set to true, then water
			// and lava lakes generate often even in biomes where lakes don't
			// normally generate. Lava lakes generate surrounded by different
			// types of stone and ores from the overworld.
			lakes?: bool

			// Features
			//
			// Whether or not to generate biome-specific decorations like
			// trees, grass, flowers, cacti, etc.
			features?: bool

			// structure options
			//
			// Structure settings.
			structures?: {
				// stronghold options
				//
				// Settings for how strongholds should be spawned.
				stronghold?: {
					// Distance
					//
					// Controls how far apart the strongholds are.
					distance?: int

					// Count
					//
					// How many strongholds to generate.
					count?: int

					// Spread
					spread?: int
					...
				}

				// structures
				//
				// Map of structures to use in this dimension.
				structures?: [string]: {
					// Spacing
					//
					// Average distance between two structure placement attempts of
					// this type in chunks.
					spacing?: int

					// Separation
					//
					// Minimum distance between two structures of this type in chunks;
					// must be less than spacing.
					separation?: int

					// Salt
					//
					// A number that assists in randomization.
					salt?: int
					...
				}
				...
			}
			...
		}
		...
	}, _) & {
		...
	}, matchIf({
		type?: "minecraft:noise"
		...
	}, {
		// Seed
		//
		// The seed used to generate the dimension. In most cases, this is
		// exactly the same as the world seed, but can be different and
		// the dimension generated is based upon this seed and not the
		// world seed.
		seed?: int

		// Settings
		//
		// The noise settings used in the terrain generator. Can be set to
		// a string to use a preset defined in the
		// worldgen/noise_settings folder with a list of customized
		// options.
		settings?: string | {
			...
		}

		// biome source
		//
		// Settings dictating which biomes and biome shapes.
		biome_source?: {
			// Seed
			//
			// The seed used for biome generation.
			seed?: int

			// Biomes
			//
			// A list of biome IDs to generate.
			biomes?: [...]

			// Type
			//
			// The type of biome generation.
			type?: matchN(5, [matchIf(string, string, _) & string, matchIf(string, string, _) & string, matchIf(string, string, _) & string, matchIf(string, matchN(>=1, [string, string]), _) & string, matchIf(string, string, _) & string])
			...
		}
		...
	}, _) & {
		...
	}]) & {
		// Type
		//
		// The ID of the generator.
		type?: "minecraft:flat" | "minecraft:noise" | "minecraft:debug"
		...
	}

	// dimension type
	//
	// Configuration file defining a dimension type for a data pack
	// for Minecraft.
	#dimensionType: {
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

	// noise options
	#noise: {
		// First Octave
		//
		// The lower the value, the smoother the changes in altitude will
		// be, making biome edges smoother.
		firstOctave?: int

		// Amplitudes
		//
		// A list of floats. Using more values allows for greater
		// precision. Higher absolute values seem to make the altitude
		// reach greater absolute values.
		amplitudes?: [...number]
		...
	}
	...
}

// Minecraft Data Pack Biome
//
// Configuration file defining a biome for a data pack for
// Minecraft
package mypackage

import (
	"strings"
	"list"
)

#Minecraft_biome: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/minecraft-biome.json")

	// Used for terrain noise generation. Biomes with positive depth
	// are considered land, biomes with negative depth are oceans
	// https://minecraft.wiki/w/Custom_biome
	depth?: number

	// Used for terrain noise generation. Vertically stretches the
	// terrain. Lower values produce flatter terrain
	// https://minecraft.wiki/w/Custom_biome
	scale?: number

	// Controls if the current biome has precipitation
	has_precipitation?: bool
	category?:          "none" | "taiga" | "extreme_hills" | "jungle" | "mesa" | "plains" | "savanna" | "icy" | "the_end" | "beach" | "forest" | "ocean" | "desert" | "river" | "swamp" | "mushroom" | "nether"

	// A temperature for the current biome
	// https://minecraft.wiki/w/Custom_biome
	temperature?: number

	// A temperature modifier for the current biome
	// https://minecraft.wiki/w/Custom_biome
	temperature_modifier?: "none" | "frozen"

	// A grass and foliage color for the current biome
	// https://minecraft.wiki/w/Custom_biome
	downfall?:              >=0 & <=1
	player_spawn_friendly?: bool

	// Spawns passive mobs as long as random value is less than this
	// https://minecraft.wiki/w/Custom_biome
	creature_spawn_friendly?: >=0 & <=1

	// effect options
	//
	// Effect options for the current biome
	// https://minecraft.wiki/w/Custom_biome
	effects?: close({
		// A fog color
		// https://minecraft.wiki/w/Custom_biome
		fog_color?: int

		// Decimal value converted from Hex color to use for tree leaves
		// and vines. If not present, the value depends on humidity and
		// temperature
		// https://minecraft.wiki/w/Custom_biome
		foliage_color?: int

		// A grass color
		// https://minecraft.wiki/w/Custom_biome
		grass_color?: int

		// A sky color
		// https://minecraft.wiki/w/Custom_biome
		sky_color?: int

		// A water color
		// https://minecraft.wiki/w/Custom_biome
		water_color?: int

		// Decimal value converted from Hex color to use for fog
		// https://minecraft.wiki/w/Custom_biome
		water_fog_color?: int

		// A grass color modifier
		// https://minecraft.wiki/w/Custom_biome
		grass_color_modifier?: "none" | "dark_forest" | "swamp"

		// particle options
		//
		// Particle options for the current biome
		// https://minecraft.wiki/w/Custom_biome
		particle?: close({
			// A particle spawning frequency for the current biome
			// https://minecraft.wiki/w/Custom_biome
			probability?: >=0 & <=1

			// particle options
			//
			// A particle type for the current biome
			// https://minecraft.wiki/w/Custom_biome
			options?: matchN(6, [matchIf({
				type?: "item"
				...
			}, close({
				// A particle type for the current biome
				// https://minecraft.wiki/w/Custom_biome
				type?: string

				// A particle state for the current biome
				// https://minecraft.wiki/w/Custom_biome
				value?: {
					// A particle identifier for the current biome
					// https://minecraft.wiki/w/Custom_biome
					Name?: strings.MinRunes(1)
					{[!~"^(Name)$"]: _}
				}

				// A particle namespaced identifier for the current biome
				// https://minecraft.wiki/w/Custom_biome
				id?: strings.MinRunes(1)

				// A particle amount for the current biome
				// https://minecraft.wiki/w/Custom_biome
				Count?: int & >=0

				// A particle NBT data for the current biome
				// https://minecraft.wiki/w/Custom_biome
				tag?: strings.MinRunes(1)
			}), _) & {
				...
			}, matchIf({
				type?: "dust"
				...
			}, close({
				// A particle type for the current biome
				// https://minecraft.wiki/w/Custom_biome
				type?: string

				// A particle state for the current biome
				// https://minecraft.wiki/w/Custom_biome
				value?: {
					// A particle identifier for the current biome
					// https://minecraft.wiki/w/Custom_biome
					Name?: strings.MinRunes(1)
					{[!~"^(Name)$"]: _}
				}

				// A dust color for the current biome
				// https://minecraft.wiki/w/Custom_biome
				color?: list.MaxItems(3) & [...>=0 & <=1] & [_, _, _, ...]

				// A particle size for the current biome
				// https://minecraft.wiki/w/Custom_biome
				scale?: number
			}), _) & {
				...
			}, matchIf({
				type?: "dust_color_transition"
				...
			}, close({
				// A particle type for the current biome
				// https://minecraft.wiki/w/Custom_biome
				type?: string

				// A particle state for the current biome
				// https://minecraft.wiki/w/Custom_biome
				value?: {
					// A particle identifier for the current biome
					// https://minecraft.wiki/w/Custom_biome
					Name?: strings.MinRunes(1)
					{[!~"^(Name)$"]: _}
				}

				// A start dust color for the current biome
				// https://minecraft.wiki/w/Custom_biome
				fromColor?: list.MaxItems(3) & [...>=0 & <=1] & [_, _, _, ...]

				// An end dust color for the current biome
				// https://minecraft.wiki/w/Custom_biome
				toColor?: list.MaxItems(3) & [...>=0 & <=1] & [_, _, _, ...]

				// A particle size for the current biome
				// https://minecraft.wiki/w/Custom_biome
				scale?: number
			}), _) & {
				...
			}, matchIf({
				type?: "sculk_charge"
				...
			}, close({
				// A particle type for the current biome
				// https://minecraft.wiki/w/Custom_biome
				type?: string

				// A particle state for the current biome
				// https://minecraft.wiki/w/Custom_biome
				value?: {
					// A particle identifier for the current biome
					// https://minecraft.wiki/w/Custom_biome
					Name?: strings.MinRunes(1)
					{[!~"^(Name)$"]: _}
				}

				// A particle angle in radians for the current biome
				// https://minecraft.wiki/w/Custom_biome
				roll?: number
			}), _) & {
				...
			}, matchIf({
				type?: "vibration"
				...
			}, close({
				// A particle type for the current biome
				// https://minecraft.wiki/w/Custom_biome
				type?: string

				// A particle state for the current biome
				// https://minecraft.wiki/w/Custom_biome
				value?: {
					// A particle identifier for the current biome
					// https://minecraft.wiki/w/Custom_biome
					Name?: strings.MinRunes(1)
					{[!~"^(Name)$"]: _}
				}

				// A particle angle in radians for the current biome
				// https://minecraft.wiki/w/Custom_biome
				destination?: matchN(2, [matchIf(null | bool | number | string | [...] | {
					type?: "block"
					...
				}, null | bool | number | string | [...] | close({
					// A namespaced identifier of the position source type for the
					// current biome
					// https://minecraft.wiki/w/Custom_biome
					type?: _

					// An offset from entity's feet for the current biome
					// https://minecraft.wiki/w/Custom_biome
					y_offset?: number

					// A block position for the current biome
					// https://minecraft.wiki/w/Custom_biome
					pos?: list.MaxItems(3) & [...int] & [_, _, _, ...]
				}), _), matchIf(null | bool | number | string | [...] | {
					type?: "entity"
					...
				}, null | bool | number | string | [...] | close({
					// A namespaced identifier of the position source type for the
					// current biome
					// https://minecraft.wiki/w/Custom_biome
					type?: _

					// An offset from entity's feet for the current biome
					// https://minecraft.wiki/w/Custom_biome
					y_offset?: number

					// A block position for the current biome
					// https://minecraft.wiki/w/Custom_biome
					source_entity?: list.MaxItems(4) & [...int] & [_, _, _, _, ...]
				}), _)]) & (null | bool | number | string | [...] | {
					// A namespaced identifier of the position source type for the
					// current biome
					// https://minecraft.wiki/w/Custom_biome
					type?: _

					// An offset from entity's feet for the current biome
					// https://minecraft.wiki/w/Custom_biome
					y_offset?: number
					...
				})

				// A particle move duration for the current biome
				// https://minecraft.wiki/w/Custom_biome
				arrival_in_ticks?: int & >=0
			}), _) & {
				...
			}, matchIf({
				type?: "shriek"
				...
			}, close({
				// A particle type for the current biome
				// https://minecraft.wiki/w/Custom_biome
				type?: string

				// A particle state for the current biome
				// https://minecraft.wiki/w/Custom_biome
				value?: {
					// A particle identifier for the current biome
					// https://minecraft.wiki/w/Custom_biome
					Name?: strings.MinRunes(1)
					{[!~"^(Name)$"]: _}
				}

				// A particle delay in ticks for the current biome
				// https://minecraft.wiki/w/Custom_biome
				delay?: int
			}), _) & {
				...
			}]) & {
				// A particle type for the current biome
				// https://minecraft.wiki/w/Custom_biome
				type?: string

				// A particle state for the current biome
				// https://minecraft.wiki/w/Custom_biome
				value?: {
					// A particle identifier for the current biome
					// https://minecraft.wiki/w/Custom_biome
					Name?: strings.MinRunes(1)
					{[!~"^(Name)$"]: _}
				}
				...
			}
		})

		// Sound event to use for ambient sound
		// https://minecraft.wiki/w/Custom_biome
		ambient_sound?: string

		// Mood Sound
		//
		// Settings for mood sound
		// https://minecraft.wiki/w/Custom_biome
		mood_sound?: {
			// Sound event to use
			// https://minecraft.wiki/w/Custom_biome
			sound?:      string
			tick_delay?: int

			// Determines the cubic range of possible positions to play the
			// mood sound. The player is at the center of the cubic range,
			// and the edge length is 2 * block_search_extent + 1
			// https://minecraft.wiki/w/Custom_biome
			block_search_context?: int
			offset?:               int
			...
		}

		// Additions Sound
		//
		// Settings for additions sound
		// https://minecraft.wiki/w/Custom_biome
		additions_sound?: {
			// Sound event to use
			// https://minecraft.wiki/w/Custom_biome
			sound?: string

			// Tick Chance
			tick_chance?: int
			...
		}

		// Music
		//
		// Specific music that should be played in the biome
		// https://minecraft.wiki/w/Custom_biome
		music?: {
			// Sound event to use
			// https://minecraft.wiki/w/Custom_biome
			sound?:     string
			min_delay?: int
			max_delay?: int

			// Whether or not to replace music which is already playing
			// https://minecraft.wiki/w/Custom_biome
			replace_current_music?: bool
			...
		}
	})

	// The namespaced id of the configured surface builder to use
	// https://minecraft.wiki/w/Custom_biome
	surface_builder?: string

	// carvers
	//
	// Carvers to use for the current biome
	// https://minecraft.wiki/w/Custom_biome
	carvers?: close({
		// Carvers used during air generation step for the current biome
		// https://minecraft.wiki/w/Custom_biome
		air?: list.UniqueItems() & [...strings.MinRunes(1)]

		// Carvers used during liquid generation step for the current
		// biome
		// https://minecraft.wiki/w/Custom_biome
		liquid?: list.UniqueItems() & [...strings.MinRunes(1)]
	})

	// Features for the current biome
	// https://minecraft.wiki/w/Custom_biome
	features?: list.UniqueItems() & [...string | [...]]

	// A creature spawn probability for the current biome
	// https://minecraft.wiki/w/Custom_biome
	creature_spawn_probability?: <1 & >=0

	// The structures to generate in this biome
	// https://minecraft.wiki/w/Custom_biome
	starts?: [...string]

	// spawners
	//
	// Entity spawning options for the current biome
	// https://minecraft.wiki/w/Custom_biome
	spawners?: close({
		monster?:                    #."spawner-options"
		creature?:                   #."spawner-options"
		ambient?:                    #."spawner-options"
		water_creature?:             #."spawner-options"
		underground_water_creature?: #."spawner-options"
		water_ambient?:              #."spawner-options"
		misc?:                       #."spawner-options"
		axolotls?:                   #."spawner-options"
	})

	// spawn costs
	//
	// Entity identifiers for the current biome
	// https://minecraft.wiki/w/Custom_biome
	spawn_costs?: [string]: close({
		// A new mob maximum potential for the current biome
		// https://minecraft.wiki/w/Custom_biome
		energy_budget?: >=0

		// A new mob charge for the current biome
		// https://minecraft.wiki/w/Custom_biome
		charge?: >=0
	})

	// Spawner options for the current biome
	// https://minecraft.wiki/w/Custom_biome
	#: "spawner-options": list.UniqueItems() & [...close({
		// A mob namespaced entity for the current biome
		// https://minecraft.wiki/w/Custom_biome
		type?: string

		// A mod spawn factor for the current biome
		// https://minecraft.wiki/w/Custom_biome
		weight?: int & >=0

		// A minimum mob spawn in a pack for the current biome
		// https://minecraft.wiki/w/Custom_biome
		minCount?: int & >=0

		// A maximum mob spawn in a pack for the current biome
		// https://minecraft.wiki/w/Custom_biome
		maxCount?: int & >=0
	})]
	...
}

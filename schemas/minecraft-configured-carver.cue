// carver
//
// A carver for a data pack for Minecraft
// https://minecraft.wiki/w/Custom_world_generation#Carvers
package mypackage

import (
	"strings"
	"list"
)

#Minecraft_configured_carver: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/minecraft-configured-carver.json")

	// A type for the current carver
	// https://minecraft.wiki/w/Custom_carver#JSON_format
	type?: "minecraft:cave" | "cave" | "minecraft:nether_cave" | "nether_cave" | "minecraft:canyon" | "canyon" | "minecraft:underwater_canyon" | "underwater_canyon" | "minecraft:underwater_cave" | "underwater_cave"

	// carver options
	//
	// Options for the current carver
	// https://minecraft.wiki/w/Custom_carver#JSON_format
	config?: close({
		// A probability that each chunk attempts to generate for the
		// current carver
		// https://minecraft.wiki/w/Custom_carver#JSON_format
		probability?: >=0 & <=1

		// height
		//
		// A height at which to generate the current carver
		// https://minecraft.wiki/w/Custom_carver#JSON_format
		y?: {
			...
		}

		// A height at which to generate the current carver
		// https://minecraft.wiki/w/Custom_carver#JSON_format
		lava_level?: "absolute" | "above_bottom" | "below_top"

		// Blocks can be carved for the current carver
		// https://minecraft.wiki/w/Custom_carver#JSON_format
		replaceable?: matchN(1, [strings.MinRunes(1), list.UniqueItems() & [...strings.MinRunes(1)]])

		// replacement options
		//
		// Replace blocks for debugging for the current carver
		// https://minecraft.wiki/w/Custom_carver#JSON_format
		debug_settings?: close({
			// Whether to enable debug mode for the current carver
			// https://minecraft.wiki/w/Custom_carver#JSON_format
			debug_mode?: bool

			// air replacement options
			//
			// Air replacement options for the current carver
			// https://minecraft.wiki/w/Custom_carver#JSON_format
			air_state?: {
				...
			}

			// water replacement options
			//
			// Water replacement options for the current carver
			// https://minecraft.wiki/w/Custom_carver#JSON_format
			water_state?: {
				...
			}

			// lava replacement options
			//
			// Lava replacement options for the current carver
			// https://minecraft.wiki/w/Custom_carver#JSON_format
			lava_state?: {
				...
			}

			// barrier replacement options
			//
			// Barrier replacement options for the current carver
			// https://minecraft.wiki/w/Custom_carver#JSON_format
			barrier_state?: {
				...
			}
		})

		// vertical scaling options
		//
		// Vertical scaling options for the current carver
		// https://minecraft.wiki/w/Custom_carver#JSON_format
		yScale?: matchN(1, [number, {
			...
		}])

		// horizontal tunnel scaling options
		//
		// Horizontal tunnel scaling options for the current carver
		// https://minecraft.wiki/w/Custom_carver#JSON_format
		horizontal_radius_multiplier?: matchN(1, [number, {
			...
		}])

		// vertical tunnel scaling options
		//
		// Vertical tunnel scaling options for the current carver
		// https://minecraft.wiki/w/Custom_carver#JSON_format
		vertical_radius_multiplier?: matchN(1, [number, {
			...
		}])

		// floor level options
		//
		// Floor level options for the current carver
		// https://minecraft.wiki/w/Custom_carver#JSON_format
		floor_level?: matchN(1, [>=-1 & <=1, {
			...
		}])

		// vertical rotation options
		//
		// Vertical rotation options for the current carver
		// https://minecraft.wiki/w/Custom_carver#JSON_format
		vertical_rotation?: matchN(1, [number, {
			...
		}])

		// ravine shape options
		//
		// Ravine shape for the current carver
		// https://minecraft.wiki/w/Custom_carver#JSON_format
		shape?: {
			...
		}
	})
	...
}

// Minecraft Data Pack Item Modifier
//
// Configuration file defining an item modifier for a data pack
// for Minecraft.
package mypackage

#Minecraft_item_modifier: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/minecraft-item-modifier.json")
	[...matchN(23, [matchIf(null | bool | number | string | [...] | {
		function?: "minecraft:apply_bonus"
		...
	}, {
		// Enchantment
		//
		// Enchantment ID used for level calculation.
		enchantment?: string

		// Formula
		formula?: "binomial_with_bonus_count" | "uniform_bonus_count" | "ore_drops"

		// Parameters
		//
		// Values required for the formula.
		parameters?: {
			// Extra
			//
			// For formula 'binomial_with_bonus_count', the extra value.
			extra?: int

			// Probability
			//
			// For formula 'binomial_with_bonus_count', the probability.
			probability?: number

			// Bonus Multiplier
			//
			// For formula 'uniform_bonus_count', the bonus multiplier.
			bonusMultiplier?: number
			...
		}
		...
	}, _), matchIf(null | bool | number | string | [...] | {
		function?: "minecraft:copy_name"
		...
	}, {
		// Source
		source?: "block_entity"
		...
	}, _), matchIf(null | bool | number | string | [...] | {
		function?: "minecraft:copy_nbt"
		...
	}, {
		// Source
		source?: matchN(>=1, ["block_entity" | "this" | "killer" | "killer_player", string, matchN(2, [matchIf({
			type?: "minecraft:context"
			...
		}, {
			// Target
			//
			// Same as source above.
			target?: string
			...
		}, _) & {
			...
		}, matchIf({
			type?: "minecraft:storage"
			...
		}, {
			// Source
			//
			// A resource location specifying the storage ID.
			target?: string
			...
		}, _) & {
			...
		}]) & {
			// Type
			//
			// NBT provider type.
			type?: "minecraft:context" | "minecraft:storage"
			...
		}])

		// Operations
		//
		// A list of copy operations.
		ops?: [...{
			// Source
			//
			// The NBT path to copy from.
			source?: string

			// Target
			//
			// The NBT path to copy to, starting from the item's tag tag.
			target?: string

			// Operation
			//
			// Can be replace to replace any existing contents of the target,
			// append to append to a list, or merge to merge into a compound
			// tag.
			op?: string
			...
		}]
		...
	}, _), matchIf(null | bool | number | string | [...] | {
		function?: "minecraft:copy_state"
		...
	}, null | bool | number | string | [...] | {
		// Block
		//
		// A block ID. Function fails if the block doesn't match.
		block?: string

		// Properties
		//
		// A list of property names to copy.
		properties?: [...string]
		...
	}, _), matchIf(null | bool | number | string | [...] | {
		function?: "minecraft:enchant_randomly"
		...
	}, null | bool | number | string | [...] | {
		// Enchantments
		//
		// List of enchantment IDs to choose from.
		enchantments?: [...]
		...
	}, _), matchIf(null | bool | number | string | [...] | {
		function?: "minecraft:enchant_with_levels"
		...
	}, null | bool | number | string | [...] | {
		// Treasure
		//
		// Determines whether treasure enchantments are allowed on this
		// item.
		treasure?: bool
		levels?:   #numberProvider
		...
	}, _), matchIf(null | bool | number | string | [...] | {
		function?: "minecraft:exploration_map"
		...
	}, null | bool | number | string | [...] | {
		// Destination
		//
		// The type of generated structure to locate. Accepts any of the
		// StructureTypes used by the /locate command (case insensitive).
		destination?: string

		// Decoration
		//
		// The icon used to mark the destination on the map. Accepts any
		// of the map icon text IDs (case insensitive).
		decoration?: string

		// Zoom
		//
		// The zoom level of the resulting map.
		zoom?: int

		// Search Radius
		//
		// The size, in chunks, of the area to search for structures. The
		// area checked is square, not circular.
		search_radius?: int

		// Skip Existing Chunks
		//
		// Don't search in chunks that have already been generated.
		skip_existing_chunks?: bool
		...
	}, _), matchIf(null | bool | number | string | [...] | {
		function?: "minecraft:explosion_decay"
		...
	}, _, _), matchIf(null | bool | number | string | [...] | {
		function?: "minecraft:furnace_smelt"
		...
	}, _, _), matchIf(null | bool | number | string | [...] | {
		function?: "minecraft:fill_player_head"
		...
	}, null | bool | number | string | [...] | {
		// Entity
		//
		// Specifies an entity to be used for the player head.
		entity?: string
		...
	}, _), matchIf(null | bool | number | string | [...] | {
		function?: "minecraft:limit_count"
		...
	}, null | bool | number | string | [...] | {
		limit?: #numberProvider
		...
	}, _), matchIf(null | bool | number | string | [...] | {
		function?: "minecraft:looting_enchant"
		...
	}, null | bool | number | string | [...] | {
		count?: #numberProvider

		// Limit
		//
		// Specifies the maximum amount of items in the stack after the
		// looting calculation. If the value is 0, no limit is applied.
		limit?: int
		...
	}, _), matchIf(null | bool | number | string | [...] | {
		function?: "minecraft:set_attributes"
		...
	}, null | bool | number | string | [...] | {
		// Modifiers
		modifiers?: [...{
			[string]: null | bool | number | string | [...] | {
				// Name
				//
				// Name of the modifier.
				name?: string

				// Attribute
				//
				// The name of the attribute this modifier is to act upon.
				attribute?: string

				// Operation
				operation?: "addition" | "multiply_base" | "multiply_total"
				amount?:    #numberProvider

				// ID
				//
				// UUID of the modifier following.
				id?:   string
				slot?: #slotEnum
				...
			}
		}]
		...
	}, _), matchIf(null | bool | number | string | [...] | {
		function?: "minecraft:set_banner_pattern"
		...
	}, null | bool | number | string | [...] | {
		// Patterns
		//
		// List of patterns.
		patterns?: [...{
			[string]: {
				// Pattern
				//
				// The pattern type.
				pattern?: string

				// Color
				//
				// The color for this pattern.
				color?: "white" | "orange" | "magenta" | "light_blue" | "yellow" | "lime" | "pink" | "gray" | "light_gray" | "cyan" | "purple" | "blue" | "brown" | "green" | "red" | "black"
				...
			}
		}]

		// Append
		//
		// If true, new patterns will be appended to existing ones.
		append?: bool
		...
	}, _), matchIf(null | bool | number | string | [...] | {
		function?: "minecraft:set_contents"
		...
	}, null | bool | number | string | [...] | {
		// Entries
		//
		// The entries to use as contents.
		entries?: [...]
		...
	}, _), matchIf(null | bool | number | string | [...] | {
		function?: "minecraft:set_count"
		...
	}, null | bool | number | string | [...] | {
		count?: #numberProvider

		// Add
		//
		// If true, change will be relative to the current count.
		add?: bool
		...
	}, _), matchIf(null | bool | number | string | [...] | {
		function?: "minecraft:set_damage"
		...
	}, null | bool | number | string | [...] | {
		damage?: #numberProvider

		// Add
		//
		// If true, change will be relative to current damage.
		add?: bool
		...
	}, _), matchIf(null | bool | number | string | [...] | {
		function?: "minecraft:set_enchantments"
		...
	}, null | bool | number | string | [...] | {
		// Enchantments
		//
		// Enchantments to add.
		enchantments?: [string]: #numberProvider

		// Add
		//
		// If true, change will be relative to current level.
		add?: bool
		...
	}, _), matchIf(null | bool | number | string | [...] | {
		function?: "minecraft:set_loot_table"
		...
	}, null | bool | number | string | [...] | {
		// Name
		//
		// Specifies the resource location of the loot table to be used.
		name?: string

		// Seed
		//
		// Specifies the loot table seed. If absent or set to 0, a random
		// seed will be used.
		seed?: int
		...
	}, _), matchIf(null | bool | number | string | [...] | {
		function?: "minecraft:set_lore"
		...
	}, null | bool | number | string | [...] | {
		// Lore
		//
		// List of JSON text components. Each list entry represents one
		// line of the lore. Advanced components are resolved only if
		// entity successfully targets an entity.
		lore?: [...{
			...
		}]

		// Entity
		//
		// Specifies the entity to act as the source @s in the JSON text
		// component.
		entity?: string

		// Replace
		//
		// If true, replaces all existing lines of lore, if false appends
		// the list.
		replace?: bool
		...
	}, _), matchIf(null | bool | number | string | [...] | {
		function?: "minecraft:set_name"
		...
	}, null | bool | number | string | [...] | {
		// Name
		//
		// A JSON text component name, allowing color, translations, etc.
		// Advanced components are resolved only if entity successfully
		// targets an entity.
		name?: string | [...] | {
			...
		}

		// Entity
		//
		// Specifies an entity to act as source @s in the JSON text
		// component.
		entity?: string
		...
	}, _), matchIf(null | bool | number | string | [...] | {
		function?: "minecraft:set_nbt"
		...
	}, null | bool | number | string | [...] | {
		// Tag
		//
		// Tag string to add, similar to those used by commands. Note that
		// the first bracket is required and quotation marks need to be
		// escaped using a backslash (\).
		tag?: string
		...
	}, _), matchIf(null | bool | number | string | [...] | {
		function?: "minecraft:set_stew_effect"
		...
	}, null | bool | number | string | [...] | {
		// Effects
		//
		// The effects to apply.
		effects?: [...{
			[string]: {
				// Type
				//
				// The effect ID.
				type?:     string
				duration?: #numberProvider
				...
			}
		}]
		...
	}, _)]) & (null | bool | number | string | [...] | {
		// Function
		//
		// Namespaced ID of the function to apply.
		function?: "minecraft:apply_bonus" | "minecraft:copy_name" | "minecraft:copy_nbt" | "minecraft:copy_state" | "minecraft:enchant_randomly" | "minecraft:enchant_with_levels" | "minecraft:exploration_map" | "minecraft:explosion_decay" | "minecraft:furnace_smelt" | "minecraft:fill_player_head" | "minecraft:limit_count" | "minecraft:looting_enchant" | "minecraft:set_attributes" | "minecraft:set_banner_pattern" | "minecraft:set_contents" | "minecraft:set_count" | "minecraft:set_damage" | "minecraft:set_enchantments" | "minecraft:set_loot_table" | "minecraft:set_lore" | "minecraft:set_name" | "minecraft:set_nbt" | "minecraft:set_stew_effect"
		...
	})]

	#numberProvider: matchN(4, [matchIf(null | bool | number | string | [...] | {
		type?: "minecraft:constant"
		...
	}, null | bool | number | string | [...] | {
		// Value
		//
		// The exact value.
		value?: number
		...
	}, _), matchIf(null | bool | number | string | [...] | {
		type?: "minecraft:uniform"
		...
	}, null | bool | number | string | [...] | {
		min?: #numberProvider
		max?: #numberProvider
		...
	}, _), matchIf(null | bool | number | string | [...] | {
		type?: "minecraft:binomial"
		...
	}, null | bool | number | string | [...] | {
		n?: #numberProvider
		p?: #numberProvider
		...
	}, _), matchIf(null | bool | number | string | [...] | {
		type?: "minecraft:score"
		...
	}, null | bool | number | string | [...] | {
		// Target
		//
		// Scoreboard name provider.
		target?: ("this" | "killer" | "direct_killer" | "player_killer") & matchN(2, [matchIf(string, string, _) & string, matchIf(string, string, _) & string])

		// Score
		//
		// The scoreboard objective.
		score?: string

		// Scale
		//
		// Scale to multiply the score before returning it.
		scale?: number
		...
	}, _)]) & (null | bool | number | string | [...] | {
		// Type
		//
		// The number provider type.
		type?: "minecraft:constant" | "minecraft:uniform" | "minecraft:binomial" | "minecraft:score"
		...
	})

	#slotEnum: "mainhand" | "offhand" | "feet" | "legs" | "chest" | "head"
}

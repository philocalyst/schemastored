// Minecraft Data Pack Predicate
//
// Configuration file defining a predicate for a data pack for
// Minecraft.
package mypackage

#Minecraft_predicate: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/minecraft-predicate.json")
	matchN(17, [matchIf({
		conditions?: "minecraft:alternative"
		...
	}, {
		// Terms
		//
		// A list of conditions to join using 'or'.
		terms?: {
			...
		}
		...
	}, _) & {
		...
	}, matchIf({
		conditions?: "minecraft:block_state_property"
		...
	}, {
		// Block
		//
		// A block ID.
		block?: string

		// Properties
		//
		// A map of block property names to values.
		properties?: [string]: string
		...
	}, _) & {
		...
	}, matchIf({
		conditions?: "minecraft:damage_source_properties"
		...
	}, {
		predicate?: #tagsCommonToAllDamageTypes
		...
	}, _) & {
		...
	}, matchIf({
		conditions?: "minecraft:entity_properties"
		...
	}, {
		// Entity
		//
		// Specifies the entity to check for the condition.
		entity?:    "this" | "killer" | "killer_player"
		predicate?: #tagsCommonToAllEntities
		...
	}, _) & {
		...
	}, matchIf({
		conditions?: "minecraft:entity_scores"
		...
	}, {
		// Entity
		//
		// Specifies the entity to check for the condition.
		entity?: "this" | "killer" | "killer_player"

		// Scores
		//
		// Scores to check. All specified scores must pass for the
		// condition to pass.
		scores?: [string]: #integerRange
		...
	}, _) & {
		...
	}, matchIf({
		conditions?: "minecraft:inverted"
		...
	}, {
		// Term
		//
		// The condition to be negated.
		term?: {
			...
		}
		...
	}, _) & {
		...
	}, matchIf({
		conditions?: "minecraft:killed_by_player"
		...
	}, {
		// Inverse
		//
		// If true, the condition passes if killer_player is not
		// available.
		inverse?: bool
		...
	}, _) & {
		...
	}, matchIf({
		conditions?: "minecraft:location_check"
		...
	}, {
		// Offset X
		//
		// Offsets to location.
		offsetX?: int

		// Offset Y
		//
		// Offsets to location.
		offsetY?: int

		// Offset Z
		//
		// Offsets to location.
		offsetZ?:   int
		predicate?: #tagsCommonToAllLocations
		...
	}, _) & {
		...
	}, matchIf({
		conditions?: "minecraft:match_tool"
		...
	}, {
		predicate?: #tagsCommonToAllItems
		...
	}, _) & {
		...
	}, matchIf({
		conditions?: "minecraft:random_chance"
		...
	}, {
		// Chance
		//
		// Success rate.
		chance?: >=0 & <=1
		...
	}, _) & {
		...
	}, matchIf({
		conditions?: "minecraft:random_chance_with_looting"
		...
	}, {
		// Chance
		//
		// Base success rate.
		chance?: number

		// Looting Multiplier
		//
		// Looting adjustment to the base success rate. Formula is chance
		// + (looting_level * looting_multiplier).
		looting_multiplier?: number
		...
	}, _) & {
		...
	}, matchIf({
		conditions?: "minecraft:reference"
		...
	}, {
		// Name
		//
		// The namespaced ID of the condition (predicate) referred to. A
		// cyclic reference causes a parsing failure.
		name?: string
		...
	}, _) & {
		...
	}, matchIf({
		conditions?: "minecraft:survives_explosion"
		...
	}, {
		...
	}, _) & {
		...
	}, matchIf({
		conditions?: "minecraft:table_bonus"
		...
	}, {
		// Enchantment
		//
		// Id of enchantment.
		enchantment?: int

		// Chances
		//
		// List of probabilities for enchantment level, indexed from 0.
		chances?: [...]
		...
	}, _) & {
		...
	}, matchIf({
		conditions?: "minecraft:time_check"
		...
	}, {
		value?: #integerRange

		// Period
		//
		// Time gets modulo-divided by this value (for example, if set to
		// 24000, value operates on a time period of daytime ticks just
		// like /time query daytime).
		period?: int
		...
	}, _) & {
		...
	}, matchIf({
		conditions?: "minecraft:weather_check"
		...
	}, {
		// Raining
		//
		// If true, the condition evaluates to true only if it's raining
		// or thundering.
		raining?: bool

		// Thundering
		//
		// If true, the condition evaluates to true only if it's
		// thundering.
		thundering?: bool
		...
	}, _) & {
		...
	}, matchIf({
		conditions?: "minecraft:value_check"
		...
	}, {
		value?: #numberProvider
		range?: #integerRange
		...
	}, _) & {
		...
	}]) & {
		// Conditions
		//
		// The condition's ID.
		conditions?: "minecraft:alternative" | "minecraft:block_state_property" | "minecraft:damage_source_properties" | "minecraft:entity_properties" | "minecraft:entity_scores" | "minecraft:inverted" | "minecraft:killed_by_player" | "minecraft:location_check" | "minecraft:match_tool" | "minecraft:random_chance" | "minecraft:random_chance_with_looting" | "minecraft:reference" | "minecraft:survives_explosion" | "minecraft:table_bonus" | "minecraft:time_check" | "minecraft:weather_check" | "minecraft:value_check"
		...
	}

	#enchantments: [...{
		// Enchantment
		//
		// An enchantment ID.
		enchantment?: string
		levels?:      #integerRange
		...
	}]

	#integerRange: null | bool | number | string | [...] | {
		max?: #numberProvider
		min?: #numberProvider
		...
	}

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

	#numberRange: {
		// Max
		//
		// The max value.
		max?: number

		// Minimum
		//
		// The minimum value.
		min?: number
		...
	}

	#tagsCommonToAllDamageTypes: {
		// Bypasses Armor
		//
		// Checks if the damage bypassed the armor of the player
		// (suffocation damage predominantly).
		bypasses_armor?: bool

		// Bypasses Invulnerability
		//
		// Checks if the damage bypassed the invulnerability status of the
		// player (void or /kill damage).
		bypasses_invulnerability?: bool

		// Bypasses Magic
		//
		// Checks if the damage was caused by starvation.
		bypasses_magic?: bool

		// Direct Entity
		//
		// The entity that was the direct cause of the damage.
		direct_entity?: {
			...
		}

		// Is Explosion
		//
		// Checks if the damage originated from an explosion.
		is_explosion?: bool

		// Is Fire
		//
		// Checks if the damage originated from fire.
		is_fire?: bool

		// Is Magic
		//
		// Checks if the damage originated from magic.
		is_magic?: bool

		// Is Projectile
		//
		// Checks if the damage originated from a projectile.
		is_projectile?: bool

		// Is Lightning
		//
		// Checks if the damage originated from lightning.
		is_lightning?:  bool
		source_entity?: #tagsCommonToAllEntities
		...
	}

	#tagsCommonToAllEntities: {
		// Distance
		distance?: {
			absolute?:   #numberRange
			horizontal?: #numberRange
			x?:          #numberRange
			y?:          #numberRange
			z?:          #numberRange
			...
		}

		// Effects
		//
		// A map of status effects.
		effects?: null | bool | number | string | [...] | {
			[string]: {
				// Ambient
				//
				// Whether the effect is from a beacon.
				ambient?:   bool
				amplifier?: #integerRange
				duration?:  #integerRange

				// Visible
				//
				// Whether the effect has visible particles.
				visible?: bool
				...
			}
		}

		// Equipment
		equipment?: {
			mainhand?: #tagsCommonToAllItems
			offhand?:  #tagsCommonToAllItems
			head?:     #tagsCommonToAllItems
			chest?:    #tagsCommonToAllItems
			legs?:     #tagsCommonToAllItems
			feet?:     #tagsCommonToAllItems
			...
		}

		// Flags
		//
		// Predicate Flags to be checked.
		flags?: {
			// Is on Fire
			//
			// Test whether the entity is or is not on fire.
			is_on_fire?: _

			// Is Sneaking
			//
			// Test whether the entity is or is not sneaking.
			is_sneaking?: bool

			// Is Sprinting
			//
			// Test whether the entity is or is not sprinting.
			is_sprinting?: bool

			// Is Swimming
			//
			// Test whether the entity is or is not swimming.
			is_swimming?: bool

			// Is Baby
			//
			// Test whether the entity is or is not a baby variant.
			is_baby?: bool
			...
		}

		// Lightning Bolt
		//
		// Lightning bolt properties to be checked. Fails when entity is
		// not a lightning bolt.
		lightning_bolt?: {
			// Blocks Set on Fire
			//
			// Number of blocks set on fire by this lightning bolt.
			blocks_set_on_fire?: int
			entity_struck?:      #tagsCommonToAllEntities
			...
		}
		location?: #tagsCommonToAllLocations

		// NBT
		//
		// An NBT string.
		nbt?:       string
		passenger?: #tagsCommonToAllEntities

		// Player
		//
		// Player properties to be checked. Fails when entity is not a
		// player.
		player?: {
			looking_at?: #tagsCommonToAllEntities

			// Advancements
			//
			// A map of advancements to check.
			advancements?: [string]: bool | {
				[string]: bool
			}

			// Game Mode
			//
			// The game mode of the player.
			gamemode?: "survival" | "adventure" | "creative" | "spectator"
			level?:    #integerRange

			// Recipes
			//
			// A map of recipes to check.
			recipes?: [string]: bool

			// Stats
			//
			// List of statistics to match.
			stats?: [string]: {
				// Type
				//
				// The statistic base.
				type?: "minecraft:custom" | "minecraft:crafted" | "minecraft:used" | "minecraft:broken" | "minecraft:mined" | "minecraft:killed" | "minecraft:picked_up" | "minecraft:dropped" | "minecraft:killed_by"

				// Stat
				//
				// The statistic ID. Mostly mimics the criteria used for defining
				// scoreboard objectives.
				stat?:  string
				value?: #integerRange
				...
			}
			...
		}
		stepping_on?: #tagsCommonToAllLocations

		// Team
		//
		// The team the entity belongs to.
		team?: string

		// Type
		//
		// An entity ID.
		type?:            string
		targeted_entity?: #tagsCommonToAllEntities
		vehicle?:         #tagsCommonToAllEntities
		...
	}

	#tagsCommonToAllItems: {
		count?:               #integerRange
		durability?:          #integerRange
		enchantments?:        #enchantments
		stored_enchantments?: #enchantments

		// Items
		//
		// List of item IDs.
		items?: [...]

		// NBT
		//
		// An NBT string.
		nbt?: string

		// Potion
		//
		// A brewed potion ID.
		potion?: string

		// Tag
		//
		// An item data pack tag.
		tag?: string
		...
	}

	#tagsCommonToAllLocations: {
		// Biome
		//
		// The biome the entity is currently in.
		biome?: "badlands" | "badlands_plateau" | "beach" | "birch_forest" | "birch_forest_hills" | "cold_ocean" | "dark_forest" | "dark_forest_hills" | "deep_cold_ocean" | "deep_frozen_ocean" | "deep_lukewarm_ocean" | "deep_ocean" | "deep_warm_ocean" | "desert" | "desert_hills" | "desert_lakes" | "end_barrens" | "end_highlands" | "end_midlands" | "eroded_badlands" | "flower_forest" | "forest" | "frozen_ocean" | "frozen_river" | "giant_spruce_taiga" | "giant_spruce_taiga_hills" | "giant_tree_taiga" | "giant_tree_taiga_hills" | "gravelly_mountains" | "ice_spikes" | "jungle" | "jungle_edge" | "jungle_hills" | "lukewarm_ocean" | "modified_badlands_plateau" | "modified_gravelly_mountains" | "modified_jungle" | "modified_jungle_edge" | "modified_wooded_badlands_plateau" | "mountain_edge" | "mountains" | "mushroom_field_shore" | "mushroom_fields" | "nether" | "ocean" | "plains" | "river" | "savanna" | "savanna_plateau" | "shattered_savanna" | "shattered_savanna_plateau" | "small_end_islands" | "snowy_beach" | "snowy_mountains" | "snowy_taiga" | "snowy_taiga_hills" | "snowy_taiga_mountains" | "snowy_tundra" | "stone_shore" | "sunflower_plains" | "swamp" | "swamp_hills" | "taiga" | "taiga_hills" | "taiga_mountains" | "tall_birch_forest" | "tall_birch_hills" | "the_end" | "the_void" | "warm_ocean" | "wooded_badlands_plateau" | "wooded_hills" | "wooded_mountains"

		// Block
		//
		// The block at the location.
		block?: {
			// Blocks
			//
			// A list of block IDs.
			blocks?: [...]

			// Tag
			//
			// The block tag.
			tag?: string

			// NBT
			//
			// The block NBT.
			nbt?: string

			// State
			//
			// A map of block property names to values. Test will fail if the
			// block doesn't match.
			state?: {
				key?: #integerRange
				...
			}
			...
		}

		// Dimension
		//
		// The dimension the entity is currently in.
		dimension?: string

		// Feature
		//
		// Name of a structure.
		feature?: "buried_treasure" | "desert_pyramid" | "endcity" | "fortress" | "igloo" | "jungle_pyramid" | "mansion" | "mineshaft" | "monument" | "ocean_ruin" | "pillager_outpost" | "shipwreck" | "stronghold" | "swamp_hut" | "village"

		// Fluid
		//
		// The fluid at the location.
		fluid?: {
			// Fluid
			//
			// The fluid ID.
			fluid?: string

			// Tag
			//
			// The fluid tag.
			tag?:   string
			state?: #integerRange
			...
		}

		// Light
		//
		// The light at the location.
		light?: {
			light?: #integerRange
			...
		}

		// Position
		position?: {
			x?: #numberRange
			y?: #numberRange
			z?: #numberRange
			...
		}

		// Smokey
		//
		// True if the block is closely above a campfire or soul campfire.
		smokey?: bool
		...
	}
}

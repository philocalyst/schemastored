// Minecraft Data Pack Loot Table
//
// Configuration file defining a loot table for a data pack for
// Minecraft.
package mypackage

#Minecraft_loot_table: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/minecraft-loot-table.json")
	null | bool | number | string | [...] | {
		// Type
		type?: "minecraft:empty" | "empty" | "minecraft:entity" | "entity" | "minecraft:block" | "block" | "minecraft:chest" | "chest" | "minecraft:fishing" | "fishing" | "minecraft:gift" | "gift" | "minecraft:advancement_reward" | "advancement_reward" | "minecraft:barter" | "barter" | "minecraft:command" | "command" | "minecraft:selector" | "selector" | "minecraft:advancement_entity" | "advancement_entity" | "minecraft:generic" | "generic"

		// Functions
		//
		// Applies functions to all item stacks produced by this table.
		// Functions are applied in order, so for example looting_enchant
		// must be after set_count to work correctly.
		functions?: [...{
			[string]: {
				// Function
				//
				// Namespaced ID of the function to apply.
				function?: string

				// Conditions
				//
				// Determines conditions for this function to be applied. If
				// multiple conditions are specified, all must pass.
				conditions?: [...{
					[string]: {
						// Condition
						//
						// Namespaced ID of condition.
						condition?: string
						...
					}
				}]
				...
			}
		}]

		// Pools
		//
		// A list of all pools for this loot table. Each pool used
		// generates items from its list of items based on the number of
		// rolls. Pools are applied in order.
		pools?: [...{
			// Conditions
			//
			// Determines conditions for this pool to be used. If multiple
			// conditions are specified, all must pass.
			conditions?: [...{
				[string]: null | bool | number | string | [...] | {
					// Condition
					//
					// Namespaced ID of condition.
					condition?: string
					...
				}
			}]

			// Functions
			//
			// Applies functions to all item stacks produced by this pool.
			// Functions are applied in order, so for example looting_enchant
			// must be after set_count to work correctly.
			functions?: [...{
				[string]: null | bool | number | string | [...] | {
					// Function
					//
					// Namespaced ID of the function to apply.
					function?: string

					// Conditions
					//
					// Determines conditions for this function to be applied. If
					// multiple conditions are specified, all must pass.
					conditions?: [...{
						// Condition
						//
						// Namespaced ID of condition.
						condition?: string
						...
					}]
					...
				}
			}]
			rolls?:       #numberProvider
			bonus_rolls?: #numberProvider

			// Entries
			//
			// A list of all things that can be produced by this pool. One
			// entry is chosen per roll as a weighted random selection from
			// all entries without failing conditions.
			entries?: [...{
				// Conditions
				//
				// Determines conditions for this entry to be used. If multiple
				// conditions are specified, all must pass.
				conditions?: [...{
					[string]: null | bool | number | string | [...] | {
						// Condition
						//
						// Namespaced ID of condition.
						condition?: string
						...
					}
				}]

				// Functions
				//
				// Applies functions to the item stack or item stacks being
				// produced. Functions are applied in order, so for example
				// looting_enchant must be after set_count to work correctly.
				functions?: [...{
					[string]: null | bool | number | string | [...] | {
						// Function
						//
						// Namespaced ID of the function to apply.
						function?: string

						// Conditions
						//
						// Determines conditions for this function to be applied. If
						// multiple conditions are specified, all must pass.
						conditions?: [...{
							// Condition
							//
							// Namespaced ID of condition.
							condition?: string
							...
						}]
						...
					}
				}]

				// Type
				//
				// Namespaced ID type of entry.
				type?: "minecraft:item" | "minecraft:tag" | "minecraft:loot_table" | "minecraft:group" | "minecraft:alternatives" | "minecraft:sequence" | "minecraft:dynamic" | "minecraft:empty"

				// Name
				name?: string

				// Children
				children?: [...]

				// Expand
				//
				// For type 'tag', if set to true, it chooses one item of the tag,
				// each with the same weight and quality. If false, it generates
				// one of each of the items in the tag.
				expand?: bool

				// Weight
				//
				// Determines how often this entry is chosen out of all the
				// entries in the pool. Entries with higher weights are used more
				// often (chance is this entry's weight⁄total of all considered
				// entries' weights).
				weight?: int

				// Quality
				//
				// Modifies the entry's weight based on the
				// killing/opening/fishing player's luck attribute. Formula is
				// floor( weight + (quality * generic.luck)).
				quality?: int
				...
			}]
			...
		}]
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
}

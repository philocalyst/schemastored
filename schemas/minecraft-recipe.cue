// minecraft data pack recipe
//
// Configuration file defining a recipe for a data pack for
// Minecraft.
package mypackage

import (
	"list"
	"strings"
)

#Minecraft_recipe: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/minecraft-recipe.json")
	matchN(8, [matchIf({
		type?: "minecraft:blasting"
		...
	}, matchN(>=1, [#tagsCommonToAllRecipes & {
		...
	}, #tagsCommonToAllCookingRecipes & {
		...
	}, #cookingRecipeCategory & {
		...
	}]), _) & {
		...
	}, matchIf({
		type?: "minecraft:campfire_cooking"
		...
	}, matchN(>=1, [#tagsCommonToAllRecipes & {
		...
	}, #tagsCommonToAllCookingRecipes & {
		...
	}, #cookingRecipeCategory & {
		...
	}]), _) & {
		...
	}, matchIf({
		type?: "minecraft:crafting_shaped"
		...
	}, matchN(>=1, [#tagsCommonToAllRecipes & {
		...
	}, #commonRecipeCategory & {
		...
	}]) & {
		// A list of single-character keys used to describe a pattern for
		// shaped crafting.
		pattern?: list.MaxItems(3) & [...strings.MaxRunes(3)]

		// key
		//
		// All keys used for this shaped crafting recipe.
		key?: null | bool | number | string | [...] | {
			[string]: [...null | bool | number | string | [...] | {
				// An item ID.
				item?: string

				// An item tag.
				tag?: string
				...
			}] | {
				// An item ID.
				item?: string

				// An item tag.
				tag?: string
				...
			}
		}
		result?: #result
		...
	}, _) & {
		...
	}, matchIf({
		type?: "minecraft:crafting_shapeless"
		...
	}, matchN(>=1, [#tagsCommonToAllRecipes & {
		...
	}, #commonRecipeCategory & {
		...
	}]) & {
		// A list of entries for this shapeless crafting recipe.
		ingredients?: [...matchN(1, [#ingredient, list.MaxItems(9) & [_, ...] & [...#ingredient]])]
		result?: #result
		...
	}, _) & {
		...
	}, matchIf({
		type?: "minecraft:smelting"
		...
	}, matchN(>=1, [#tagsCommonToAllRecipes & {
		...
	}, #tagsCommonToAllCookingRecipes & {
		...
	}, #cookingRecipeCategory & {
		...
	}]), _) & {
		...
	}, matchIf({
		type?: "minecraft:smithing"
		...
	}, #tagsCommonToAllRecipes & {
		...
	}, _) & {
		...
	}, matchIf({
		type?: "minecraft:smoking"
		...
	}, matchN(>=1, [#tagsCommonToAllRecipes & {
		...
	}, #tagsCommonToAllCookingRecipes & {
		...
	}, #cookingRecipeCategory & {
		...
	}]), _) & {
		...
	}, matchIf({
		type?: "minecraft:stonecutting"
		...
	}, #tagsCommonToAllRecipes & {
		...
	}, _) & {
		...
	}]) & {
		// The type of recipe.
		type?: "minecraft:blasting" | "minecraft:campfire_cooking" | "minecraft:crafting_shaped" | "minecraft:crafting_shapeless" | "minecraft:smelting" | "minecraft:smithing" | "minecraft:smoking" | "minecraft:stonecutting"
		...
	}

	// category
	//
	// Category of common recipes (in recipe book).
	#commonRecipeCategory: {
		category?: "building" | "redstone" | "equipment" | "misc"
		...
	}

	// category
	//
	// Category of cooking recipes (in recipe book).
	#cookingRecipeCategory: {
		category?: "food" | "blocks" | "misc "
		...
	}

	#ingredient: #item

	#item: {
		// An item ID.
		item?: string

		// An item tag.
		tag?: string
		...
	}

	// result
	//
	// The output item of the recipe.
	#result: {
		// The amount of the item.
		count?: int

		// An item ID.
		item?: string
		...
	}

	#tagsCommonToAllCookingRecipes: {
		ingredient?: #ingredient

		// An item ID. The output item of the recipe.
		result?: string

		// The output experience of the recipe.
		experience?: number

		// The cook time of the recipe in ticks.
		cookingtime?: int
		...
	}

	#tagsCommonToAllRecipes: {
		// A namespaced ID indicating the type of serializer of the
		// recipe.
		type?: string

		// A string identifier. Used to group multiple recipes together in
		// the recipe book.
		group?: string

		// If a notification is shown when the recipe is unlocked.
		show_notification?: bool
		...
	}
}

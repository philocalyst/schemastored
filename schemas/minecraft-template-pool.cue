// Minecraft Data Pack Template Pool
//
// Configuration file defining a template pool for a data pack for
// Minecraft.
package mypackage

#Minecraft_template_pool: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/minecraft-template-pool.json")

	// Name
	//
	// The namespaced ID of the pool.
	name?: string

	// Fallback
	//
	// Can set to another template pool, which generates when the
	// original pool cannot generate at the end of all layers.
	fallback?: string

	// Elements
	//
	// A list of structures to choose from.
	elements?: [...{
		// Weight
		//
		// How likely this element is to be chosen when using this pool.
		weight?: int

		// Element
		//
		// The properties of this element.
		element?: {
			// Element Type
			element_type?: "minecraft:empty_pool_element" | "minecraft:feature_pool_element" | "minecraft:list_pool_element" | "minecraft:legacy_single_pool_element" | "minecraft:single_pool_element"

			// Feature
			//
			// The namespaced id of the feature.
			feature?: string

			// Location
			//
			// The namespaced id of the structure to place.
			location?: string

			// Projection
			projection?: "rigid" | "terrain_matching"

			// Processors
			//
			// The namespaced ID of a processor if this is a string.
			processors?: string | {
				// Processors
				//
				// A list of processors to use.
				processors?: [...{
					// Processor Type
					//
					// The namespaced id of the processor to use.
					processor_type?: string
					...
				}]
				...
			}

			// Elements
			//
			// A list of structures to choose from.
			elements?: [...{
				weight?: _

				// Location
				//
				// The namespaced id of the structure to place.
				location?: string

				// Projection
				projection?: "rigid" | "terrain_matching"

				// Element Type
				element_type?: "minecraft:empty_pool_element" | "minecraft:list_pool_element" | "minecraft:legacy_single_pool_element" | "minecraft:single_pool_element"

				// Processors
				//
				// The namespaced ID of a processor if this is a string.
				processors?: string | {
					// Processors
					//
					// A list of processors to use.
					processors?: [...{
						// Processor Type
						//
						// The namespaced id of the processor to use.
						processor_type?: string
						...
					}]
					...
				}
				...
			}]
			...
		}
		...
	}]
	...
}

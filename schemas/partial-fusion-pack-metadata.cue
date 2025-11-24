// Fusion Resource Pack Metadata
//
// Fusion extension for Minecraft resource pack metadata
package mypackage

import "strings"

#Partial_fusion_pack_metadata: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/partial-fusion-pack-metadata.json")
	close({
		// filter options
		//
		// Filter options for the current pack
		// https://minecraft.wiki/w/Data_pack
		filter?: [string]: close({
			// A namespace regular expression for the current pack
			// https://minecraft.wiki/w/Data_pack
			namespace?: string

			// A path regular expression for the current pack
			// https://minecraft.wiki/w/Data_pack
			path?: string
		})
		fusion?: #."fusion-properties"

		// pack options
		//
		// Options for the current pack
		// https://minecraft.wiki/w/Data_pack#Contents
		pack?: close({
			// description
			//
			// A description for the current pack
			// https://minecraft.wiki/w/Data_pack#Contents
			description?: _

			// A version for the current pack
			// https://minecraft.wiki/w/Data_pack#Contents
			pack_format?: int & <=18 & >=1
		})
	})

	// Fusion Options
	//
	// Fusion options for the current pack
	// https://github.com/SuperMartijn642/Fusion/wiki
	#: "fusion-properties": close({
		// Fusion Overrides Folder
		//
		// Folder which contains files which should override regular files
		// when Fusion is loaded
		// https://github.com/SuperMartijn642/Fusion/wiki/Optional-Fusion-Overwrites
		overrides_folder?: strings.MinRunes(1)
	})
}

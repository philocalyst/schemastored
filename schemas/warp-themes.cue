// theme
//
// A theme
package mypackage

import "strings"

#Warp_themes: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/warp-themes.json")
	close({
		accent?:     #."color-or-gradient"
		background?: #."color-or-gradient"

		// details
		//
		// Whether lighter or darker colors are used in the current theme
		// https://docs.warp.dev/appearance/custom-themes#create-your-own-custom-theme-manually
		details?:    "lighter" | "darker"
		foreground?: #color

		// terminal colors
		//
		// Terminal colors of the current theme
		// https://docs.warp.dev/appearance/custom-themes#create-your-own-custom-theme-manually
		terminal_colors?: close({
			bright?: #colors
			normal?: #colors
		})

		// background image
		//
		// A background image of the current theme
		background_image?: close({
			// path
			//
			// A path of the current image of the current theme
			// https://docs.warp.dev/appearance/custom-themes#background-images-and-gradients
			path?: strings.MinRunes(1)

			// opacity
			//
			// An opacity of the current image of the current theme
			// https://docs.warp.dev/appearance/custom-themes#background-images-and-gradients
			opacity?: int & >=0 & <=100
		})
	})

	#: "color-or-gradient": matchN(1, [#color, matchN(1, [close({
		left?:  #color
		right?: #color
	}), close({
		top?:    #color
		bottom?: #color
	})])])

	#color: =~"^#[0-9a-fA-F]{6}$"

	#colors: close({
		black?:   #color
		blue?:    #color
		cyan?:    #color
		green?:   #color
		magenta?: #color
		red?:     #color
		white?:   #color
		yellow?:  #color
	})
}

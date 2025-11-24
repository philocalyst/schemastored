// Fusion Texture Metadata
//
// Fusion extension for Minecraft texture metadata
package mypackage

#Partial_fusion_texture_metadata: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/partial-fusion-texture-metadata.json")
	matchN(1, [close({
		// Animation
		animation?: {
			frames?: [...matchN(1, [int, {
				index?: int
				time?:  int
				...
			}])]
			frametime?:   int
			height?:      int
			interpolate?: bool
			width?:       int
			...
		}
	}), close({
		fusion?: #."fusion-properties"
	})])

	// Fusion Texture Properties
	//
	// Properties for Fusion's texture types
	// https://github.com/SuperMartijn642/Fusion/wiki/Default-Texture-Types
	#: "fusion-properties": matchIf({
		type?: "connecting"
		...
	}, {
		// Connecting Texture Format
		//
		// The format of the connecting texture
		// https://github.com/SuperMartijn642/Fusion/wiki/Default-Texture-Types#connecting-textures
		layout?: "compact" | "full" | "horizontal" | "simple" | "vertical"

		// Render Type
		//
		// Specifies the render type to be used when drawing this texture
		// https://github.com/SuperMartijn642/Fusion/wiki/Default-Texture-Types#render-type-overwrites
		render_type?: "cutout" | "opaque" | "translucent"
		...
	}, {
		// Frame Height
		//
		// Height of the frame
		// https://github.com/SuperMartijn642/Fusion/wiki/Default-Texture-Types#scrolling-textures
		frame_height?: int & >=1

		// Frame Width
		//
		// Width of the frame
		// https://github.com/SuperMartijn642/Fusion/wiki/Default-Texture-Types#scrolling-textures
		frame_width?: int & >=1

		// Frame Duration
		//
		// Duration each frame is displayed for in ticks, 1 second = 20
		// ticks
		// https://github.com/SuperMartijn642/Fusion/wiki/Default-Texture-Types#scrolling-textures
		frame_time?: int & >=1

		// Frame Start Position
		//
		// Where the frame starts
		// https://github.com/SuperMartijn642/Fusion/wiki/Default-Texture-Types#scrolling-textures
		from?: "bottom_left" | "bottom_right" | "top_left" | "top_right"

		// Loop Pause Duration
		//
		// Pause duration between loops in ticks, 1 second = 20 ticks
		// https://github.com/SuperMartijn642/Fusion/wiki/Default-Texture-Types#scrolling-textures
		loop_pause?: int & >=0

		// Loop Type
		//
		// Loop type, 'reset' restarts from the start position, 'reverse'
		// displays the frames in reverse order
		// https://github.com/SuperMartijn642/Fusion/wiki/Default-Texture-Types#scrolling-textures
		loop_type?: "reset" | "reverse"

		// Frame End Position
		//
		// Where the frame ends
		// https://github.com/SuperMartijn642/Fusion/wiki/Default-Texture-Types#scrolling-textures
		to?: "bottom_left" | "bottom_right" | "top_left" | "top_right"
		...
	}) & {
		// Texture Type
		//
		// The type of the texture corresponding to the metadata file
		// https://github.com/SuperMartijn642/Fusion/wiki/Default-Texture-Types
		type!: "connecting" | "scrolling"
		...
	}
}

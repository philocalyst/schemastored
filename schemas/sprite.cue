// Schema for image sprite generation files
package mypackage

#Sprite: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/sprite.json")

	// Define custom CSS declarations to inject into the generated
	// stylesheet.
	customstyles?: [string]: number | string

	// The image resolution of the generated image sprite
	dpi?: int

	// An array of file paths relative to this document. The name must
	// be unique.
	images!: [string]: string

	// Optimizes the generated image either lossy or lossless.
	// Requires the "Image Optimizer" extension for Visual Studio
	optimize?: "lossless" | "lossy" | "none"

	// The orientation of the individual images inside the generated
	// sprite.
	orientation?: "horizontal" | "vertical"

	// Output format of the generated image sprite.
	output?: "png" | "jpg" | "gif"

	// The padding around each individual image in the sprite. The
	// value is in pixels.
	padding?: int

	// Add any path root in front of the generated. Example:
	// "/images/"
	pathprefix?: string

	// Define stylesheets (css, less, sass) to be generated as part of
	// the sprite generation process.
	stylesheet?: "none" | "css" | "less" | "scss" | "styl"
	...
}

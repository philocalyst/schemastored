// JSON Schema for configuration for ImgBot
package mypackage

#Imgbotconfig: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/imgbotconfig.json")

	// Limits the PRs from Imgbot to once a day, once a week, or once
	// a month respectively. The default behavior is to receive
	// Imgbot PRs as images require optimization.
	schedule?: "daily" | "weekly" | "monthly"

	// Limits the images optimized by Imgbot by essentially ignoring
	// them
	ignoredFiles?: [...=~"^/?([^/]+/)*[^/]+/?$"]

	// Opt in to use lossy compression algorithms. The default
	// behaviour without this setting is loss less compression.
	aggressiveCompression?: matchN(1, [bool, "true" | "false"])

	// Opt in to also compress wiki repo. The default behaviour is opt
	// out.
	compressWiki?: matchN(1, [bool, "true" | "false"])

	// Can be used to limit the frequency of PRs Imgbot will open over
	// time
	minKBReduced?: number
	...
}

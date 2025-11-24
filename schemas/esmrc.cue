// Configuration files for the esm module/package in Node.js
package mypackage

import "list"

#Esmrc: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/esmrc.json")
	null | bool | number | string | [...] | close({
		// A boolean or object for toggling CJS features in ESM
		cjs?: matchN(1, [bool, {
			// A boolean for storing ES modules in require.cache
			cache?: bool

			// A boolean for __esModule interoperability
			esModule?: bool

			// A boolean for respecting require.extensions in ESM
			extensions?: bool

			// A boolean for importing named exports of CJS modules
			mutableNamespace?: bool

			// A boolean for importing named exports of CJS modules
			namedExports?: bool

			// A boolean for following CJS path rules in ESM
			paths?: bool

			// A boolean for __dirname, __filename, and require in ESM
			vars?: bool

			// A boolean for requiring ES modules without the dangling
			// require().default
			dedefault?: bool

			// A boolean for top-level return support
			topLevelReturn?: bool
			...
		}])

		// An array of fields checked when importing a package
		mainFields?: list.UniqueItems() & [...string]

		// A string describing the mode in which to detect ESM module
		// files
		mode?: matchN(1, ["auto", "all", "strict"])

		// A boolean for top-level await in modules without ESM exports.
		// (Node 10+)
		await?: bool

		// A boolean to apply these options to all module loads
		force?: bool

		// A boolean for WebAssembly module support. (Node 8+)
		wasm?: bool

		// [dev] A boolean for toggling cache creation or a cache
		// directory path
		cache?: bool

		// [dev] A boolean for including inline source maps
		sourceMap?: bool
	})
}

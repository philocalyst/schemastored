// JSON schema for asconfig.json
package mypackage

import (
	"list"
	"strings"
)

#Asconfig_schema: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/asconfig-schema.json")
	close({
		extends?: #nonEmptyString
		entries?: #arrayOfNonEmptyStrings
		options?: #compilerOptions
		targets?: [string]: #compilerOptions
	})

	#arrayOfNonEmptyStrings: list.UniqueItems() & [...#nonEmptyString]

	#compilerOptions: close({
		// Optimizes the module.
		optimize?: bool

		// How much to focus on optimizing code.
		optimizeLevel?: >=0 & <=3

		// How much to focus on shrinking code size.
		shrinkLevel?: >=0 & <=2

		// Re-optimizes until no further improvements can be made.
		converge?: bool
		baseDir?:  #nonEmptyString
		outFile?:  #nonEmptyString
		textFile?: #nonEmptyString

		// Specified the bindings to generate.
		bindings?: matchN(>=1, [_#defs."/definitions/compilerOptions/properties/bindings/definitions/bindings", list.UniqueItems() & [..._#defs."/definitions/compilerOptions/properties/bindings/definitions/bindings"]])

		// Enables source map generation. Optionally takes the URL.
		sourceMap?: matchN(>=1, [bool, #nonEmptyString])

		// Specifies the runtime variant to include in the program.
		runtime?: matchN(>=1, ["incremental" | "minimal" | "stub", #nonEmptyString])

		// Disallows the use of unsafe features in user code.
		noUnsafe?: bool

		// Enables debug information in emitted binaries.
		debug?: bool

		// Replaces assertions with just their value without trapping.
		noAssert?: bool

		// Performs compilation as usual but does not emit code.
		noEmit?: bool

		// Imports the memory provided as 'env.memory'.
		importMemory?: bool

		// Does not export the memory as 'memory'.
		noExportMemory?: bool

		// Sets the initial memory size in pages.
		initialMemory?: number

		// Sets the maximum memory size in pages.
		maximumMemory?: number

		// Declare memory as shared. Requires maximumMemory.
		sharedMemory?: number

		// Assume that imported memory is zero filled. Requires
		// importMemory.
		zeroFilledMemory?: bool

		// Sets the start offset of compiler-generated static memory.
		memoryBase?: number

		// Imports the function table provided as 'env.table'.
		importTable?: bool

		// Exports the function table as 'table'.
		exportTable?: bool
		exportStart?: #nonEmptyString
		lib?:         #nonEmptyStringOrArrayOfNonEmptyStrings
		path?:        #nonEmptyStringOrArrayOfNonEmptyStrings
		use?:         #nonEmptyStringOrArrayOfNonEmptyStrings

		// Sets the trap mode to use.
		trapMode?:  "allow" | "clamp" | "js"
		runPasses?: #nonEmptyStringOrArrayOfNonEmptyStrings

		// Skips validating the module using Binaryen.
		noValidate?: bool

		// Enables WebAssembly features that are disabled by default.
		enable?: matchN(>=1, [#webAssemblyFeatures, list.UniqueItems() & [...#webAssemblyFeatures]])

		// Disables WebAssembly features that are enabled by default.
		disable?: matchN(>=1, [#webAssemblyFeatures, list.UniqueItems() & [...#webAssemblyFeatures]])
		transform?: #nonEmptyStringOrArrayOfNonEmptyStrings

		// Make yourself sad for no good reason.
		pedantic?: bool

		// Prints measuring information on I/O and compile times.
		stats?: bool

		// Disables terminal colors.
		noColors?: bool

		// Exports the runtime helpers (__new, __collect etc.).
		exportRuntime?: bool

		// Exports the runtime helpers (__new, __collect etc.).
		stackSize?: >=0

		// Enforces very low (<64k) memory constraints.
		lowMemoryLimit?: >=0

		// Sets the start offset of emitted table elements.
		tableBase?: >=0
		wasm?:      #nonEmptyString
	})

	#nonEmptyString: strings.MinRunes(1)

	#nonEmptyStringOrArrayOfNonEmptyStrings: matchN(>=1, [#nonEmptyString, #arrayOfNonEmptyStrings])

	#webAssemblyFeatures: "sign-extension" | "mutable-globals" | "nontrapping-f2i" | "bulk-memory" | "simd" | "threads" | "exception-handling" | "tail-calls" | "reference-types" | "multi-value" | "gc" | "memory64"

	_#defs: "/definitions/compilerOptions/properties/bindings/definitions/bindings": "esm" | "raw"
}

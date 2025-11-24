// JSON schema for the TypeScript compiler's configuration file
package mypackage

import "list"

#Tsconfig: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/tsconfig")
	matchN(8, [#compilerOptionsDefinition & {
		...
	}, #compileOnSaveDefinition & {
		...
	}, #typeAcquisitionDefinition & {
		...
	}, #extendsDefinition & {
		...
	}, #watchOptionsDefinition & {
		...
	}, #buildOptionsDefinition & {
		...
	}, #tsNodeDefinition & {
		...
	}, matchN(>=1, [#filesDefinition & {
		...
	}, #excludeDefinition & {
		...
	}, #includeDefinition & {
		...
	}, #referencesDefinition & {
		...
	}])])

	#: "//": _

	#buildOptionsDefinition: null | bool | number | string | [...] | {
		buildOptions?: null | bool | number | string | [...] | {
			// ~
			dry?: null | bool

			// Build all projects, including those that appear to be up to
			// date
			force?: null | bool

			// Enable verbose logging
			verbose?: null | bool

			// Save .tsbuildinfo files to allow for incremental compilation of
			// projects.
			incremental?: null | bool

			// Have recompiles in projects that use `incremental` and `watch`
			// mode assume that changes within a file will only affect files
			// directly depending on it.
			assumeChangesOnlyAffectDirectDependencies?: null | bool

			// Log paths used during the `moduleResolution` process.
			traceResolution?: null | bool
			...
		}
		...
	}

	#compileOnSaveDefinition: null | bool | number | string | [...] | {
		// Enable Compile-on-Save for this project.
		compileOnSave?: null | bool
		...
	}

	#compilerOptionsDefinition: null | bool | number | string | [...] | {
		// Instructs the TypeScript compiler how to compile .ts files.
		compilerOptions?: _#defs."/definitions/compilerOptionsDefinition/properties/compilerOptions"
		...
	}

	#excludeDefinition: null | bool | number | string | [...] | {
		// Specifies a list of files to be excluded from compilation. The
		// 'exclude' property only affects the files included via the
		// 'include' property and not the 'files' property. Glob patterns
		// require TypeScript version 2.0 or later.
		exclude?: null | list.UniqueItems() & [...null | string]
		...
	}

	#extendsDefinition: null | bool | number | string | [...] | {
		// Path to base configuration file to inherit from (requires
		// TypeScript version 2.1 or later), or array of base files, with
		// the rightmost files having the greater priority (requires
		// TypeScript version 5.0 or later).
		extends?: matchN(1, [string, [...string]])
		...
	}

	#filesDefinition: null | bool | number | string | [...] | {
		// If no 'files' or 'include' property is present in a
		// tsconfig.json, the compiler defaults to including all files in
		// the containing directory and subdirectories except those
		// specified by 'exclude'. When a 'files' property is specified,
		// only those files and those specified by 'include' are
		// included.
		files?: null | list.UniqueItems() & [...null | string]
		...
	}

	#includeDefinition: null | bool | number | string | [...] | {
		// Specifies a list of glob patterns that match files to be
		// included in compilation. If no 'files' or 'include' property
		// is present in a tsconfig.json, the compiler defaults to
		// including all files in the containing directory and
		// subdirectories except those specified by 'exclude'. Requires
		// TypeScript version 2.0 or later.
		include?: null | list.UniqueItems() & [...null | string]
		...
	}

	#referencesDefinition: null | bool | number | string | [...] | {
		// Referenced projects. Requires TypeScript version 3.0 or later.
		references?: null | list.UniqueItems() & [...null | {
			// Path to referenced tsconfig or to folder containing tsconfig.
			path?: null | string
			...
		}]
		...
	}

	#tsNodeDefinition: null | bool | number | string | [...] | {
		// ts-node options. See also:
		// https://typestrong.org/ts-node/docs/configuration
		//
		// ts-node offers TypeScript execution and REPL for node.js, with
		// source map support.
		"ts-node"?: null | {
			// Specify a custom TypeScript compiler.
			compiler?: null | string

			// Use TypeScript's compiler host API instead of the language
			// service API.
			compilerHost?: null | bool

			// JSON object to merge with TypeScript `compilerOptions`.
			compilerOptions?: _#defs."/definitions/compilerOptionsDefinition/properties/compilerOptions" & (null | {
				...
			}) & (null | {
				...
			})

			// Emit output files into `.ts-node` directory.
			emit?: null | bool

			// Enable native ESM support.
			//
			// For details, see
			// https://typestrong.org/ts-node/docs/imports#native-ecmascript-modules
			esm?: null | bool

			// Allows the usage of top level await in REPL.
			//
			// Uses node's implementation which accomplishes this with an AST
			// syntax transformation.
			//
			// Enabled by default when tsconfig target is es2018 or above. Set
			// to false to disable.
			//
			// **Note**: setting to `true` when tsconfig target is too low
			// will throw an Error. Leave as `undefined`
			// to get default, automatic behavior.
			experimentalReplAwait?: null | bool

			// Enable experimental features that re-map imports and require
			// calls to support:
			// `baseUrl`, `paths`, `rootDirs`, `.js` to `.ts` file extension
			// mappings,
			// `outDir` to `rootDir` mappings for composite projects and
			// monorepos.
			//
			// For details, see
			// https://github.com/TypeStrong/ts-node/issues/1514
			experimentalResolver?: null | bool

			// Like node's `--experimental-specifier-resolution`, , but can
			// also be set in your `tsconfig.json` for convenience.
			//
			// For details, see
			// https://nodejs.org/dist/latest-v18.x/docs/api/esm.html#customizing-esm-specifier-resolution-algorithm
			experimentalSpecifierResolution?: "explicit" | "node"

			// Load "files" and "include" from `tsconfig.json` on startup.
			//
			// Default is to override `tsconfig.json` "files" and "include" to
			// only include the entrypoint script.
			files?: null | bool

			// Paths which should not be compiled.
			//
			// Each string in the array is converted to a regular expression
			// via `new RegExp()` and tested against source paths prior to
			// compilation.
			//
			// Source paths are normalized to posix-style separators, relative
			// to the directory containing `tsconfig.json` or to cwd if no
			// `tsconfig.json` is loaded.
			//
			// Default is to ignore all node_modules subdirectories.
			ignore?: null | [...null | string]

			// Ignore TypeScript warnings by diagnostic code.
			ignoreDiagnostics?: null | [...number | string]

			// Logs TypeScript errors to stderr instead of throwing
			// exceptions.
			logError?:    null | bool
			moduleTypes?: #tsNodeModuleTypes

			// Re-order file extensions so that TypeScript imports are
			// preferred.
			//
			// For example, when both `index.js` and `index.ts` exist,
			// enabling this option causes `require('./index')` to resolve to
			// `index.ts` instead of `index.js`
			preferTsExts?: null | bool

			// Use pretty diagnostic formatter.
			pretty?: null | bool

			// Modules to require, like node's `--require` flag.
			//
			// If specified in `tsconfig.json`, the modules will be resolved
			// relative to the `tsconfig.json` file.
			//
			// If specified programmatically, each input string should be
			// pre-resolved to an absolute path for
			// best results.
			require?: null | [...null | string]

			// Scope compiler to files within `scopeDir`.
			scope?:    null | bool
			scopeDir?: null | string

			// Skip ignore check, so that compilation will be attempted for
			// all files with matching extensions.
			skipIgnore?: null | bool

			// Transpile with swc instead of the TypeScript compiler, and skip
			// typechecking.
			//
			// Equivalent to setting both `transpileOnly: true` and
			// `transpiler: 'ts-node/transpilers/swc'`
			//
			// For complete instructions:
			// https://typestrong.org/ts-node/docs/transpilers
			swc?: null | bool

			// Use TypeScript's faster `transpileModule`.
			transpileOnly?: null | bool

			// Specify a custom transpiler for use with transpileOnly
			transpiler?: matchN(>=1, [null | list.MaxItems(2) & [null | string, null | {
				...
			}, ...] & [_, _, ...], null | string])

			// **DEPRECATED** Specify type-check is enabled (e.g.
			// `transpileOnly == false`).
			typeCheck?: null | bool
			...
		}
		...
	}

	#tsNodeModuleTypes: null | {
		...
	}

	#typeAcquisitionDefinition: null | bool | number | string | [...] | {
		// Auto type (.d.ts) acquisition options for this project.
		// Requires TypeScript version 2.1 or later.
		typeAcquisition?: null | {
			// Enable auto type acquisition
			enable?: null | bool

			// Specifies a list of type declarations to be included in auto
			// type acquisition. Ex. ["jquery", "lodash"]
			include?: null | list.UniqueItems() & [...null | string]

			// Specifies a list of type declarations to be excluded from auto
			// type acquisition. Ex. ["jquery", "lodash"]
			exclude?: null | list.UniqueItems() & [...null | string]
			...
		}
		...
	}

	#watchOptionsDefinition: null | bool | number | string | [...] | {
		// Settings for the watch mode in TypeScript.
		watchOptions?: null | {
			// ~
			force?: null | string

			// Specify how the TypeScript watch mode works.
			watchFile?: null | string

			// Specify how directories are watched on systems that lack
			// recursive file-watching functionality.
			watchDirectory?: null | string

			// Specify what approach the watcher should use if the system runs
			// out of native file watchers.
			fallbackPolling?: null | string

			// Synchronously call callbacks and update the state of directory
			// watchers on platforms that don`t support recursive watching
			// natively.
			synchronousWatchDirectory?: null | bool

			// Remove a list of files from the watch mode's processing.
			excludeFiles?: null | list.UniqueItems() & [...null | string]

			// Remove a list of directories from the watch process.
			excludeDirectories?: null | list.UniqueItems() & [...null | string]
			...
		}
		...
	}

	// Instructs the TypeScript compiler how to compile .ts files.
	_#defs: "/definitions/compilerOptionsDefinition/properties/compilerOptions": null | {
		// Enable importing files with any extension, provided a
		// declaration file is present.
		allowArbitraryExtensions?: null | bool

		// Allow imports to include TypeScript file extensions. Requires
		// either '--noEmit' or '--emitDeclarationOnly' to be set.
		allowImportingTsExtensions?: null | bool

		// No longer supported. In early versions, manually set the text
		// encoding for reading files.
		charset?: null | string

		// Enable constraints that allow a TypeScript project to be used
		// with project references.
		composite?: null | bool

		// Conditions to set in addition to the resolver-specific defaults
		// when resolving imports.
		customConditions?: null | list.UniqueItems() & [...null | string]

		// Generate .d.ts files from TypeScript and JavaScript files in
		// your project.
		declaration?: null | bool

		// Specify the output directory for generated declaration files.
		declarationDir?: null | string

		// Output compiler performance information after building.
		diagnostics?: null | bool

		// Reduce the number of projects loaded automatically by
		// TypeScript.
		disableReferencedProjectLoad?: null | bool

		// Enforces using indexed accessors for keys declared using an
		// indexed type
		noPropertyAccessFromIndexSignature?: null | bool

		// Emit a UTF-8 Byte Order Mark (BOM) in the beginning of output
		// files.
		emitBOM?: null | bool

		// Only output d.ts files and not JavaScript files.
		emitDeclarationOnly?: null | bool

		// Do not allow runtime constructs that are not part of
		// ECMAScript.
		erasableSyntaxOnly?: null | bool

		// Differentiate between undefined and not present when type
		// checking
		exactOptionalPropertyTypes?: null | bool

		// Enable incremental compilation. Requires TypeScript version 3.4
		// or later.
		incremental?: null | bool

		// Specify the folder for .tsbuildinfo incremental compilation
		// files.
		tsBuildInfoFile?: null | string

		// Include sourcemap files inside the emitted JavaScript.
		inlineSourceMap?: null | bool

		// Include source code in the sourcemaps inside the emitted
		// JavaScript.
		inlineSources?: null | bool

		// Specify what JSX code is generated.
		jsx?: "preserve" | "react" | "react-jsx" | "react-jsxdev" | "react-native"

		// Specify the object invoked for `createElement`. This only
		// applies when targeting `react` JSX emit.
		reactNamespace?: null | string

		// Specify the JSX factory function used when targeting React JSX
		// emit, e.g. 'React.createElement' or 'h'
		jsxFactory?: null | string

		// Specify the JSX Fragment reference used for fragments when
		// targeting React JSX emit e.g. 'React.Fragment' or 'Fragment'.
		jsxFragmentFactory?: null | string

		// Specify module specifier used to import the JSX factory
		// functions when using `jsx: react-jsx`.
		jsxImportSource?: null | string

		// Print all of the files read during the compilation.
		listFiles?: null | bool

		// Specify the location where debugger should locate map files
		// instead of generated locations.
		mapRoot?: null | string

		// Specify what module code is generated.
		module?: matchN(>=1, ["commonjs" | "amd" | "system" | "umd" | "es6" | "es2015" | "es2020" | "esnext" | "none" | "es2022" | "node16" | "node18" | "node20" | "nodenext" | "preserve", null | =~"^([Cc][Oo][Mm][Mm][Oo][Nn][Jj][Ss]|[AaUu][Mm][Dd]|[Ss][Yy][Ss][Tt][Ee][Mm]|[Ee][Ss]([356]|20(1[567]|2[02])|[Nn][Ee][Xx][Tt])|[Nn][Oo][dD][Ee]1[68]|[Nn][Oo][Dd][Ee][Nn][Ee][Xx][Tt]|[Nn][Oo][Nn][Ee]|[Pp][Rr][Ee][Ss][Ee][Rr][Vv][Ee])$"])

		// Specify how TypeScript looks up a file from a given module
		// specifier.
		moduleResolution?: matchN(>=1, ["classic" | "node" | "node10" | "node16" | "nodenext" | "bundler", null | =~"^(([Nn]ode)|([Nn]ode1[06])|([Nn]ode[Nn]ext)|([Cc]lassic)|([Bb]undler))$"])

		// Set the newline character for emitting files.
		newLine?: matchN(>=1, ["crlf" | "lf", null | =~"^(CRLF|LF|crlf|lf)$"])

		// Disable emitting file from a compilation.
		noEmit?: null | bool

		// Disable generating custom helper functions like `__extends` in
		// compiled output.
		noEmitHelpers?: null | bool

		// Disable emitting files if any type checking errors are
		// reported.
		noEmitOnError?: null | bool

		// Enable error reporting for expressions and declarations with an
		// implied `any` type..
		noImplicitAny?: null | bool

		// Enable error reporting when `this` is given the type `any`.
		noImplicitThis?: null | bool

		// Enable error reporting when a local variable isn't read.
		noUnusedLocals?: null | bool

		// Raise an error when a function parameter isn't read
		noUnusedParameters?: null | bool

		// Disable including any library files, including the default
		// lib.d.ts.
		noLib?: null | bool

		// Disallow `import`s, `require`s or `<reference>`s from expanding
		// the number of files TypeScript should add to a project.
		noResolve?: null | bool

		// Disable strict checking of generic signatures in function
		// types.
		noStrictGenericChecks?: null | bool

		// DEPRECATED. Specify an output for the build. It is recommended
		// to use `outFile` instead.
		out?: null | string

		// Skip type checking .d.ts files that are included with
		// TypeScript.
		skipDefaultLibCheck?: null | bool

		// Skip type checking all .d.ts files.
		skipLibCheck?: null | bool

		// Specify a file that bundles all outputs into one JavaScript
		// file. If `declaration` is true, also designates a file that
		// bundles all .d.ts output.
		outFile?: null | string

		// Specify an output folder for all emitted files.
		outDir?: null | string

		// Disable erasing `const enum` declarations in generated code.
		preserveConstEnums?: null | bool

		// Disable resolving symlinks to their realpath. This correlates
		// to the same flag in node.
		preserveSymlinks?: null | bool

		// Preserve unused imported values in the JavaScript output that
		// would otherwise be removed
		preserveValueImports?: null | bool

		// Disable wiping the console in watch mode
		preserveWatchOutput?: null | bool

		// Enable color and formatting in output to make compiler errors
		// easier to read
		pretty?: null | bool

		// Disable emitting comments.
		removeComments?: null | bool

		// Rewrite '.ts', '.tsx', '.mts', and '.cts' file extensions in
		// relative import paths to their JavaScript equivalent in output
		// files.
		rewriteRelativeImportExtensions?: null | bool

		// Specify the root folder within your source files.
		rootDir?: null | string

		// Ensure that each file can be safely transpiled without relying
		// on other imports.
		isolatedModules?: null | bool

		// Create source map files for emitted JavaScript files.
		sourceMap?: null | bool

		// Specify the root path for debuggers to find the reference
		// source code.
		sourceRoot?: null | string

		// Disable reporting of excess property errors during the creation
		// of object literals.
		suppressExcessPropertyErrors?: null | bool

		// Suppress `noImplicitAny` errors when indexing objects that lack
		// index signatures.
		suppressImplicitAnyIndexErrors?: null | bool

		// Disable emitting declarations that have `@internal` in their
		// JSDoc comments.
		stripInternal?: null | bool

		// Set the JavaScript language version for emitted JavaScript and
		// include compatible library declarations.
		target?: matchN(>=1, ["es3" | "es5" | "es6" | "es2015" | "es2016" | "es2017" | "es2018" | "es2019" | "es2020" | "es2021" | "es2022" | "es2023" | "es2024" | "esnext", null | =~"^([Ee][Ss]([356]|(20(1[56789]|2[01234]))|[Nn][Ee][Xx][Tt]))$"])

		// Default catch clause variables as `unknown` instead of `any`.
		useUnknownInCatchVariables?: null | bool

		// Watch input files.
		watch?: null | bool

		// Specify the polling strategy to use when the system runs out of
		// or doesn't support native file watchers. Requires TypeScript
		// version 3.8 or later.
		fallbackPolling?: "fixedPollingInterval" | "priorityPollingInterval" | "dynamicPriorityPolling" | "fixedInterval" | "priorityInterval" | "dynamicPriority" | "fixedChunkSize"

		// Specify the strategy for watching directories under systems
		// that lack recursive file-watching functionality. Requires
		// TypeScript version 3.8 or later.
		watchDirectory?: "useFsEvents" | "fixedPollingInterval" | "dynamicPriorityPolling" | "fixedChunkSizePolling"

		// Specify the strategy for watching individual files. Requires
		// TypeScript version 3.8 or later.
		watchFile?: "fixedPollingInterval" | "priorityPollingInterval" | "dynamicPriorityPolling" | "useFsEvents" | "useFsEventsOnParentDirectory" | "fixedChunkSizePolling"

		// Enable experimental support for TC39 stage 2 draft decorators.
		experimentalDecorators?: null | bool

		// Emit design-type metadata for decorated declarations in source
		// files.
		emitDecoratorMetadata?: null | bool

		// Disable error reporting for unused labels.
		allowUnusedLabels?: null | bool

		// Enable error reporting for codepaths that do not explicitly
		// return in a function.
		noImplicitReturns?: null | bool

		// Add `undefined` to a type when accessed using an index.
		noUncheckedIndexedAccess?: null | bool

		// Enable error reporting for fallthrough cases in switch
		// statements.
		noFallthroughCasesInSwitch?: null | bool

		// Ensure overriding members in derived classes are marked with an
		// override modifier.
		noImplicitOverride?: null | bool

		// Disable error reporting for unreachable code.
		allowUnreachableCode?: null | bool

		// Ensure that casing is correct in imports.
		forceConsistentCasingInFileNames?: null | bool

		// Emit a v8 CPU profile of the compiler run for debugging.
		generateCpuProfile?: null | string

		// Specify the base directory to resolve non-relative module
		// names.
		baseUrl?: null | string

		// Specify a set of entries that re-map imports to additional
		// lookup locations.
		paths?: null | {
			[string]: null | list.UniqueItems() & [...null | string]
		}

		// Specify a list of language service plugins to include.
		plugins?: null | [...null | {
			// Plugin name.
			name?: null | string
			...
		}]

		// Allow multiple folders to be treated as one when resolving
		// modules.
		rootDirs?: null | list.UniqueItems() & [...null | string]

		// Specify multiple folders that act like `./node_modules/@types`.
		typeRoots?: null | list.UniqueItems() & [...null | string]

		// Specify type package names to be included without being
		// referenced in a source file.
		types?: null | list.UniqueItems() & [...null | string]

		// Enable tracing of the name resolution process. Requires
		// TypeScript version 2.0 or later.
		traceResolution?: null | bool

		// Allow JavaScript files to be a part of your program. Use the
		// `checkJS` option to get errors from these files.
		allowJs?: null | bool

		// Disable truncating types in error messages.
		noErrorTruncation?: null | bool

		// Allow 'import x from y' when a module doesn't have a default
		// export.
		allowSyntheticDefaultImports?: null | bool

		// Disable adding 'use strict' directives in emitted JavaScript
		// files.
		noImplicitUseStrict?: null | bool

		// Print the names of emitted files after a compilation.
		listEmittedFiles?: null | bool

		// Remove the 20mb cap on total source code size for JavaScript
		// files in the TypeScript language server.
		disableSizeLimit?: null | bool

		// Specify a set of bundled library declaration files that
		// describe the target runtime environment.
		lib?: null | list.UniqueItems() & [...matchN(>=1, ["ES5" | "ES6" | "ES2015" | "ES2015.Collection" | "ES2015.Core" | "ES2015.Generator" | "ES2015.Iterable" | "ES2015.Promise" | "ES2015.Proxy" | "ES2015.Reflect" | "ES2015.Symbol.WellKnown" | "ES2015.Symbol" | "ES2016" | "ES2016.Array.Include" | "ES2017" | "ES2017.Intl" | "ES2017.Object" | "ES2017.SharedMemory" | "ES2017.String" | "ES2017.TypedArrays" | "ES2017.ArrayBuffer" | "ES2018" | "ES2018.AsyncGenerator" | "ES2018.AsyncIterable" | "ES2018.Intl" | "ES2018.Promise" | "ES2018.Regexp" | "ES2019" | "ES2019.Array" | "ES2019.Intl" | "ES2019.Object" | "ES2019.String" | "ES2019.Symbol" | "ES2020" | "ES2020.BigInt" | "ES2020.Promise" | "ES2020.String" | "ES2020.Symbol.WellKnown" | "ESNext" | "ESNext.Array" | "ESNext.AsyncIterable" | "ESNext.BigInt" | "ESNext.Collection" | "ESNext.Intl" | "ESNext.Iterator" | "ESNext.Object" | "ESNext.Promise" | "ESNext.Regexp" | "ESNext.String" | "ESNext.Symbol" | "DOM" | "DOM.AsyncIterable" | "DOM.Iterable" | "ScriptHost" | "WebWorker" | "WebWorker.AsyncIterable" | "WebWorker.ImportScripts" | "Webworker.Iterable" | "ES7" | "ES2021" | "ES2020.SharedMemory" | "ES2020.Intl" | "ES2020.Date" | "ES2020.Number" | "ES2021.Promise" | "ES2021.String" | "ES2021.WeakRef" | "ESNext.WeakRef" | "ES2021.Intl" | "ES2022" | "ES2022.Array" | "ES2022.Error" | "ES2022.Intl" | "ES2022.Object" | "ES2022.String" | "ES2022.SharedMemory" | "ES2022.RegExp" | "ES2023" | "ES2023.Array" | "ES2024" | "ES2024.ArrayBuffer" | "ES2024.Collection" | "ES2024.Object" | "ES2024.Promise" | "ES2024.Regexp" | "ES2024.SharedMemory" | "ES2024.String" | "Decorators" | "Decorators.Legacy" | "ES2017.Date" | "ES2023.Collection" | "ESNext.Decorators" | "ESNext.Disposable" | "ESNext.Error" | "ESNext.Sharedmemory", null | =~"^[Ee][Ss]5|[Ee][Ss]6|[Ee][Ss]7$", null | =~"^[Ee][Ss]2015(\\.([Cc][Oo][Ll][Ll][Ee][Cc][Tt][Ii][Oo][Nn]|[Cc][Oo][Rr][Ee]|[Gg][Ee][Nn][Ee][Rr][Aa][Tt][Oo][Rr]|[Ii][Tt][Ee][Rr][Aa][Bb][Ll][Ee]|[Pp][Rr][Oo][Mm][Ii][Ss][Ee]|[Pp][Rr][Oo][Xx][Yy]|[Rr][Ee][Ff][Ll][Ee][Cc][Tt]|[Ss][Yy][Mm][Bb][Oo][Ll]\\.[Ww][Ee][Ll][Ll][Kk][Nn][Oo][Ww][Nn]|[Ss][Yy][Mm][Bb][Oo][Ll]))?$", null | =~"^[Ee][Ss]2016(\\.[Aa][Rr][Rr][Aa][Yy]\\.[Ii][Nn][Cc][Ll][Uu][Dd][Ee])?$", null | =~"^[Ee][Ss]2017(\\.([Ii][Nn][Tt][Ll]|[Oo][Bb][Jj][Ee][Cc][Tt]|[Ss][Hh][Aa][Rr][Ee][Dd][Mm][Ee][Mm][Oo][Rr][Yy]|[Ss][Tt][Rr][Ii][Nn][Gg]|[Tt][Yy][Pp][Ee][Dd][Aa][Rr][Rr][Aa][Yy][Ss]|[Dd][Aa][Tt][Ee]|[Aa][Rr][Rr][Aa][Yy][Bb][Uu][Ff][Ff][Ee][Rr]))?$", null | =~"^[Ee][Ss]2018(\\.([Aa][Ss][Yy][Nn][Cc][Gg][Ee][Nn][Ee][Rr][Aa][Tt][Oo][Rr]|[Aa][Ss][Yy][Nn][Cc][Ii][Tt][Ee][Rr][Aa][Bb][Ll][Ee]|[Ii][Nn][Tt][Ll]|[Pp][Rr][Oo][Mm][Ii][Ss][Ee]|[Rr][Ee][Gg][Ee][Xx][Pp]))?$", null | =~"^[Ee][Ss]2019(\\.([Aa][Rr][Rr][Aa][Yy]|[Ii][Nn][Tt][Ll]|[Oo][Bb][Jj][Ee][Cc][Tt]|[Ss][Tt][Rr][Ii][Nn][Gg]|[Ss][Yy][Mm][Bb][Oo][Ll]))?$", null | =~"^[Ee][Ss]2020(\\.([Bb][Ii][Gg][Ii][Nn][Tt]|[Pp][Rr][Oo][Mm][Ii][Ss][Ee]|[Ss][Tt][Rr][Ii][Nn][Gg]|[Ss][Yy][Mm][Bb][Oo][Ll]\\.[Ww][Ee][Ll][Ll][Kk][Nn][Oo][Ww][Nn]|[Ss][Hh][Aa][Rr][Ee][Dd][Mm][Ee][Mm][Oo][Rr][Yy]|[Ii][Nn][Tt][Ll]|[Dd][Aa][Tt][Ee]|[Nn][Uu][Mm][Bb][Ee][Rr]))?$", null | =~"^[Ee][Ss]2021(\\.([Ii][Nn][Tt][Ll]|[Pp][Rr][Oo][Mm][Ii][Ss][Ee]|[Ss][Tt][Rr][Ii][Nn][Gg]|[Ww][Ee][Aa][Kk][Rr][Ee][Ff]))?$", null | =~"^[Ee][Ss]2022(\\.([Aa][Rr][Rr][Aa][Yy]|[Ee][Rr][Rr][Oo][Rr]|[Ii][Nn][Tt][Ll]|[Oo][Bb][Jj][Ee][Cc][Tt]|[Ss][Tt][Rr][Ii][Nn][Gg]|[Ss][Hh][Aa][Rr][Ee][Dd][Mm][Ee][Mm][Oo][Rr][Yy]|[Rr][Ee][Gg][Ee][Xx][Pp]))?$", null | =~"^[Ee][Ss]2023(\\.([Aa][Rr][Rr][Aa][Yy]|[Cc][Oo][Ll][Ll][Ee][Cc][Tt][Ii][Oo][Nn]))?$", null | =~"^[Ee][Ss]2024(\\.([Aa][Rr][Rr][Aa][Yy][Bb][Uu][Ff][Ff][Ee][Rr]|[Cc][Oo][Ll][Ll][Ee][Cc][Tt][Ii][Oo][Nn]|[Oo][Bb][Jj][Ee][Cc][Tt]|[Pp][Rr][Oo][Mm][Ii][Ss][Ee]|[Rr][Ee][Gg][Ee][Xx][Pp]|[Ss][Hh][Aa][Rr][Ee][Dd][Mm][Ee][Mm][Oo][Rr][Yy]|[Ss][Tt][Rr][Ii][Nn][Gg]))?$", null | =~"^[Ee][Ss][Nn][Ee][Xx][Tt](\\.([Aa][Rr][Rr][Aa][Yy]|[Aa][Ss][Yy][Nn][Cc][Ii][Tt][Ee][Rr][Aa][Bb][Ll][Ee]|[Bb][Ii][Gg][Ii][Nn][Tt]|[Ii][Nn][Tt][Ll]|[Pp][Rr][Oo][Mm][Ii][Ss][Ee]|[Ss][Tt][Rr][Ii][Nn][Gg]|[Ss][Yy][Mm][Bb][Oo][Ll]|[Ww][Ee][Aa][Kk][Rr][Ee][Ff]|[Dd][Ee][Cc][Oo][Rr][Aa][Tt][Oo][Rr][Ss]|[Dd][Ii][Ss][Pp][Oo][Ss][Aa][Bb][Ll][Ee]))?$", null | =~"^[Dd][Oo][Mm](\\.([Aa][Ss][Yy][Nn][Cc])?[Ii][Tt][Ee][Rr][Aa][Bb][Ll][Ee])?$", null | =~"^[Ss][Cc][Rr][Ii][Pp][Tt][Hh][Oo][Ss][Tt]$", null | =~"^[Ww][Ee][Bb][Ww][Oo][Rr][Kk][Ee][Rr](\\.([Ii][Mm][Pp][Oo][Rr][Tt][Ss][Cc][Rr][Ii][Pp][Tt][Ss]|([Aa][Ss][Yy][Nn][Cc])?[Ii][Tt][Ee][Rr][Aa][Bb][Ll][Ee]))?$", null | =~"^[Dd][Ee][Cc][Oo][Rr][Aa][Tt][Oo][Rr][Ss](\\.([Ll][Ee][Gg][Aa][Cc][Yy]))?$"])]

		// Enable lib replacement.
		libReplacement?: null | bool

		// Specify how TypeScript determine a file as module.
		moduleDetection?: "auto" | "legacy" | "force"

		// When type checking, take into account `null` and `undefined`.
		strictNullChecks?: null | bool

		// Specify the maximum folder depth used for checking JavaScript
		// files from `node_modules`. Only applicable with `allowJs`.
		maxNodeModuleJsDepth?: null | number

		// Allow importing helper functions from tslib once per project,
		// instead of including them per-file.
		importHelpers?: null | bool

		// Specify emit/checking behavior for imports that are only used
		// for types.
		importsNotUsedAsValues?: "remove" | "preserve" | "error"

		// Ensure 'use strict' is always emitted.
		alwaysStrict?: null | bool

		// Enable all strict type checking options.
		strict?: null | bool

		// Check that the arguments for `bind`, `call`, and `apply`
		// methods match the original function.
		strictBindCallApply?: null | bool

		// Emit more compliant, but verbose and less performant JavaScript
		// for iteration.
		downlevelIteration?: null | bool

		// Enable error reporting in type-checked JavaScript files.
		checkJs?: null | bool

		// When assigning functions, check to ensure parameters and the
		// return values are subtype-compatible.
		strictFunctionTypes?: null | bool

		// Check for class properties that are declared but not set in the
		// constructor.
		strictPropertyInitialization?: null | bool

		// Emit additional JavaScript to ease support for importing
		// CommonJS modules. This enables `allowSyntheticDefaultImports`
		// for type compatibility.
		esModuleInterop?: null | bool

		// Allow accessing UMD globals from modules.
		allowUmdGlobalAccess?: null | bool

		// Make keyof only return strings instead of string, numbers or
		// symbols. Legacy option.
		keyofStringsOnly?: null | bool

		// Emit ECMAScript-standard-compliant class fields.
		useDefineForClassFields?: null | bool

		// Create sourcemaps for d.ts files.
		declarationMap?: null | bool

		// Enable importing .json files
		resolveJsonModule?: null | bool

		// Use the package.json 'exports' field when resolving package
		// imports.
		resolvePackageJsonExports?: null | bool

		// Use the package.json 'imports' field when resolving imports.
		resolvePackageJsonImports?: null | bool

		// Have recompiles in '--incremental' and '--watch' assume that
		// changes within a file will only affect files directly
		// depending on it. Requires TypeScript version 3.8 or later.
		assumeChangesOnlyAffectDirectDependencies?: null | bool

		// Output more detailed compiler performance information after
		// building.
		extendedDiagnostics?: null | bool

		// Print names of files that are part of the compilation and then
		// stop processing.
		listFilesOnly?: null | bool

		// Disable preferring source files instead of declaration files
		// when referencing composite projects
		disableSourceOfProjectReferenceRedirect?: null | bool

		// Opt a project out of multi-project reference checking when
		// editing.
		disableSolutionSearching?: null | bool

		// Do not transform or elide any imports or exports not marked as
		// type-only, ensuring they are written in the output file's
		// format based on the 'module' setting.
		verbatimModuleSyntax?: null | bool

		// Disable full type checking (only critical parse and emit errors
		// will be reported)
		noCheck?: null | bool

		// Require sufficient annotation on exports so other tools can
		// trivially generate declaration files.
		isolatedDeclarations?: null | bool

		// Check side effect imports.
		noUncheckedSideEffectImports?: null | bool

		// Built-in iterators are instantiated with a 'TReturn' type of
		// 'undefined' instead of 'any'.
		strictBuiltinIteratorReturn?: null | bool
		...
	}
}

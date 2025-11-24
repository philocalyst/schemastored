// JSON schema for React Cosmos configs
package mypackage

import (
	"strings"
	"list"
)

#Cosmos_config: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/cosmos-config.json")
	close({
		$schema?: string

		// The root directory that all others paths in this config are
		// relative to. Usually the root of your repo. If omitted,
		// rootDir is equal to the directory containing your Cosmos
		// config. When you don't use a Cosmos config, rootDir defaults
		// to the current working directory.
		rootDir?: strings.MinRunes(1)

		// Where to generate static exports on disk. [default:
		// "cosmos-export"]
		exportPath?: strings.MinRunes(1)

		// Automatically detect and load local plugins
		detectLocalPlugins?: bool

		// Disable plugins
		disablePlugins?: bool

		// Dir path to serve static assets from.
		staticPath?: strings.MinRunes(1)

		// Module IDs of Cosmos plugins (eg.
		// "react-cosmos-plugin-open-fixture" or "../path/to/my-plugin").
		plugins?: list.UniqueItems() & [...strings.MinRunes(1)]

		// Base URL for static assets. [default: "/"]
		publicUrl?: string

		// Name for directories that contain fixtures (eg.
		// __fixtures__/example.jsx). [default: "__fixtures__"]
		fixturesDir?: strings.MinRunes(1)

		// Suffix for fixture files (eg. example.fixture.jsx). [default:
		// "fixture"]
		fixtureFileSuffix?: strings.MinRunes(1)

		// Patterns for ignoring fixture and decorator files (eg.
		// ["**/dist/**"]]).
		ignore?: list.UniqueItems() & [...strings.MinRunes(1)]

		// Directories where the Cosmos server watches for fixture files
		// changes while running. [default: ["."]]
		watchDirs?: list.UniqueItems() & [...strings.MinRunes(1)]

		// Dynamically import fixture and decorator modules as they are
		// loaded. When false all fixture and decorator modules are
		// imported statically and bundled together. [default: false]
		lazy?: bool

		// Expose user imports and config required for the Cosmos
		// renderer. Used with React Native and in custom integrations.
		// When a path is specified it requires a file extension (eg.
		// "src/cosmos.imports.ts"). [default: false]
		exposeImports?: matchN(>=1, [strings.MinRunes(1), bool])

		// Dev server hostname. Set to null to accept connections with any
		// hostname. [default: null]
		hostname?: matchN(>=1, [strings.MinRunes(1), null])

		// Dev server port. [default: 5000]
		port?: number

		// Max number of port retries. [default: 10]
		portRetries?: number

		// Server will be served over HTTPS.
		https?: bool

		// Additional options for HTTPS server.
		httpsOptions?: close({
			// Path of a certificate file
			certPath?: string

			// Path of a certificate's key file
			keyPath?: string
		})

		// Proxy some URLs to a different HTTP server (eg. an API backend
		// dev server). Similar to devServer.proxy in webpack config.
		httpProxy?: {
			{[=~".*"]: matchN(>=1, [string, {
				target!: string
				secure?: bool
				pathRewrite?: {
					{[=~".*"]: string}
					...
				}
				logLevel?: "error" | "debug" | "info" | "warn" | "silent"
				...
			}])
			}
			...
		}

		// Modules to be imported before loading components. Stuff like
		// reset.css, polyfills, etc.
		globalImports?: list.UniqueItems() & [...strings.MinRunes(1)]

		// Required when renderer doesn't run on the same port (or host)
		// as the Playground. Useful for integrations with build tools.
		// [default: null]
		rendererUrl?: matchN(>=1, [strings.MinRunes(1), null])

		// DOM-related options
		dom?: {
			// Document selector for existing element to use as component
			// parent (eg. #root). A blank container element is created from
			// scratch if no selector is provided. [default: null]
			containerQuerySelector?: null | strings.MinRunes(1)
			...
		}

		// Vite-related options
		vite?: close({
			// Path to Vite config. Set to false to disable reading it from
			// the default path. [default: "vite.config.js"]
			configPath?: matchN(>=1, [strings.MinRunes(1), false])

			// Path to index module (eg. "src/my-index.tsx"). [default:
			// matches common index/main module paths]
			indexPath?: matchN(>=1, [strings.MinRunes(1), null])

			// Vite renderer port. [default: 5050]
			port?: number
		})

		// Webpack-related options
		webpack?: close({
			// Path to an existing webpack config, which Cosmos will reuse to
			// build your code. Set to null to disable this behavior.
			// [default: "webpack.config.js"]
			configPath?: matchN(>=1, [strings.MinRunes(1), null])

			// Path to a user module that customizes the webpack config used
			// by Cosmos. Set to null to disable this behavior. [default:
			// "webpack.override.js"]
			overridePath?: matchN(>=1, [strings.MinRunes(1), null])

			// Changes output filename from "[name].js" to
			// "[name].[contenthash].js". [default: false]
			includeHashInOutputFilename?: bool

			// Enable webpack's Hot Module Replacement. [default: true]
			hotReload?: bool

			// When using webpack's Hot Module Replacement, enable automatic
			// location reload after webpack fails to update modules.
			// [default: false]
			reloadOnFail?: bool
		})

		// UI plugin options
		ui?: {
			responsivePreview?: close({
				// List of device viewports
				devices?: [...close({
					label!:  strings.MinRunes(1)
					width!:  >=1
					height!: >=1
				})]
			})
			...
		}
	})
}

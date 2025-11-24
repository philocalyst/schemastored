// Configuration schema for Convex project settings.
//
// Documentation:
// https://docs.convex.dev/production/project-configuration#convexjson
package mypackage

import "list"

#Convex: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/convex.json")
	close({
		$schema?: string

		// Node.js specific configuration for server-side packages and
		// dependencies.
		node?: {
			// List of packages that should be installed on the server instead
			// of being bundled. Use this for packages that can't be bundled
			// or need to be installed directly on the server.
			//
			// If you want to mark all dependencies as external, you can use
			// the string '*' instead of an array.
			//
			// Documentation:
			// https://docs.convex.dev/functions/bundling#external-packages
			externalPackages?: matchN(1, [list.MatchN(>=1, "*") & list.MaxItems(1), matchN(0, [null | bool | number | string | list.MatchN(>=1, "*") | {
				...
			}]) & [...]]) & [...string]

			// The Node.js version to use for Node.js actions. The currently
			// supported values are '18', '20', and '22'.
			//
			// Documentation:
			// https://docs.convex.dev/production/project-configuration#configuring-the-nodejs-version
			nodeVersion?: string
			...
		}

		// When true, generates CommonJS-compatible API files for projects
		// not using ES modules. Enable this if your project uses
		// require() syntax instead of ES modules.
		//
		// Documentation:
		// https://docs.convex.dev/client/javascript/node#javascript-with-commonjs-require-syntax
		generateCommonJSApi?: bool

		// Path to the directory containing Convex functions. You can
		// customize this to use a different location than the default
		// 'convex/' directory.
		//
		// Documentation:
		// https://docs.convex.dev/production/project-configuration#changing-the-convex-folder-name-or-location
		functions?: string
	})
}

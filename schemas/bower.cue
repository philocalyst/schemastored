// JSON schema for Bower configuration files
package mypackage

import (
	"strings"
	"net"
)

#Bower: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/bower.json")

	// The name of your package.
	name!: strings.MaxRunes(50) & strings.MinRunes(1)

	// Help users identify and search for your package with a brief
	// description.
	description?: strings.MaxRunes(140)

	// A semantic version number.
	version?: string

	// The primary acting files necessary to use your package.
	main?: string | [...]

	// SPDX license identifier or path/url to a license.
	license?: strings.MaxRunes(140) | [...]

	// A list of files for Bower to ignore when installing your
	// package.
	ignore?: string | [...]

	// Used for search by keyword. Helps make your package easier to
	// discover without people needing to know its name.
	keywords?: [...strings.MaxRunes(50)]

	// A list of people that authored the contents of the package.
	authors?: [...string | {
		...
	}]

	// URL to learn more about the package. Falls back to GitHub
	// project if not specified and it's a GitHub endpoint.
	homepage?: net.AbsURL

	// The repository in which the source code can be found.
	repository?: {
		type?: "git"
		url?:  net.AbsURL
		...
	}

	// Dependencies are specified with a simple hash of package name
	// to a semver compatible identifier or URL.
	dependencies?: [string]: string

	// Dependencies that are only needed for development of the
	// package, e.g., test framework or building documentation.
	devDependencies?: [string]: string

	// Dependency versions to automatically resolve with if conflicts
	// occur between packages.
	resolutions?: {
		...
	}

	// If you set it to true it will refuse to publish it. This is a
	// way to prevent accidental publication of private repositories.
	private?: bool

	// Used by grunt-bower-task to specify custom install locations.
	exportsOverride?: [string]: [string]: string | [...]

	// The types of modules this package exposes
	moduleType?: string | [..."amd" | "es6" | "globals" | "node" | "yui"]

	{[=~"^_" & !~"^(name|description|version|main|license|ignore|keywords|authors|homepage|repository|dependencies|devDependencies|resolutions|private|exportsOverride|moduleType)$"]: null | bool | number | string | [...] | {
		...
	}}
	...
}

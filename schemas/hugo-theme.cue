// Hugo theme config file schema
//
// This file contains metadata about the theme and its creator or
// creators. Hugo only recognizes theme.toml file, any other
// files are not accepted. Learn more at
// https://github.com/gohugoio/hugoThemes#themetoml
package mypackage

import (
	"net"
	"strings"
)

#Hugo_theme: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/hugo-theme.json")
	close({
		// Hugo will not recognize the theme config file if it is JSON or
		// YAML format. Please use theme.toml file.
		$schema?: null

		// theme authors
		//
		// For themes that have multiple authors
		authors?: [...#."author-data"] & [_, _, ...]
		author?: #."author-data"

		// theme description
		//
		// This info is used by Hugo theme store: https://themes.gohugo.io
		description?: string

		// theme features
		features?: [...string]

		// website of the theme
		//
		// This info is used by Hugo theme store: https://themes.gohugo.io
		homepage?: net.AbsURL

		// Theme License
		//
		// Reference: https://choosealicense.com
		license?: string

		// Link to theme's license
		licenselink?: net.AbsURL

		// Minimum Hugo Version
		//
		// Since the version **0.54.0**, Hugo started using full semver.
		// Therefore, it is required to be `X.Y.Z` format. For instance:
		// `0.54` is incorrect, `0.54.0` is correct.
		min_version!: strings.MinRunes(5) & =~"^[0-9]+\\.[0-9]+\\.[0-9]+$"

		// Theme Name
		//
		// This info is used by Hugo theme store: https://themes.gohugo.io
		name!: string

		// original theme
		//
		// For themes that port an existing theme
		original?: close({
			// name of original author
			author!: string

			// his/her website
			homepage?: net.AbsURL

			// author website
			//
			// Link to source code of original theme
			repo!: net.AbsURL
		})

		// theme tags
		//
		// This info is used by Hugo theme store: https://themes.gohugo.io
		tags?: [...string]
	})

	#: "author-data": close({
		// author website
		homepage?: net.AbsURL

		// author name
		name!: string
	})
}

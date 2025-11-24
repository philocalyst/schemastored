// Pubspec
//
// Dart Pubspec file
package mypackage

import (
	"net"
	"list"
	"strings"
)

#Pubspec: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/pubspec")

	// The name of this package. The name is how other packages refer
	// to yours, should you publish it. [Learn
	// more](https://dart.dev/tools/pub/pubspec#name)
	name!:    =~"[a-z0-9_]"
	version?: #version

	// A short, plain text sales-pitch for your package in English.
	// [Learn More](https://dart.dev/tools/pub/pubspec#description)
	description?: string

	// A URL pointing to the website for your package. [Learn
	// more](https://dart.dev/tools/pub/pubspec#homepage)
	homepage?: net.AbsURL

	// The optional repository field should contain the URL for your
	// package's source code repository. [Learn
	// more](https://dart.dev/tools/pub/pubspec#repository)
	repository?: net.AbsURL

	// A URL for the package's issue tracker, where existing bugs can
	// be viewed and new bugs can be filed. [Learn
	// more](https://dart.dev/tools/pub/pubspec#issue_tracker)
	issue_tracker?: net.AbsURL

	// A site that hosts documentation, separate from the main
	// homepage and from the Pub-generated API reference. [Learn
	// more](https://dart.dev/tools/pub/pubspec#documentation)
	documentation?: net.AbsURL

	// A package may expose one or more of its scripts as executables
	// that can be run directly from the command line. [Learn
	// more](https://dart.dev/tools/pub/pubspec#executables)
	executables?: [string]: null | string

	// The platforms field specifies which platforms the package
	// supports. [Learn
	// more](https://dart.dev/tools/pub/pubspec#platforms)
	platforms?: close({
		android?: null
		ios?:     null
		linux?:   null
		macos?:   null
		web?:     null
		windows?: null
	})

	// Can be used to specify a custom pub package server to publish.
	// Specify none to prevent a package from being published. [Learn
	// more.](https://dart.dev/tools/pub/pubspec#publish_to)
	publish_to?: matchN(1, [net.AbsURL, "none"])

	// List of URLs where users can sponsor development of the
	// package. [Learn
	// more.](https://dart.dev/tools/pub/pubspec#funding)
	funding?: [...net.AbsURL]

	// Gitignore style list of files where pub will not search for
	// accidentally exposed keys. [Learn
	// more.](https://dart.dev/tools/pub/pubspec#false_secrets)
	false_secrets?: [...]

	// Showcase widgets or other visual elements using screenshots
	// displayed that will be displayed on pub.dev. [Learn
	// more.](https://dart.dev/tools/pub/pubspec#screenshots)
	screenshots?: list.MaxItems(10) & [...{
		description!: strings.MaxRunes(160)
		path!:        =~"^.+\\.(png|jpg|gif|webp)$"
		...
	}]

	// Pub.dev displays the topics on the package page as well as in
	// the search results. [See the list of available
	// topics](https://pub.dev/topics) [Learn
	// more.](https://dart.dev/tools/pub/pubspec#topics)
	topics?: list.MaxItems(5) & [...=~"^[a-z][a-z0-9-]{1,30}[a-z0-9]$"]

	// A list of security advisory identifiers that are ignored for
	// this package. [See pub.dev Security
	// Advisories](https://dart.dev/tools/pub/security-advisories)
	// [Learn
	// more.](https://dart.dev/tools/pub/pubspec#ignored_advisories)
	ignored_advisories?: [...string]
	environment?: [string]: #versionConstraint
	dependencies?:         #dependencies
	dev_dependencies?:     #dependencies
	dependency_overrides?: #dependencies

	// Flutter-specific metadata. [Learn
	// more.](https://docs.flutter.dev/tools/pubspec)
	flutter?: {
		// Whether this project uses the Material Design package. Required
		// if you use the Material icon font
		"uses-material-design"?: bool

		// Enables generation of localized strings from arb files
		generate?: bool

		// A list of directories or files that contain images or other
		// assets. [Learn
		// more.](https://flutter.dev/docs/development/ui/assets-and-images)
		assets?: [...matchN(1, [string, close({
			path!: string

			// Asset Flavors
			//
			// A list of flavors that include the asset. [Learn
			// more.](https://docs.flutter.dev/deployment/flavors#conditionally-bundling-assets-based-on-flavor)
			flavors?: [...string]

			// Asset Transformers
			//
			// A list of transformers to apply to the asset. [Learn
			// more.](https://docs.flutter.dev/ui/assets/asset-transformation)
			transformers?: [...{
				// A Dart command-line app that is invoked with dart run with at
				// least two arguments: --input, which contains the path to the
				// file to transform and --output, which is the location where
				// the transformer code must write its output to
				package!: string
				args?: [...string] & [_, ...]
				...
			}]
		})])]

		// Fonts
		//
		// A list of font families and their fonts. [Learn
		// more.](https://docs.flutter.dev/cookbook/design/fonts#declare-the-font-in-the-pubspec-yaml-file)
		fonts?: [...{
			// The name of the typeface. You use this name in the `fontFamily`
			// property of a `TextStyle` object.
			family!: string
			fonts!: [_, ...] & [...{
				// The path to the font file. Flutter supports the following font
				// formats: OpenType font collections: .ttc, TrueType fonts:
				// .ttf, OpenType fonts: .otf. Flutter does not support fonts in
				// the Web Open Font Format, .woff and .woff2, on desktop
				// platforms.
				asset!: =~"^.+\\.(ttf|otf|ttc)$"

				// The style property specifies whether the glyphs in the font
				// file display as either italic or normal. These values
				// correspond to the FontStyle. You can use these styles in the
				// fontStyle property of a TextStyle object. [Learn
				// more.](https://docs.flutter.dev/cookbook/design/fonts#set-font-weight)
				style?: "normal" | "italic"

				// The weight property specifies the weight of the outlines in the
				// file. These values correspond to the FontWeight and can be
				// used in the fontWeight property of a TextStyle object. You
				// can't use the weight property to override the weight of the
				// font. [Learn
				// more.](https://docs.flutter.dev/cookbook/design/fonts#specify-the-font-weight)
				weight?: (100 | 200 | 300 | 400 | 500 | 600 | 700 | 800 | 900) & int
				...
			}]
			...
		}]

		// Fragment Shaders
		//
		// Shaders, in the form of GLSL files with the .frag extension.
		// The Flutter command-line tool compiles the shader to its
		// appropriate backend format, and generates its necessary
		// runtime metadata. The compiled shader is then included in the
		// application just like an asset. [Learn
		// more](https://docs.flutter.dev/ui/design/graphics/fragment-shaders#adding-shaders-to-an-application)
		shaders?: [...=~"\\.frag$"]
		...
	}

	#dependencies: [string]: #dependency

	#dependency: matchN(1, [#versionConstraint, null, close({
		// The SDK which contains this package
		sdk!:     string
		version?: #versionConstraint
	}), close({
		hosted!: matchN(1, [net.AbsURL, {
			name?: string

			// The package server hosting this package
			url!: net.AbsURL
			...
		}])
		version?: #versionConstraint
	}), close({
		git!: matchN(1, [string, {
			// URI of the repository hosting this package
			url?: string

			// Path of this package relative to the Git repo's root
			path?: string

			// The branch, tag, or anything else Git allows to identify a
			// commit.
			ref?: string
			...
		}])
	}), close({
		path?: string
	})])

	#version: =~"^\\d+\\.\\d+\\.\\d+(?:[+-]\\S+)?$"

	// Version range of the package or SDK to use
	#versionConstraint: matchN(1, ["any" | "", #version, =~"^(?:(?:>=|>|<=|<)\\d+\\.\\d+\\.\\d+(?:[+-]\\S+)?\\s*)+$", =~"^\\^\\d+\\.\\d+\\.\\d+(?:[+-]\\S+)?$"])
	...
}

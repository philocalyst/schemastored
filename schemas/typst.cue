// Typst Package Manifest
//
// Schema for typst.toml package manifest files, used by the Typst
// package manager and universe.
// https://github.com/typst/packages/blob/main/docs/manifest.md.
package mypackage

import (
	"list"
	"net"
)

#Typst: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/typst.json")
	matchIf({
		template!: {
			...
		}
		...
	}, {
		package?: {
			name!:       string
			version!:    string
			entrypoint!: string
			authors!: [...]
			license!:     string
			description!: string
			categories!: [_, ...]
			...
		}
		...
	}, _) & {
		...
	} & close({
		// Contains metadata about the package.
		package!: close({
			// The package's identifier in its namespace.
			// See [Naming
			// rules](https://github.com/typst/packages/blob/main/docs/manifest.md#naming-rules).
			name!: =~"^[a-z\\d]+(-[a-z\\d]+)*$"

			// The package's version as a full major-minor-patch triple
			// (following SemVer, no pre-release or build tags).
			// See [SemVer](https://semver.org/).
			version!: =~"^\\d+\\.\\d+\\.\\d+$"

			// The path to the main Typst file (relative to the package root)
			// that is evaluated when the package is imported.
			entrypoint!: string

			// A list of the package's authors. Each author can provide an
			// email address (<user@example.com>), homepage
			// (<https://example.com>), or GitHub handle (<@typst>) in angle
			// brackets.
			// Required for Typst Universe submission.
			authors?: list.UniqueItems() & [...string] & [_, ...]

			// The package's license. Must contain a valid SPDX 2.3 expression
			// describing one or multiple licenses.
			// See
			// [Licensing](https://github.com/typst/packages/blob/main/docs/licensing.md).
			// Required for Typst Universe submission.
			license?: string

			// A short, clear description of the package (one sentence
			// recommended). Required for Typst Universe submission.
			// See [Writing a good
			// description](https://github.com/typst/packages/blob/main/docs/manifest.md#writing-a-good-description).
			description?: string

			// A link to the package's web presence, where there could be more
			// details, an issue tracker, or something else. Will be linked
			// to from the package list. If there is no dedicated web page
			// for the package, don't link to its repository here. Omit this
			// field and prefer `repository`.
			homepage?: net.AbsURL

			// A link to the repository where this package is developed. Will
			// be linked to from Typst Universe if there is no homepage.
			repository?: net.AbsURL

			// An array of search keywords for the package.
			keywords?: list.UniqueItems() & [...string] & [_, ...]

			// An array with up to three categories from the official list to
			// help users discover the package.
			// See
			// [categories](https://github.com/typst/packages/blob/main/docs/CATEGORIES.md).
			categories?: list.MaxItems(3) & list.UniqueItems() & [..."components" | "visualization" | "model" | "layout" | "text" | "languages" | "scripting" | "integration" | "utility" | "fun" | "book" | "report" | "paper" | "thesis" | "poster" | "flyer" | "presentation" | "cv" | "office"] & [_, ...]

			// An array of disciplines from the official list defining the
			// target audience. Should be empty if generally applicable.
			// See
			// [disciplines](https://github.com/typst/packages/blob/main/docs/DISCIPLINES.md).
			disciplines?: list.UniqueItems() & [..."agriculture" | "anthropology" | "archaeology" | "architecture" | "biology" | "business" | "chemistry" | "communication" | "computer-science" | "design" | "drawing" | "economics" | "education" | "engineering" | "fashion" | "film" | "geography" | "geology" | "history" | "journalism" | "law" | "linguistics" | "literature" | "mathematics" | "medicine" | "music" | "painting" | "philosophy" | "photography" | "physics" | "politics" | "psychology" | "sociology" | "theater" | "theology" | "transportation"]

			// The minimum Typst compiler version required for this package to
			// work (SemVer format). Partial versions like '0' or '0.13' are
			// supported. Pre-release tags are not supported.
			compiler?: =~"^(0|[1-9]\\d*)(\\.(0|[1-9]\\d*)){0,2}$"

			// An array of globs specifying files that should not be part of
			// the published bundle that the compiler downloads when
			// importing the package. To be used for large support files like
			// images or PDF documentation that would otherwise unnecessarily
			// increase the bundle size. Don't exclude the README or the
			// LICENSE.
			exclude?: [...string]
		})

		// If present, declares this package as a template.
		template?: close({
			// The directory within the package (relative to package root)
			// containing files to be copied into the user's new project
			// directory.
			path!: string

			// Path relative to the template 'path' directory pointing to the
			// main file to be compiled after initialization.
			entrypoint!: string

			// Path relative to the package root pointing to a PNG or lossless
			// WebP thumbnail (min 1080px on longer edge, max 3MB) depicting
			// the initialized template.
			thumbnail!: =~"^.*((png)|(webp))$"
		})

		// Namespace for third-party tools to store their own
		// configuration.
		tool?: {
			...
		} & {
			[string]: {
				...
			}
		}
	})
}

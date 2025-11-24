// GitHub automatically generated release notes config
package mypackage

import "strings"

#Github_release_config: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/github-release-config.json")
	changelog?: close({
		exclude?: close({
			// A list of labels that exclude a pull request from appearing in
			// release notes
			labels?: [...strings.MinRunes(1)]

			// A list of user or bot login handles whose pull requests are to
			// be excluded from release notes
			authors?: [...strings.MinRunes(1)]
		})
		categories?: [...{
			// The title of a category of changes in release notes
			title!: strings.MinRunes(1)

			// Labels that qualify a pull request for this category. Use * as
			// a catch-all for pull requests that didn't match any of the
			// previous categories
			labels!: [...strings.MinRunes(1)]
			exclude?: close({
				// A list of labels that exclude a pull request from appearing in
				// this category
				labels?: [...strings.MinRunes(1)]

				// A list of user or bot login handles whose pull requests are to
				// be excluded from this category
				authors?: [...strings.MinRunes(1)]
			})
			...
		}]
	})
	...
}

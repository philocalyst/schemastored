// A Backport config schema
package mypackage

import (
	"strings"
	"list"
)

#Backportrc: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/backportrc.json")
	close({
		// A repo name for the current project
		// https://github.com/sqren/backport/blob/main/docs/config-file-options.md#reponame-required
		repoName!: strings.MinRunes(1)

		// A repo owner for the current project
		// https://github.com/sqren/backport/blob/main/docs/config-file-options.md#repoowner-required
		repoOwner!: strings.MinRunes(1)

		// Target branches for the current project
		// https://github.com/sqren/backport/blob/main/docs/config-file-options.md#targetbranchchoices-required
		targetBranchChoices!: list.UniqueItems() & [...matchN(1, [strings.MinRunes(1), close({
			// A target branch for the current project
			// https://github.com/sqren/backport/blob/main/docs/config-file-options.md#targetbranchchoices-required
			name!: strings.MinRunes(1)

			// Whether to pre-select a target branch for the current project
			// https://github.com/sqren/backport/blob/main/docs/config-file-options.md#targetbranchchoices-required
			checked!: bool
		})])]

		// Identifier for the GitHub project as `{owner}/{repoName}`
		// (deprecated)
		upstream?: string

		// Branches to backport to
		branches?: [...matchN(>=1, [string, {
			name!:    string
			checked!: bool
			...
		}])]

		// Labels that will be added to the pull request
		labels?: [...string]

		// Whether to only show the current user's commits or commits from
		// anyone
		all?: bool
	})
}

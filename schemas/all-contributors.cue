// All Contributors configuration file
//
// The configuration file used by the All Contributors CLI and
// GitHub bot.
// https://allcontributors.org/docs/en/bot/configuration
package mypackage

import (
	"strings"
	"net"
)

#All_contributors: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/base-04.json")
	close({
		// Name of the project
		projectName!: strings.MinRunes(0)

		// Name of the user the project is hosted by
		projectOwner!: strings.MinRunes(0)

		// Type of repository
		repoType?: "github" | "gitlab"

		// Points to the repository hostname
		//
		// Change it if you use a self-hosted repository.
		// Default: https://github.com if repoType is github, and
		// https://gitlab.com if repoType is gitlab
		repoHost?: strings.MinRunes(0)

		// Array of files to update
		files?: [...strings.MinRunes(0)]

		// Size (in px) of the user's avatar
		imageSize?: >=0

		// Auto-commit badge when adding contributors
		commit?: bool

		// Commit convention
		commitConvention?: "angular" | "atom" | "ember" | "eslint" | "jshint" | "gitmoji" | "none"

		// UNDOCUMENTED: Sets Conventional Commits commit type to be used
		// by the all contributors bot. See
		// https://www.conventionalcommits.org.
		commitType?: string

		// Maximum number of columns for the contributors table
		contributorsPerLine?: >=0

		// true: Sort alphabetically. false: Display in order of addition.
		contributorsSortAlphabetically?: bool

		// Your own lodash template to generate the badge
		badgeTemplate?: strings.MinRunes(0)

		// Your own lodash template to generate the contributor
		contributorTemplate?: strings.MinRunes(0)

		// Custom symbols or link templates for contribution types (can
		// override the documented types)
		types?: [string]: {
			// Symbol to use for the contribution type
			symbol?: strings.MinRunes(0)

			// Description of the contribution type
			description?: strings.MinRunes(0)

			// Link to use for the contribution type
			link?: strings.MinRunes(0)
			...
		}

		// Adds a footer with link to usage
		linkToUsage?: bool

		// Makes the CI ignore the commit
		skipCi?: bool

		// List of contributors for this project
		contributors?: [...close({
			// Github username of the contributor
			login!: strings.MinRunes(0)

			// Name of the contributor
			name!: strings.MinRunes(0)

			// URL of the contributor's avatar
			avatar_url!: net.AbsURL & strings.MinRunes(0)

			// URL of the contributor's profile page or website
			profile!: net.AbsURL & strings.MinRunes(0)

			// Array of contributions made by the contributor
			contributions!: [_, ...] & [...matchN(>=1, ["a11y" | "audio" | "blog" | "bug" | "business" | "code" | "content" | "data" | "design" | "doc" | "eventOrganizing" | "example" | "financial" | "fundingFinding" | "ideas" | "infra" | "maintenance" | "mentoring" | "platform" | "plugin" | "projectManagement" | "promotion" | "question" | "research" | "review" | "security" | "talk" | "test" | "tool" | "translation" | "tutorial" | "userTesting" | "video", strings.MinRunes(0)])]
		})]
	})
}

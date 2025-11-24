// GitHub Funding
//
// You can add a sponsor button in your repository to increase the
// visibility of funding options for your open source project.
package mypackage

import (
	"strings"
	"list"
	"net"
)

#Github_funding: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/github-funding.json")
	close({
		// LFX Mentorship (formerly CommunityBridge)
		//
		// Project name on CommunityBridge.
		community_bridge?: strings.MinRunes(1)

		// GitHub Sponsors
		//
		// You can add one organization and up to four sponsored
		// developers.
		github?: matchN(1, [strings.MinRunes(1), list.MaxItems(5) & list.UniqueItems() & [_, ...] & [...strings.MinRunes(1)]])

		// IssueHunt
		//
		// Username on IssueHunt.
		issuehunt?: strings.MinRunes(1)

		// Ko-fi
		//
		// Username on Ko-fi.
		ko_fi?: strings.MinRunes(1)

		// Liberapay
		//
		// Username on Liberapay.
		liberapay?: strings.MinRunes(1)

		// Open Collective
		//
		// Username on Open Collective.
		open_collective?: strings.MinRunes(1)

		// Patreon
		//
		// Username on Patreon.
		patreon?: strings.MinRunes(1)

		// Tidelift
		//
		// Platform and package on Tidelift, following the format
		// `PLATFORM-NAME/PACKAGE-NAME`.
		tidelift?: =~"^(npm|pypi|rubygems|maven|packagist|nuget)/.+$"

		// Polar
		//
		// Username on Polar.
		polar?: strings.MinRunes(1)

		// Buy Me a Coffee
		//
		// Username on Buy Me a Coffee.
		buy_me_a_coffee?: strings.MinRunes(1)

		// thanks.dev
		//
		// Maintainer profile on thanks.dev
		thanks_dev?: =~"^u/gh/.+$"

		// Custom URL or URL's
		//
		// Link or links where funding is accepted on external locations.
		custom?: matchN(1, [net.URL & strings.MinRunes(1), list.MaxItems(4) & list.UniqueItems() & [_, ...] & [...net.URL & strings.MinRunes(1)]])
	})
}

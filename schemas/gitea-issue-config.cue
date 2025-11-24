// Gitea issue template chooser config file schema
package mypackage

import "strings"

#Gitea_issue_config: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/gitea-issue-config.json")
	close({
		// Specify whether forms have to be used or blank issue are
		// allowed
		// https://docs.gitea.com/usage/issue-pull-request-templates#possible-options
		blank_issues_enabled?: bool

		// contact links
		//
		// Contact links
		// https://docs.gitea.com/usage/issue-pull-request-templates#possible-options
		contact_links?: [_, ...] & [...close({
			// The name of your link
			// https://docs.gitea.com/usage/issue-pull-request-templates#contact-link
			name!: strings.MinRunes(1)

			// The URL of your Link
			// https://docs.gitea.com/usage/issue-pull-request-templates#contact-link
			url!: =~"^https?://"

			// A short description of your Link
			// https://docs.gitea.com/usage/issue-pull-request-templates#contact-link
			about!: strings.MinRunes(1)
		})]
	})
}

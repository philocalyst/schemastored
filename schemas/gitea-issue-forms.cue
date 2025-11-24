// GitHub issue forms config file schema
package mypackage

import (
	"strings"
	"list"
)

#Gitea_issue_forms: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/gitea-issue-forms.json")
	close({
		// An issue template name
		// https://docs.gitea.com/next/usage/issue-pull-request-templates#syntax-for-yaml-template
		name!: strings.MinRunes(1)

		// An issue template description
		// https://docs.gitea.com/next/usage/issue-pull-request-templates#syntax-for-yaml-template
		about!: strings.MinRunes(1)

		// An issue template body
		// https://docs.gitea.com/next/usage/issue-pull-request-templates#syntax-for-yaml-template
		body!: [_, ...] & [...#form_item]

		// An issue template assignees
		// https://docs.gitea.com/next/usage/issue-pull-request-templates#syntax-for-yaml-template
		assignees?: matchN(1, [#assignee, list.UniqueItems() & [_, ...] & [...#assignee]])

		// An issue template labels
		// https://docs.gitea.com/next/usage/issue-pull-request-templates#syntax-for-yaml-template
		labels?: list.UniqueItems() & [_, ...] & [...strings.MinRunes(1)]

		// An issue template title
		// https://docs.gitea.com/next/usage/issue-pull-request-templates#syntax-for-yaml-template
		title?: strings.MinRunes(1)
	})

	#assignee: strings.MaxRunes(39) & =~"^[a-zA-Z0-9](-?[a-zA-Z0-9])*$"

	#description: string

	// form item
	//
	// A form item
	// https://docs.gitea.com/next/usage/issue-pull-request-templates#syntax-for-yaml-template
	#form_item: matchN(5, [matchIf({
		type?: "markdown"
		...
	}, close({
		type!: #type

		// markdown attributes
		//
		// Markdown attributes
		// https://docs.gitea.com/next/usage/issue-pull-request-templates#markdown
		attributes!: close({
			// A markdown formatted text
			value!: strings.MinRunes(1)
		})
		visible?: #visible
	}), _) & {
		...
	}, matchIf({
		type?: "textarea"
		...
	}, close({
		type!: #type
		id?:   #id

		// textarea attributes
		//
		// Textarea attributes
		// https://docs.gitea.com/next/usage/issue-pull-request-templates#textarea
		attributes!: close({
			label!:       #label
			description?: #description
			placeholder?: #placeholder
			value?:       #value

			// A textarea syntax highlighting mode
			// All supported languages are mentioned at
			// https://github.com/alecthomas/chroma/?tab=readme-ov-file#supported-languages
			render?: string
		})
		validations?: #validations
		visible?:     #visible
	}), _) & {
		...
	}, matchIf({
		type?: "input"
		...
	}, close({
		type!: #type
		id?:   #id

		// input attributes
		//
		// Input attributes
		// https://docs.gitea.com/next/usage/issue-pull-request-templates#input
		attributes!: close({
			label!:       #label
			description?: #description
			placeholder?: #placeholder
			value?:       #value
		})
		validations?: #input_validations
		visible?:     #visible
	}), _) & {
		...
	}, matchIf({
		type?: "dropdown"
		...
	}, close({
		type!: #type
		id?:   #id

		// dropdown attributes
		//
		// Dropdown attributes
		// https://docs.gitea.com/next/usage/issue-pull-request-templates#dropdown
		attributes!: close({
			label!:       #label
			description?: #description

			// Specify whether allow a multiple choices
			// https://docs.gitea.com/next/usage/issue-pull-request-templates#dropdown
			multiple?: bool

			// Dropdown choices
			// https://docs.gitea.com/next/usage/issue-pull-request-templates#dropdown
			options!: list.UniqueItems() & [_, ...] & [...strings.MinRunes(1)]

			// Index of the default option
			// https://docs.gitea.com/next/usage/issue-pull-request-templates#dropdown
			default?: int
		})
		validations?: #validations
		visible?:     #visible
	}), _) & {
		...
	}, matchIf({
		type?: "checkboxes"
		...
	}, close({
		type!: #type
		id?:   #id

		// checkbox list attributes
		//
		// Checkbox list attributes
		// https://docs.gitea.com/next/usage/issue-pull-request-templates#checkboxes
		attributes!: close({
			label!:       #label
			description?: #description

			// Checkbox list choices
			// https://docs.gitea.com/next/usage/issue-pull-request-templates#checkboxes
			options!: [_, ...] & [...close({
				// A short checkbox list choice description
				// https://docs.gitea.com/next/usage/issue-pull-request-templates#checkboxes
				label!: strings.MinRunes(1)

				// Specify whether a choice is required
				// https://docs.gitea.com/next/usage/issue-pull-request-templates#checkboxes
				required?: bool
				visible?:  #visible
			})]
		})
		visible?: #visible
	}), _) & {
		...
	}]) & {
		type!: #type
		...
	}

	#id: =~"^[a-zA-Z0-9_-]+$"

	// input validation options
	#input_validations: close({
		// Specify whether require a form item
		required?: bool

		// check if input must be a number
		is_number?: bool

		// enforce specific pattern to an input by a regular expression
		regex?: string
	})

	#label: strings.MinRunes(1)

	#placeholder: string

	// A form item type
	// https://docs.gitea.com/next/usage/issue-pull-request-templates#syntax-for-yaml-template
	#type: "checkboxes" | "dropdown" | "input" | "markdown" | "textarea"

	// validation options
	#validations: close({
		// Specify whether require a form item
		required?: bool
	})

	#value: strings.MinRunes(1)

	// visible option if an item should be in form or created issue or
	// both
	#visible: list.MaxItems(2) & [_, ...] & [..."form" | "content"]
}

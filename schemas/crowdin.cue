// Configuration for Crowdin, a crowd-translation platform.
package mypackage

import "net"

#Crowdin: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/crowdin.json")

	// Project ID
	project_id?: string

	// Project ID Environment Variable
	project_id_env?: string

	// API Token
	api_token?: string

	// API Token Environment Variable
	api_token_env?: string

	// Base Path
	base_path?: string

	// Base Path Environment Variable
	base_path_env?: string

	// Base URL
	base_url?: net.AbsURL

	// Base URL Environment Variable
	base_url_env?: string

	// Preserve Hierarchy
	preserve_hierarchy?: bool

	// Commit Message
	commit_message?: string

	// Append Commit Message
	//
	// Replace the default commit message with the one specified in
	// commit_message.
	append_commit_message?: bool

	// Export Languages
	//
	// Specify a list of specific languages to export.
	export_languages?: [...string]

	// Files
	files?: [...{
		// Source
		source?: string

		// Translation
		translation?: string

		// Ignore
		ignore?: [...string]

		// Translation Replace
		translation_replace?: null | bool | number | string | [...] | {
			[string]: string
		}

		// Excluded Target Languages
		excluded_target_languages?: [...string]

		// Scheme
		scheme?: string

		// Destination
		dest?: string

		// Type
		type?: string

		// Update Option
		update_option?: "update_as_unapproved" | "update_without_changes"

		// Translate Content
		//
		// Defines whether to translate texts placed inside the tags.
		translate_content?: >=0 & <=1

		// Translate Attributes
		//
		// Defines whether to translate tags' attributes.
		translate_attributes?: >=0 & <=1

		// Content Segmentation
		//
		// Defines whether to split long texts into smaller text segments.
		content_segmentation?: >=0 & <=1

		// Translatable Elements
		//
		// An array of strings, where each item is the XPaths to DOM
		// element that should be imported.
		translatable_elements?: [...string]

		// Skip Untranslated Strings
		skip_untranslated_strings?: bool

		// Skip Untranslated Files
		skip_untranslated_files?: bool

		// Export Only Approved
		export_only_approved?: bool

		// Escape Quotes
		//
		// Defines whether a single quote should be escaped by another
		// single quote or backslash in exported translations.
		escape_quotes?: >=0 & <=3

		// Escape Special Characters
		//
		// Defines whether any special characters (=, :, ! and #) should
		// be escaped by backslash in exported translations.
		escape_special_characters?: >=0 & <=1

		// First Line Contains Header
		first_line_contains_header?: bool

		// Language Mapping
		languages_mapping?: null | bool | number | string | [...] | {
			two_letters_code?: null | bool | number | string | [...] | {
				[string]: string
			}
			android_code?: null | bool | number | string | [...] | {
				[string]: string
			}
			...
		}

		// Labels
		labels?: [...string]
		...
	}]
	...
}

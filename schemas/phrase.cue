// JSON schema for Phrase configuration files
package mypackage

#Phrase: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/phrase.json")
	null | bool | number | string | [...] | {
		// Root element of the Phrase config
		phrase?: {
			// API URL. Set to https://api.us.app.phrase.com/v2 when using the
			// US datacenter
			host?: string

			// Access Token for authorization. Can be created in the user
			// profile
			access_token?: string
			file_format?:  #file_format
			project_id?:   #project_id
			push?: {
				// Source files that will be uploaded on push
				sources?: [_, ...] & [...{
					// Translation file(s) which should be uploaded. You can either
					// specify a single file or a pattern. The glob pattern will be
					// expanded to all files matching the pattern. Besides '*' and
					// '**', you can use the following placeholders: <locale_name>
					// for the locale name and <locale_code> for the locale code
					file?: string

					// Locale upload parameter
					params?: {
						file_format?: #file_format
						locale_id?:   #locale_id

						// Branch name
						branch?: string

						// List of tags separated by comma to be associated with the new
						// keys contained in the upload
						tags?: string

						// Indicates whether existing translations should be updated with
						// the file content
						update_translations?: bool

						// Existing key descriptions will be updated with the file
						// content. Empty descriptions overwrite existing descriptions
						update_descriptions?: bool

						// Indicates whether the file contains Emoji symbols that should
						// be converted
						convert_emoji?: bool

						// Indicates whether the upload should not create upload tags
						skip_upload_tags?: bool

						// Indicates whether the upload should unverify updated
						// translations
						skip_unverification?: bool

						// Indicates whether only keys affected (created or updated) by
						// the upload should be tagged
						tag_only_affected_keys?: bool

						// If set, translations for the uploaded language will be fetched
						// automatically
						autotranslate?: bool

						// Indicates whether the imported translations should be marked as
						// reviewed
						mark_reviewed?: bool
						file_encoding?: #encoding

						// Prefix all the created keys with the given prefix. This can be
						// used to prevent collisions from multiple different sources
						translation_key_prefix?: string

						// Optional, format specific mapping between locale names and the
						// columns the translations to those locales are contained in
						locale_mapping?: {
							...
						}
						format_options?: #format_options
						...
					}
					...
				}]
				...
			}
			pull?: {
				// List of files that will be downloaded on pull
				targets?: [_, ...] & [...{
					// Translation file which will be downloaded. You can either
					// specify a single file or a pattern. The pattern can contain
					// the following placeholders: <locale_name> for the locale name,
					// <locale_code> for the locale code, and <tag>, which will go
					// through the tag list and create a file for each tag. The
					// placeholders will be replaced with the corresponding values.
					file?:       string
					project_id?: #project_id

					// Locale download parameter
					params?: {
						// Branch name
						branch?:      string
						file_format?: #file_format

						// Limit results to keys tagged with a list of comma separated tag
						// names
						tags?:      string
						locale_id?: #locale_id

						// Indicates whether keys without translations should be included
						// in the output as well
						include_empty_translations?: bool

						// Indicates whether the upload should exclude empty zero forms
						exclude_empty_zero_forms?: bool

						// Include translated keys in the locale file. Use in combination
						// with include_empty_translations to obtain only untranslated
						// keys
						include_translated_keys?: bool

						// Indicates whether [NOTRANSLATE] tags should be kept
						keep_notranslate_tags?: bool

						// Indicates whether unverified translations should be included in
						// the locale file
						include_unverified_translations?: bool

						// Indicates whether Emoji symbols should be converted to actual
						// Emojis
						convert_emoji?: bool
						encoding?:      #encoding

						// Indicates whether the locale file should skip all unverified
						// translations
						skip_unverified_translations?: bool

						// If set to true the last reviewed version of a translation is
						// used. This is only available if the review workflow is enabled
						// for the project
						use_last_reviewed_version?: bool

						// If a key has no translation in the locale being downloaded the
						// translation in the fallback locale will be used. Provide the
						// public ID of the locale that should be used as the fallback.
						// Requires include_empty_translations to be set to true
						fallback_locale_id?: string

						// Custom metadata filters. Provide the name of the metadata field
						// and the value to filter by. Only keys with matching metadata
						// will be included in the download
						custom_metadata_filters?: {
							...
						}

						// Filters keys by prefix. Only keys starting with the given
						// prefix will be included in the download, and the prefix will
						// be removed from the key name in the files
						filter_by_prefix?: string

						// If a key name starts with the given prefix, the prefix will be
						// removed from the key name in the files
						translation_key_prefix?: string
						format_options?:         #format_options
						...
					}
					...
				}]
				...
			}
			...
		}
		...
	}

	// Enforces a specific encoding on the file contents. Valid
	// options are "UTF-8", "UTF-16" and "ISO-8859-1"
	#encoding: string

	// File format name. See the format guide in the documentation for
	// all supported file formats
	#file_format: string

	// Additional options available for specific formats. See our
	// format guide for complete list.
	#format_options: {
		// Column separator character
		column_separator?: string
		...
	}

	// Locale that should be downloaded. Locale ID or locale name are
	// valid options
	#locale_id: string

	// ID of the project
	#project_id: string
}

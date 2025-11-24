// JSON schema for PhraseApp configuration files
package mypackage

#Phraseapp: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/phraseapp.json")
	null | bool | number | string | [...] | {
		// Root element of the PhraseApp config
		phraseapp?: {
			// Default configuration for API endpoints
			defaults?: {
				"keys/list"?: {
					sort?:  string
					order?: string
					...
				}
				...
			}

			// API host URL. Only needs to be changed for OnPremise usage
			host?: string

			// Access Token for authorization. Can be created in the user
			// profile
			access_token?: string
			file_format?:  #file_format
			project_id?:   #project_id
			push?: {
				// Source files that will be uploaded on push
				sources?: [_, ...] & [...{
					// Translation file which will be uploaded
					file?: string

					// Locale upload parameter
					params?: {
						// Branch name
						branch?:      string
						file_format?: #file_format
						locale_id?:   #locale_id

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
						file_encoding?:       #encoding

						// Additional options available for specific formats. See our
						// format guide for complete list
						format_options?: {
							// Column separator character
							column_separator?: string
							...
						}
						...
					}
					...
				}]
				...
			}
			pull?: {
				// List of files that will be downloaded on pull
				targets?: [_, ...] & [...{
					// Translation file which will be downloaded
					file?:       string
					project_id?: #project_id

					// Locale download parameter
					params?: {
						// Branch name
						branch?:      string
						file_format?: #file_format

						// Limit result to keys tagged with the given tag (identified by
						// its name)
						tag?:       string
						locale_id?: #locale_id

						// Indicates whether keys without translations should be included
						// in the output as well
						include_empty_translations?: bool

						// Indicates whether [NOTRANSLATE] tags should be kept
						keep_notranslate_tags?: bool

						// Indicates whether Emoji symbols should be converted to actual
						// Emojis
						convert_emoji?: bool
						encoding?:      #encoding

						// Indicates whether the locale file should skip all unverified
						// translations
						skip_unverified_translations?: bool

						// If a key has no translation in the locale being downloaded the
						// translation in the fallback locale will be used. Provide the
						// public ID of the locale that should be used as the fallback.
						// Requires include_empty_translations to be set to true
						fallback_locale_id?: string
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
	// all supported file formats.
	#file_format: string

	// Locale that should be downloaded. Locale ID or locale name are
	// valid options
	#locale_id: string

	// ID of the project
	#project_id: string
}

// JSON schema for Web Application manifest files with Web Share
// Target and Web Share Target Level 2 extensions
package mypackage

#Web_manifest_share_target: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/web-manifest-share-target.json")
	share_target?: #share_target

	// Describes how the application receives share data.
	#share_target: {
		// The URL for the web share target.
		action!: string

		// The HTTP request method for the web share target.
		method?: "GET" | "POST" | "get" | "post"

		// This member specifies the encoding in the share request.
		enctype?: "application/x-www-form-urlencoded" | "multipart/form-data" | "APPLICATION/X-WWW-FORM-URLENCODED" | "MULTIPART/FORM-DATA"
		params!:  #share_target_params
		...
	}

	// Description of how the application receives files from share
	// requests.
	#share_target_files: {
		// The name of the form field used to share the files.
		name!: string

		// Sequence of accepted MIME types or file extensions can be
		// shared to the application.
		accept!: matchN(1, [=~"^((\\..*)|(.*/.*))$", [...=~"^((\\..*)|(.*/.*))$"]])
		...
	}

	// Specifies what data gets shared in the request.
	#share_target_params: {
		// The name of the query parameter used for the title of the
		// document being shared.
		title?: string

		// The name of the query parameter used for the message body, made
		// of arbitrary text.
		text?: string

		// The name of the query parameter used for the URL string
		// referring to a resource being shared.
		url?: string

		// Description of how the application receives files from share
		// requests.
		files?: matchN(1, [#share_target_files, [...#share_target_files]])
		...
	}
	...
}

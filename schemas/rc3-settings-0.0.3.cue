// rc3 settings
//
// RC settings stored in the users RC_HOME directory
package mypackage

#Rc3_settings_0_0_3: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/rc3-settings-0.0.3.json")
	close({
		// The JSON schema to use for validation
		$schema?: string

		// Whether to save .response files in the same dir as the .request
		// file
		save_responses?: bool

		// Timeout for requests in seconds
		request_timeout_seconds?: int

		// Indentation width for JSON output
		indent?: int

		// Indentation type for JSON output
		indent_type?: "space" | "tab"

		// Whether to send no-cache headers
		headers_send_nocache?: bool

		// Whether to follow redirects
		follow_redirects?: bool

		// Whether to verify SSL certificates
		ca_cert_verification?: bool

		// Path to Python-like CA truststore file
		ca_bundle?: string

		// The current collection
		current_collection?: string

		// The list of collections (each collection should be an absolute
		// path to the collection root directory)
		collections?: [...#collection_ref]
	})

	#collection_ref: close({
		name?:     string
		location?: string
	})
}

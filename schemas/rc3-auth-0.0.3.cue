// rc3 auth
//
// RC auth that can be stored at Collection, Folder, or Request
// levels
package mypackage

#Rc3_auth_0_0_3: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/rc3-auth-0.0.3.json")
	close({
		// The type of authentication
		type?: "none" | "token" | "bearer" | "basic" | "inherit"

		// The HTTP Header name (for token auth type)
		token_header?: string

		// The HTTP Header value (for token auth type)
		token_value?: string

		// The bearer token (for bearer auth type)
		bearer_token?: string

		// The basic auth username
		username?: string

		// The basic auth password
		password?: string
	})
}

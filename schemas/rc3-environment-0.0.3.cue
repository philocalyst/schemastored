// rc3 environment
//
// RC environment for both Global and per Collection environments
package mypackage

#Rc3_environment_0_0_3: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/rc3-environment-0.0.3.json")

	// The JSON schema to use for validation
	$schema?: string
	{[!~"^(\\$schema)$"]: string}
}

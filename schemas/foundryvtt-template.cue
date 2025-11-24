// JSON schema for Foundry VTT template.json files.
package mypackage

#Foundryvtt_template: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/foundryvtt-template.json")
	close({
		Actor?: #entity
		Item?:  #entity
	})

	#entity: {
		// Array of strings defining the entity subtypes defined by the
		// schema.
		types?: [...string]

		// Template schemas that can be reused by entity subtypes.
		templates?: [string]: [string]: _
		{[!~"^(types|templates)$"]: {
			// Array of strings specifying which template schemas to apply to
			// this type.
			templates?: [...string]
			{[!~"^(templates)$"]: _}
		}}
	}
}

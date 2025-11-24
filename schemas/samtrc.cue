package mypackage

#Samtrc: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/samtrc.json")
	close({
		// The name of the configuration file to extend from, used to
		// determine the default rules to apply
		extends!: matchN(>=1, [string, "recommended" | "strict"])

		// Configuration for linter rules for the current project
		rules?: [...matchN(1, [close({
			type!:  "split-model-and-providers"
			level?: #level_type
		}), close({
			type!:                      "naming-conventions"
			level?:                     #level_type
			record?:                    #naming_type
			recordField?:               #naming_type
			enum?:                      #naming_type
			enumValue?:                 #naming_type
			typeAlias?:                 #naming_type
			service?:                   #naming_type
			serviceOperation?:          #naming_type
			serviceOperationParameter?: #naming_type
			provider?:                  #naming_type
			package?:                   #naming_type
			fileName?:                  #naming_type
		})])]
	})

	#level_type: "error" | "warn" | "info" | "off"

	#naming_type: "PascalCase" | "camelCase" | "kebab-case" | "snake_case" | "SCREAMING_SNAKE_CASE"
}

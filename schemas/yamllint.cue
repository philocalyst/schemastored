package mypackage

#Yamllint: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")

	#ignore

	#ignore: null | bool | number | string | [...] | {
		// Ignore
		//
		// Ignore files, so that the linter doesn't process them.
		ignore?: string
		...
	}
}

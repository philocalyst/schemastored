package mypackage

#Any: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/any.json")
	matchN(>=1, [{
		...
	}, [...], string, number, bool, null])
}

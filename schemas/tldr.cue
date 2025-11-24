package mypackage

#Tldr: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/tldr.json")
	close({
		platform?: matchN(1, ["linux", string])
		pagesRepository?:            string
		repository?:                 string
		skipUpdateWhenPageNotFound?: bool
		theme?:                      string
		themes?: [string]: {
			commandName?:        string
			mainDescription?:    string
			exampleDescription?: string
			exampleCode?:        string
			exampleToken?:       string
			...
		}
	})
}

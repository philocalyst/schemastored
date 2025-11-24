// JSON schema for Azure Webjobs collection files
package mypackage

#Webjobs_list: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/webjobs-list.json")

	// A list of Azure Webjobs.
	WebJobs!: [...close({
		filePath?: string
	})]
	...
}

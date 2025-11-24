// Repo-review's settings.
package mypackage

#Partial_repo_review: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/partial-repo-review.json")
	close({
		select?: #checks
		ignore?: matchN(1, [#checks, close({
			{[=~"^[A-Z]+[0-9]*$"]: string}
		})])
	})

	#checks: [...=~"^[A-Z]+[0-9]*$"]
}

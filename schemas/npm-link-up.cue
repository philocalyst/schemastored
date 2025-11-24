// JSON schema for NLU (npm-link-up) library.
package mypackage

#Npm_link_up: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/npm-link-up.json")
	close({
		$schema?:         string
		alwaysReinstall?: bool
		comments?: [...string]
		deps!: [...string]
		ignore?: [...string]
		linkToItself?: bool
		linkable?:     true
		list!: [...string]
		localSettings?: [string]: _
		"npm-link-up"?: bool
		packages!:      #PackagesMap
		searchRoots?: [...string]
	})

	#PackagesMap: [string]: _
}

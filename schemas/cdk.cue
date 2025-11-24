// Schema for AWS CDK context files (cdk.json)
package mypackage

import "strings"

#Cdk: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/cdk.json")
	app?:              strings.MinRunes(1)
	build?:            string
	versionReporting?: bool
	watch?: {
		include?: [...string]
		exclude?: [...string]
		...
	}
	context?: {
		...
	}
	...
}

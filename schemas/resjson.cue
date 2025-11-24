// JSON schema for Windows resource files (.resjson)
package mypackage

import "struct"

#Resjson: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/resjson.json")
	[string]: matchN(>=1, [string, #resource]) & (null | bool | number | string | [...] | struct.MinFields(1))

	#resource: [string]: matchN(>=1, [string, #resource]) & (null | bool | number | string | [...] | struct.MinFields(1))
}

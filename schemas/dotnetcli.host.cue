// JSON schema for .NET CLI template host files
package mypackage

#Dotnetcli_host: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/dotnetcli.host.json")
	symbolInfo?: [string]: #symbolInfo
	usageExamples?: [...string]

	#symbolInfo: null | bool | number | string | [...] | {
		isHidden?: matchN(>=1, [bool, null | bool | number | =~"^(true|false)$" | [...] | {
			...
		}])
		longName?:  string
		shortName?: string
		...
	}
	...
}

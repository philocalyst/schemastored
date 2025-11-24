// Http-mocker configuration.
//
// A tool for mock local requests or proxy remote requests.
package mypackage

#Httpmockrc: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/httpmockrc.json")

	// Root of mock files
	mockFileName!: string

	// Custom request header
	requestHeaders?: {
		...
	}

	// Custom response header
	responseHeaders?: {
		...
	}

	// Parse post body by express.json()
	parseBody?: bool

	// Rules for proxy and mock
	routes!: {
		{[=~"^.*$"]: {
			// Where Mock result file located
			path!: string

			// Whether to ignore this rule, generally used for remote
			// interfaces instead of mock in the local
			ignore?: bool

			// How many milliseconds are delayed to return a request, general
			// used for control the request sequence
			delay?: number

			// Validate params in body by key and typeof value
			validate?: {
				...
			}
			...
		}}
		...
	}
	...
}

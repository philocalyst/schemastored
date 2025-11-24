// JSON schema for license report tool configuration file
package mypackage

#License_report_config: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://json.schemastore.org/license-report-config.json")

	// license report output format
	output?: "json" | "table" | "csv" | "html"

	// HTML output format
	html?: {
		cssFile?: string

		// passed directly to tableify (see:
		// https://github.com/kessler/node-tableify)
		tableify?: {
			...
		}
		...
	}

	// CSV output format
	delimiter?: string

	// CSV output format: escape fields containing delimiter character
	escapeCsvFields?: bool

	// export deps. or deps/dev-/opt-/peer- deps. falsey -> output
	// everything
	only?: {
		...
	}

	// NPM registry URL
	registry?: string

	// package names that will be excluded from the report
	exclude?: [...string]

	// fields participating in the report and their order
	fields?: [..."department" | "relatedTo" | "name" | "licensePeriod" | "material" | "licenseType" | "link" | "remoteVersion" | "installedVersion" | "author"]

	// export deps. or deps/dev-/opt-/peer- deps. falsey -> output
	// everything
	comment?: {
		label?: string
		value?: string
		...
	}
	httpRetryOptions?: {
		delay?:       number
		maxAttempts?: number
		...
	}

	// path to the package.json
	package?: string
	...
}

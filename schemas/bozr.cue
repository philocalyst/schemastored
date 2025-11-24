// Bozr test suite schema definition
package mypackage

import (
	"strings"
	"struct"
)

#Bozr: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/bozr.json")
	[...close({
		// Short name of the test that will be used in reports.
		name?: string

		// Long description of the test.
		description?: string

		// Ignore test due to a reason
		ignore?: strings.MinRunes(10)
		calls!: [...close({
			args?: struct.MinFields(1)
			on!: struct.MinFields(1) & close({
				method!: "GET" | "POST" | "PUT" | "DELETE" | "HEAD" | "OPTIONS" | "PATCH" | "CONNECT" | "TRACE"
				url!:    string
				headers?: struct.MinFields(1) & {
					Accept?:         "application/json" | "application/xml" | "text/xml" | "text/csv"
					"Content-Type"?: "application/json" | "application/xml" | "text/xml" | "text/csv"
					Authorization?:  string
					...
				}
				params?: struct.MinFields(1)
				body?: string | {
					...
				}
				bodyFile?: string
			})
			expect!: struct.MinFields(1) & close({
				statusCode?:     (200 | 201 | 202 | 203 | 204 | 205 | 206 | 207 | 208 | 209 | 226 | 300 | 301 | 302 | 303 | 304 | 305 | 306 | 307 | 308 | 400 | 401 | 402 | 403 | 404 | 405 | 406 | 407 | 408 | 409 | 410 | 411 | 412 | 413 | 414 | 415 | 416 | 417 | 418 | 421 | 422 | 423 | 424 | 426 | 428 | 429 | 431 | 451 | 500 | 501 | 502 | 503 | 504 | 505 | 506 | 507 | 508 | 510 | 511) & int
				contentType?:    string
				headers?:        struct.MinFields(1)
				body?:           struct.MinFields(1)
				exactBody?:      struct.MinFields(1)
				bodyPath?:       struct.MinFields(1)
				bodySchemaFile?: string
				bodySchema?:     string
				bodySchemaURI?:  string
				absent?: [_, ...]
			})
			remember?: struct.MinFields(1) & close({
				bodyPath?: struct.MinFields(1)
				headers?:  struct.MinFields(1)
			})
		})]
	})]
}

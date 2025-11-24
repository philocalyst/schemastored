// JSON schema for host-meta files
package mypackage

import (
	"net"
	"time"
)

#Host_meta: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/host-meta.json")
	subject!: net.AbsURL
	expires?: time.Time
	aliases?: [...string]
	properties?: #property
	links?: [...#link]

	#link: {
		rel?:      string
		type?:     string
		href?:     string
		template?: net.AbsURL
		titles?: {
			default?: string
			{[!~"^(default)$"]: string}
		}
		properties?: #property
		...
	}

	#property: [string]: null | string
	...
}

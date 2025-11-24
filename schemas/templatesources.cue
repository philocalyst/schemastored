// JSON schema for SideWaffle template sources
package mypackage

import "net"

#Templatesources: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/templatesources.json")
	null | bool | number | string | [...] | {
		// Includes information regarding all sources that have been added
		// to SideWaffle.
		sources?: [...{
			// The name of the source.
			Name?: string

			// Indicates whether the source template(s) should be added to
			// Visual Studio.
			Enabled?: bool

			// The location of the source to be added. This can be on a git
			// repository or local file share.
			Location?: net.AbsURL

			// The branch of the source repository containing the template.
			Branch?: string
			...
		}]

		// Used by SideWaffle to determine how often Visual Studio will
		// download and install the templates from its source.
		updateInterval?: "Always" | "OnceADay" | "OnceAWeek" | "OnceAMonth" | "Never"
		...
	}
}

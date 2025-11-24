// evolving resolutive process notation
package mypackage

import (
	"net"
	"time"
)

#Evolving_resolutive_process_notation_1_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://www.schemastore.org/evolving-resolutive-process-notation.json")
	type?: {
		// Standard name
		name!:    string
		version!: #semver
		...
	}
	content?: #contentObject

	// Common object for various reality flashes
	#commonObject: {
		name?:     string
		type?:     #propertyType
		describe?: string
		...
	}

	// Main object for notation
	#contentObject: {
		// Where to gather info. If exists, other properties are ignored
		link?:    null | net.AbsURL
		name?:    string
		version?: #semver

		// Main description
		essence?: {
			// Why we have to create this object
			contradiction?: {
				// Construction of contradiction
				fundamental?: {
					// What we have in reality
					thesis?: string

					// Why reality is not enough
					antithesis?: string
					...
				}

				// Where is the problem and where can we act
				space?: {
					space?: string
					limitations?: [...string]
					actors?: [...string]
					...
				}

				// Limits to make path curved for solving problem
				tradeoff?: [...string]

				// What we have before solving problem
				resources?: [...string]
				...
			}

			// How to solve main problem
			synthesis?: {
				// Common solution for contradiction
				fundamental?: string

				// What we need to realize solution
				resources?: [...string]

				// What else we will get from solution beside problem solving
				advantages?: [...string]
				...
			}

			// How main object was solved
			realization?: {
				// What we have to get from outer space for sustainable
				// functionality
				input?: [...#commonObject]

				// What we produce
				output?: [...#commonObject]

				// Our manipulated objects
				resources?: [...#commonObject]

				// What we produce for main purpose or valuable to outer external
				// world
				value?: [...#commonObject]

				// How it works
				commonDescription?: string
				...
			}
			...
		}

		// Time gap of object activity with authors and source of changing
		timing?: {
			start?:         null | time.Time
			end?:           null | time.Time
			impactPercent?: #percent

			// Who did it
			authors?: [...#person]

			// What is the reason of changing
			source?: [...string]
			...
		}

		// Sub level objects
		content?: [...#contentObject]

		// Old versions of object with only changed properties
		history?: [...#contentObject]
		...
	}

	// Percent value
	#percent: >=0 & <=100

	// Person description
	#person: {
		name?:          string
		impactPercent?: #percent

		// Role in organization
		position?: string
		comment?:  string
		...
	}

	// Type describes possible operations on property
	#propertyType: string

	// Semantic version - major.minor.patch
	#semver: =~"^\\d+\\.\\d+\\.\\d+$"
	...
}

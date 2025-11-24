// LOOBin
//
// LOOBin base class
package mypackage

import "time"

#Loobin_1_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/loobin-1.0.json")
	close({
		// Name
		//
		// Name of the LOOBin
		name!: string

		// Author
		//
		// Author of the LOOBin
		author!: string

		// Short Description
		//
		// A short description of the LOOBin.This will display in the
		// LOOBin card list and the LOOBins website search results.
		short_description!: string

		// Full Description
		//
		// A full description of the LOOBin.This will display on the
		// LOOBin's single page.
		full_description!: string

		// Created
		//
		// Date the LOOBin was created
		created!: time.Format("2006-01-02")

		// Example Use Cases
		//
		// A list of example use cases for the LOOBin
		example_use_cases!: [...#ExampleUseCase]

		// Paths
		//
		// A list of paths to the LOOBin
		paths!: [...string]

		// Detections
		//
		// A list of detections for the LOOBin
		detections!: [...#Detection]

		// Resource
		//
		// A list of useful resources for the LOOBin
		resources?: [...#Resource]

		// Acknowledgements
		//
		// Acknowledgements for the LOOBin
		acknowledgements?: [...string]
	})

	// Detection
	//
	// Detection base class
	#Detection: {
		// Name
		name!: string

		// Url
		url!: string
		...
	}

	// ExampleUseCase
	//
	// Use case base class
	#ExampleUseCase: {
		// Name
		name!: string

		// Description
		description!: string

		// Code
		code?: string

		// Tactics
		tactics?: [..."Reconnaissance" | "Resource Development" | "Initial Access" | "Execution" | "Persistence" | "Privilege Escalation" | "Defense Evasion" | "Credential Access" | "Discovery" | "Lateral Movement" | "Collection" | "Exfiltration" | "Command and Control" | "Impact"]

		// Tags
		tags?: [...string]
		...
	}

	// Resource
	//
	// External reference base class
	#Resource: {
		// Name
		name!: string

		// Url
		url!: string
		...
	}
}

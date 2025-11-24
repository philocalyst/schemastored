// JSON Schema Definitions for Azure Device Update for IoT Hub
// Manifests version 4.0
//
// Shared schema definitions for 'Import Manifest' and 'Update
// Manifest'.
package mypackage

import (
	"list"
	"struct"
	"strings"
)

#Azure_deviceupdate_manifest_definitions_4_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/azure-deviceupdate-manifest-definitions-4.0.json")

	// Update compatibility
	//
	// List of device property sets this update is compatible with.
	#compatibility: list.MaxItems(10) & [...#compatibilityInfo] & [_, ...]

	// Update compatibility info
	//
	// Properties of a device this update is compatible with.
	#compatibilityInfo: struct.MinFields(1) & struct.MaxFields(5) & {
		[string]: strings.MinRunes(1) & strings.MaxRunes(64)
	}

	// Update file
	//
	// Update payload file, e.g. binary, firmware, script, etc. Must
	// be unique within update.
	#file: close({
		filename!: #filename

		// File size
		//
		// File size in number of bytes.
		sizeInBytes!: >=1 & <=2147483648
		hashes!:      #fileHashes
	})

	// File hashes
	//
	// Base64-encoded file hashes with algorithm name as key. At least
	// SHA-256 algorithm must be specified, and additional algorithm
	// may be specified if supported by agent.
	#fileHashes: struct.MaxFields(2) & {
		// SHA-256 hash value
		//
		// Base64-encoded file hash value using SHA-256 algorithm.
		sha256!: string
		{[!~"^(sha256)$"]: string}
	}

	// Update file name
	//
	// Update payload file name.
	#filename: strings.MinRunes(1) & strings.MaxRunes(255)

	// Step handler
	//
	// Identity of handler on device that can execute this step.
	#inlineStepHandler: =~"^\\S+/\\S+:\\d{1,5}$" & strings.MinRunes(5) & strings.MaxRunes(32)

	// Handler properties
	//
	// JSON object that agent will pass to handler as arguments.
	#inlineStepHandlerProperties: {
		...
	}

	// 'Inline' step type
	//
	// Instruction step type that performs code execution.
	#inlineStepType: "inline"

	// 'Reference' step type
	//
	// Instruction step type that installs another update.
	#referenceStepType: "reference"

	// Update identity
	//
	// Unique update identifier.
	#updateId: close({
		// Update provider
		//
		// Entity who is creating or directly responsible for the update.
		// It can be a company name.
		provider!: strings.MinRunes(1) & strings.MaxRunes(64) & =~"^[a-zA-Z0-9.-]+$"

		// Update name
		//
		// Identifier for a class of update. It can be a device class or
		// model name.
		name!: strings.MinRunes(1) & strings.MaxRunes(64) & =~"^[a-zA-Z0-9.-]+$"

		// Update version
		//
		// Two to four part dot separated numerical version numbers. Each
		// part must be a number between 0 and 2147483647 and leading
		// zeroes will be dropped.
		version!: =~"^\\d+(?:\\.\\d+)+$"
	})
	...
}

// Roo Coder Custom Modes
//
// Schema for Roo Coder custom mode configuration files. Roo Coder
// is an AI-powered coding assistant that can be extended with
// custom modes to specialize its behavior for specific tasks.
// See https://docs.roocode.com/features/custom-modes for
// documentation.
package mypackage

import (
	"strings"
	"regexp"
)

#Roomodes: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/roomodes.json")
	close({
		// Array of custom mode definitions
		customModes!: [_, ...] & [...#customMode]
	})

	// Custom Mode
	//
	// Definition of a custom mode in Roo Coder
	#customMode: close({
		// Unique internal identifier for the mode. Must contain only
		// lowercase letters, numbers, and hyphens.
		slug!: =~"^[a-z0-9-]+$" & strings.MinRunes(1) & strings.MaxRunes(50)

		// Display name for the mode in the Roo Coder UI. Can include
		// spaces, capitalization, and emojis.
		name!: strings.MinRunes(1) & strings.MaxRunes(100)

		// Core identity and expertise of the mode. The first sentence
		// becomes the default mode summary.
		roleDefinition!: strings.MinRunes(10)

		// Guidance for when to use this mode. Used by the Orchestrator
		// mode and for mode switching suggestions.
		whenToUse?: string

		// Additional behavioral guidelines for the mode. Supports
		// markdown formatting for structured instructions.
		customInstructions?: string

		// Allowed toolsets and file access permissions for this mode
		groups?: [...#permission]
	})

	// Permission
	//
	// Tool access permission for a custom mode
	#permission: matchN(1, ["read" | "edit" | "browser" | "command" | "mcp", close({
		// Must be 'edit' for path-restricted edit permissions
		type!: "edit"

		// Regex patterns for allowed file paths. If specified, only files
		// matching these patterns can be edited.
		allowedPaths?: [...regexp.Valid]

		// Regex patterns for disallowed file paths. Files matching these
		// patterns cannot be edited even if they match allowedPaths.
		disallowedPaths?: [...regexp.Valid]
	})])
}

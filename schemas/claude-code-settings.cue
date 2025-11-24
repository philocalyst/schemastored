// Configuration file for Claude Code CLI settings
package mypackage

import (
	"strings"
	"list"
)

#Claude_code_settings: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/claude-code-settings.json")

	// The schema for the settings.json file
	$schema?: string

	// Custom script path to generate an auth value
	apiKeyHelper?: strings.MinRunes(1)

	// How long to locally retain chat transcripts (in days)
	cleanupPeriodDays?: int & >=0

	// Environment variables applied to every session
	env?: close({
		{[=~"^[A-Z_][A-Z0-9_]*$"]: string}
	})

	// Include 'co-authored-by Claude' byline in git commits and pull
	// requests
	includeCoAuthoredBy?: bool

	// Deprecated: use env.ANTHROPIC_MODEL and
	// env.ANTHROPIC_SMALL_FAST_MODEL instead. Either "sonnet",
	// "opus", or a specific Claude model ID (see
	// https://docs.anthropic.com/en/docs/about-claude/models/overview)
	model?: string

	// Tool permissions
	permissions?: close({
		// List of allowed tool permission rules
		allow?: list.UniqueItems() & [...#permissionRule]

		// List of ask tool permission rules
		ask?: list.UniqueItems() & [...#permissionRule]

		// List of denied tool permission rules
		deny?: list.UniqueItems() & [...#permissionRule]

		// Default permission mode for tool execution
		defaultMode?: "acceptEdits" | "bypassPermissions" | "default" | "plan"

		// Disable bypass permissions mode
		disableBypassPermissionsMode?: "disable"

		// Paths to additional directories Claude can access beyond the
		// working directory
		additionalDirectories?: list.UniqueItems() & [...strings.MinRunes(1)]
	})

	// Whether to automatically approve all MCP servers in the project
	enableAllProjectMcpServers?: bool

	// List of allowed MCP servers from .mcp.json
	enabledMcpjsonServers?: [...strings.MinRunes(1)]

	// List of denied MCP servers from .mcp.json
	disabledMcpjsonServers?: [...strings.MinRunes(1)]

	// Hooks configuration for executing commands at specific points
	// in Claude Code's lifecycle
	hooks?: close({
		// Hooks that run before tool calls
		PreToolUse?: [...#hookMatcher]

		// Hooks that run after tool completion
		PostToolUse?: [...#hookMatcher]

		// Hooks that trigger on notifications
		Notification?: [...#hookMatcher]

		// Hooks that run when a user submits a prompt
		UserPromptSubmit?: [...#hookMatcher]

		// Hooks that run when agents finish responding
		Stop?: [...#hookMatcher]

		// Hooks that run when subagents finish responding
		SubagentStop?: [...#hookMatcher]

		// Hooks that run before the context is compacted
		PreCompact?: [...#hookMatcher]

		// Hooks that run when a new session starts
		SessionStart?: [...#hookMatcher]

		// Hooks that run when a session ends
		SessionEnd?: [...#hookMatcher]
	})

	// Force a specific login method, and skip the login method
	// selection screen
	forceLoginMethod?: "claudeai" | "console"

	// Disable all hooks
	disableAllHooks?: bool

	// Whether to show tips in the spinner
	spinnerTipsEnabled?: bool

	// Whether extended thinking is always enabled (default: false)
	alwaysThinkingEnabled?: bool

	// Custom status line configuration
	statusLine?: close({
		type!: "command"

		// Shell command to execute to generate the status line
		command!: strings.MinRunes(1)

		// Optional padding for the status line
		padding?: number
	})

	// The output style to use (case-sensitive). Can be 'default',
	// 'Explanatory', 'Learning', or a custom style name.
	outputStyle?: strings.MinRunes(1)

	// Force login with a specific organization UUID
	forceLoginOrgUUID?: strings.MinRunes(1)

	// Command to refresh AWS credentials.
	awsAuthRefresh?: strings.MinRunes(1)

	// Command to export AWS credentials as JSON.
	awsCredentialExport?: strings.MinRunes(1)

	// Hook command configuration
	#hookCommand: close({
		// Type of hook implementation
		type!: "command"

		// Shell command to execute
		command!: strings.MinRunes(1)

		// Optional timeout in seconds for this specific command
		timeout?: >0
	})

	// Hook matcher configuration with multiple hooks
	#hookMatcher: close({
		// Optional pattern to match tool names, case-sensitive (only
		// applicable for PreToolUse and PostToolUse)
		matcher?: string

		// Array of hooks to execute
		hooks!: [...#hookCommand]
	})

	// Tool permission rule
	#permissionRule: string
	...
}

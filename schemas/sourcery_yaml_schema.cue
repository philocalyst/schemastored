// Sourcery YAML Schema
package mypackage

import (
	"net"
	"strings"
)

#Sourcery_yaml_schema: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/sourcery_yaml_schema.json")
	close({
		// Version
		//
		// The schema version of this config file
		version?: string

		// Ignore
		//
		// A list of paths or files which Sourcery will ignore.
		ignore?: [...string]

		// Rule Settings
		rule_settings?: #RuleSettingsConfig

		// Rules
		//
		// A list of custom rules Sourcery will include in its analysis.
		rules?: [...#RuleConfig]

		// Rule Tags
		//
		// Additional rule tags.
		rule_tags?: [string]: [...string]

		// Metrics
		metrics?: #MetricsConfig

		// Github
		github?: #GitHubConfig

		// Clone Detection
		clone_detection?: #CloneDetectionConfig

		// Proxy
		proxy?: #ProxyConfig
	})

	// CloneDetectionConfig
	#CloneDetectionConfig: close({
		// Min Lines
		min_lines?: int

		// Min Duplicates
		min_duplicates?: int

		// Identical Clones Only
		identical_clones_only?: bool
	})

	// GitHubConfig
	#GitHubConfig: close({
		// Labels
		labels?: [...string]

		// Ignore Labels
		ignore_labels?: [...string]

		// Request Review
		request_review?: matchN(>=1, [string, #RequestReview])

		// Sourcery Branch
		sourcery_branch?: string
	})

	// MatchRuleTestConfig
	#MatchRuleTestConfig: close({
		// Match
		match!: string

		// Expect
		expect?: string
	})

	// MetricsConfig
	#MetricsConfig: close({
		// Quality Threshold
		quality_threshold?: number
	})

	// NoMatchRuleTestConfig
	#NoMatchRuleTestConfig: close({
		// No-Match
		"no-match"!: string
	})

	// PathsConfig
	#PathsConfig: close({
		// Include
		include?: [...string]

		// Exclude
		exclude?: [...string]
	})

	// ProxyConfig
	#ProxyConfig: close({
		// Url
		url?: net.AbsURL & strings.MinRunes(1) & strings.MaxRunes(65536)

		// Ssl Certs File
		ssl_certs_file?: string

		// No Ssl Verify
		no_ssl_verify?: bool
	})

	// PythonVersion
	#PythonVersion: {
		// Major
		major!: int

		// Minor
		minor!: int
		...
	}

	// RequestReview
	#RequestReview: close({
		// Origin
		origin?: string

		// Forked
		forked?: string
	})

	// RuleConfig
	#RuleConfig: close({
		// Id
		id!: strings.MaxRunes(88) & =~"^[A-Za-z][A-Za-z0-9-_/:]*$"

		// Description
		description!: string

		// Pattern
		pattern!:  string
		language?: #RuleLanguage

		// Replacement
		replacement?: string

		// Condition
		condition?: string

		// Explanation
		explanation?: string
		paths?:       #PathsConfig

		// Tests
		tests?: [...matchN(>=1, [#MatchRuleTestConfig, #NoMatchRuleTestConfig])]

		// Tags
		tags?: [...strings.MaxRunes(88) & =~"^[A-Za-z][A-Za-z0-9-_/:]*$"]
	})

	// RuleLanguage
	//
	// An enumeration.
	#RuleLanguage: "python" | "java" | "javascript" | "typescript"

	// RuleSettingsConfig
	#RuleSettingsConfig: close({
		// Enable
		enable?: [...string]

		// Disable
		//
		// A list of rule IDs Sourcery will never suggest.
		disable?: [...string]
		rule_types?: [...#RuleType]

		// Python Version
		//
		// A string specifying the lowest Python version your project
		// supports. Sourcery will not suggest refactorings requiring a
		// higher Python version.
		python_version?: matchN(>=1, [string, #PythonVersion])
	})

	// RuleType
	//
	// An enumeration.
	#RuleType: "refactoring" | "suggestion" | "comment" | "hover"
}

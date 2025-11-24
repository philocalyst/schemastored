// JSON schema for Codecov configuration files
//
// Schema for codecov.yml files.
package mypackage

#Codecov: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/codecov")

	// See https://docs.codecov.io/docs/codecov-yaml for details
	codecov?: {
		url?:  string
		slug?: string

		// Team bot. See https://docs.codecov.io/docs/team-bot for details
		bot?:    string
		branch?: string

		// Detecting CI services. See
		// https://docs.codecov.io/docs/detecting-ci-services for
		// details.
		ci?: [...string]
		assume_all_flags?:           bool
		strict_yaml_branch?:         string
		max_report_age?:             bool | int | string
		disable_default_path_fixes?: bool
		require_ci_to_pass?:         bool
		allow_pseudo_compare?:       bool
		archive?: {
			uploads?: bool
			...
		}
		notify?: {
			after_n_builds?: int
			countdown?:      int
			delay?:          int
			wait_for_ci?:    bool
			...
		}
		ui?: {
			hide_density?: bool | [...string]
			hide_complexity?: bool | [...string]
			hide_contextual?: bool
			hide_sunburst?:   bool
			hide_search?:     bool
			...
		}
		...
	}

	// Coverage configuration. See
	// https://docs.codecov.io/docs/coverage-configuration for
	// details.
	coverage?: {
		precision?: int & >=0 & <=5
		round?:     "down" | "up" | "nearest"
		range?:     string

		// Notifications. See https://docs.codecov.io/docs/notifications
		// for details.
		notify?: {
			irc?: {
				url?:        string
				branches?:   string
				threshold?:  string
				message?:    string
				flags?:      string
				base?:       "parent" | "pr" | "auto"
				only_pulls?: bool
				paths?: [...string]
				channel?:           string
				password?:          string
				nickserv_password?: string
				notice?:            bool
				...
			}

			// Slack. See
			// https://docs.codecov.io/docs/notifications#section-slack for
			// details.
			slack?: {
				url?:        string
				branches?:   string
				threshold?:  string
				message?:    string
				flags?:      string
				base?:       "parent" | "pr" | "auto"
				only_pulls?: bool
				paths?: [...string]
				attachments?: #layout
				...
			}

			// Gitter. See
			// https://docs.codecov.io/docs/notifications#section-gitter for
			// details.
			gitter?: {
				url?:        string
				branches?:   string
				threshold?:  string
				message?:    string
				flags?:      string
				base?:       "parent" | "pr" | "auto"
				only_pulls?: bool
				paths?: [...string]
				...
			}

			// Hipchat. See
			// https://docs.codecov.io/docs/notifications#section-hipchat for
			// details.
			hipchat?: {
				url?:        string
				branches?:   string
				threshold?:  string
				message?:    string
				flags?:      string
				base?:       "parent" | "pr" | "auto"
				only_pulls?: bool
				paths?: [...string]
				card?:   bool
				notify?: bool
				...
			}
			webhook?: {
				url?:        string
				branches?:   string
				threshold?:  string
				message?:    string
				flags?:      string
				base?:       "parent" | "pr" | "auto"
				only_pulls?: bool
				paths?: [...string]
				...
			}
			email?: {
				url?:        string
				branches?:   string
				threshold?:  string
				message?:    string
				flags?:      string
				base?:       "parent" | "pr" | "auto"
				only_pulls?: bool
				paths?: [...string]
				layout?: #layout
				"+to"?: [...string]
				...
			}
			...
		}

		// Commit status. See https://docs.codecov.io/docs/commit-status
		// for details.
		status?: bool | close({
			default_rules?: {
				...
			}
			project?: null | bool | number | string | [...] | {
				default?: #default
				{[!~"^(default)$"]: #default}
			}
			patch?: matchN(>=1, [#default, "off", bool])
			changes?: #default
		})
		...
	}

	// Ignoring paths. see https://docs.codecov.io/docs/ignoring-paths
	// for details.
	ignore?: [...string]

	// Fixing paths. See https://docs.codecov.io/docs/fixing-paths for
	// details.
	fixes?: [...string]

	// Flags. See https://docs.codecov.io/docs/flags for details.
	flags?: matchN(1, [[...#flag], {
		[string]: #flag
	}])

	// Pull request comments. See
	// https://docs.codecov.io/docs/pull-request-comments for
	// details.
	comment?: matchN(1, [{
		layout?:          #layout
		require_changes?: bool
		require_base?:    bool
		require_head?:    bool
		branches?: [...string]
		behavior?: "default" | "once" | "new" | "spammy"
		flags?: [...#flag]
		paths?: [...string]
		...
	}, false])

	// GitHub Checks. See https://docs.codecov.com/docs/github-checks
	// for details.
	github_checks?: matchN(>=1, [{
		annotations?: bool
		...
	}, bool, "off"])

	#default: null | bool | number | string | [...] | {
		target?:    number | =~"^(([0-9]+\\.?[0-9]*|\\.[0-9]+)%?|auto)$"
		threshold?: =~"^([0-9]+\\.?[0-9]*|\\.[0-9]+)%?$"
		base?:      string
		flags?: [...]
		paths?: string | [...]
		branches?: [...]
		if_not_found?:                        "failure" | "success"
		informational?:                       bool
		only_pulls?:                          bool
		if_ci_failed?:                        "error" | "success"
		flag_coverage_not_uploaded_behavior?: "include" | "exclude" | "pass"
		...
	}

	#flag: {
		joined?:   bool
		required?: bool
		ignore?: [...string]
		paths?: [...string]
		assume?: bool | [...string]
		...
	}

	#layout: matchN(>=1, [_, "header" | "footer" | "diff" | "file" | "files" | "flag" | "flags" | "reach" | "sunburst" | "uncovered"])

	#notification: {
		url?:        string
		branches?:   string
		threshold?:  string
		message?:    string
		flags?:      string
		base?:       "parent" | "pr" | "auto"
		only_pulls?: bool
		paths?: [...string]
		...
	}
	...
}

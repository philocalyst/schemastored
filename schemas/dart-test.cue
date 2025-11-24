package mypackage

import "net"

#Dart_test: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	#runnerConfiguration

	#: "_testConfigurationInner": matchN(2, [#testConfiguration, null | bool | number | string | [...] | {
		// A preset used in a test configuration can contain test
		// configuration.
		presets?: [string]: #testConfiguration

		// Applies test options when a specific operating system is used
		on_os?: [string]: #testConfiguration
		...
	}])

	// Settings for browsers and Node.js
	#browserAndNodeSettings: close({
		// Extra arguments to the executable
		//
		// The arguments are parsed in the same way as the POSIX shell
		arguments?: string
		executable?: matchN(1, [#executable, close({
			linux?:   #executable
			mac_os?:  #executable
			windows?: #executable
		})])

		// Run the browser in headless mode
		headless?: bool
	})

	// The executable to run. Can be a plain basename, an absolute
	// path or a relative path on Windows.
	#executable: string

	#foldStackFrameOptions: matchN(1, [close({
		except?: [...string]
	}), close({
		only?: [...string]
	})])

	#runnerConfiguration: matchN(2, [#testConfiguration, null | bool | number | string | [...] | {
		include?: net.AbsURL
		paths?: [...string]

		// Filename pattern that the test runner uses to find test files
		// in directories.
		filename?: string

		// Only run tests whose names match the given regular expressions
		// A test's name must match all regular expressions in names in
		// order to be run.
		names?: [...string]

		// This field causes the runner to only run tests whose names
		// contain the given strings. A test's name must contain all
		// strings in order to be run.
		plain_names?: [...string]

		// This field causes the runner to only run tests whose tags match
		// the given boolean selector.
		include_tags?: string

		// This field causes the runner to only run tests whose tags match
		// the given boolean selector. This takes precedence over
		// include_tags
		exclude_tags?: string

		// The platforms on which tests should be run.
		platforms?: [...string]

		// The default number of test suites to run in parallel. This
		// defaults to approximately half the number of processors on the
		// current machine. Setting it to 1 will disable concurrency
		concurrency?: int

		// Indicates that the test runner should pause for debugging after
		// each test suite is loaded but before its tests are executed.
		// This disables concurrency and timeouts.
		pause_after_load?: bool

		// Run tests even if they're marked as skipped.
		run_skipped?: bool

		// This field indicates the default reporter to use.
		reporter?: string

		// Specifies additional reporters that will write their output to
		// a file rather than stdout
		file_reporters?: [string]: string
		fold_stack_frames?: #foldStackFrameOptions

		// This field specifies the path of the HTML template to be used
		// for tests run in an HTML environment.
		custom_html_template_path?: string
		presets?: [string]: #runnerConfiguration

		// Commonly used in a preset, it can be used to enable present
		// inheritance by adding the configuration from another preset.
		add_presets?: [...string]

		// Applies test or runner options when a specific operating system
		// is used
		on_os?: [string]: #runnerConfiguration
		override_platforms?: [string]: {
			settings?: #browserAndNodeSettings
			...
		}
		define_platforms?: [string]: {
			name?:     string
			extends?:  string
			settings?: #browserAndNodeSettings
			...
		}
		...
	}])

	#skip: matchN(1, [bool, string])

	#testConfiguration: {
		timeout?: #timeout

		// Remove internal stack frames
		//
		// This field controls whether or not traces caused by errors are
		// trimmed to remove internal stack frames. This includes frames
		// from the Dart core libraries, the stack_trace package, and the
		// test package itself.
		verbose_trace?: bool

		// Whether stack traces are chained
		//
		// Disabling stack trace chaining will improve performance for
		// heavily async code at the cost of debuggability.
		chain_stack_traces?: bool

		// Convert JS traces to Dart traces
		//
		// Whether or not stack traces caused by errors while running Dart
		// compiled to JS are converted back to Dart style.
		js_trace?: bool
		skip?:     #skip

		// This field controls how many times a test is retried upon
		// failure.
		retry?:   number
		test_on?: string
		tags?: [string]: #."_testConfigurationInner"

		// Adds additional tags. This is usually used in a tag definition
		// to enable tag inheritance.
		add_tags?: [...string]
		on_platform?: [string]: #."_testConfigurationInner"
		...
	}

	#timeout: matchN(1, ["none", =~"^(?:[^a-df-zA-DF-Z\\s]+(?:[umUM][sS]|[dhmsDHMS])\\s?)+$", =~"^[^a-df-zA-DF-Z\\s]+[xX]$"])
}

// JSON schema for pytest configuration options under
// `[tool.pytest]` in `pyproject.toml`.
package mypackage

#Partial_pytest: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/partial-pytest.json")
	close({
		// Bridge Configuration Options for `pytest.ini` File
		//
		// The `ini_options` table is used as a bridge between the
		// existing `pytest.ini` configuration system and future
		// configuration formats. `pytest.ini` takes precedence over
		// `[tool.pytest.ini_options]` in `pyproject.toml`.
		ini_options?: matchN(2, [#IniOptions, #IniOptionsAsyncio])
	})

	#AsyncioScope: "function" | "class" | "module" | "package" | "session"

	#IniOptions: {
		// Extra command line options to be added by default.
		addopts?: matchN(1, [[...string], string])

		// Sets directory for cache plugin. Can include environment
		// variables.
		cache_dir?: string

		// Controls whether pytest attempts to identify namespace
		// packages.
		consider_namespace_packages?: bool

		// Sets console output style during test execution.
		console_output_style?: "classic" | "progress" | "progress-even-when-capture-no" | "count"

		// Sets default encoding for doctest files.
		doctest_encoding?: string

		// Specifies doctest flag names from the `doctest` module.
		doctest_optionflags?: matchN(1, [[...string], string])

		// Defines behavior for empty parameter sets in parameterization.
		empty_parameter_set_mark?: "skip" | "xfail" | "fail_at_collect"

		// Sets timeout in seconds for dumping the traceback of all
		// threads if a test takes too long.
		faulthandler_timeout?: int

		// Sets action to take for matching warnings. Each item is a
		// warning specification string.
		filterwarnings?: matchN(1, [[...string], string])

		// Sets how to record test durations in JUnit XML report.
		junit_duration_report?: "total" | "call"

		// Sets format of generated JUnit XML files.
		junit_family?: "xunit1" | "xunit2"

		// Controls whether captured output is written to JUnit XML file.
		junit_logging?: "no" | "log" | "system-out" | "system-err" | "out-err" | "all"

		// If `junit_logging` is not 'no', controls whether to include
		// output of passing tests.
		junit_log_passing_tests?: bool

		// Sets name of root test suite in JUnit XML report.
		junit_suite_name?: string

		// Allows selective auto-indentation of multiline log messages.
		// Can be true, false, positive integer, 'On', or 'Off'.
		log_auto_indent?: matchN(1, [bool, int & >=0, "On" | "Off"])

		// Enables log display during test run (live logging).
		log_cli?: bool

		// Sets date format for live logging using `time.strftime()`
		// format.
		log_cli_date_format?: string

		// Sets message format for live logging using `logging` format.
		log_cli_format?: string
		log_cli_level?:  #LogLevel

		// Sets date format for captured logging using `time.strftime()`
		// format.
		log_date_format?: string

		// Sets file path to write log messages to.
		log_file?: string

		// Sets date format for log file using `time.strftime()` format.
		log_file_date_format?: string

		// Sets message format for log file using `logging` format.
		log_file_format?: string
		log_file_level?:  #LogLevel

		// Sets message format for captured logging using `logging`
		// format.
		log_format?: string
		log_level?:  #LogLevel

		// Allows registering additional markers for test functions.
		markers?: matchN(1, [[...string], string])

		// Specifies minimum required pytest version.
		minversion?: string

		// Sets base name patterns for directories to be skipped during
		// test discovery. Uses fnmatch-style matching. Replaces default
		// patterns.
		norecursedirs?: matchN(1, [[...string], string])

		// Specifies name prefixes or glob patterns for identifying test
		// classes.
		python_classes?: matchN(1, [[...string], string])

		// Specifies glob patterns for identifying Python test module
		// files.
		python_files?: matchN(1, [[...string], string])

		// Specifies name prefixes or glob patterns for identifying test
		// functions and methods.
		python_functions?: matchN(1, [[...string], string])

		// Sets list of directories to be added to the Python search path.
		// Paths are relative to root directory.
		pythonpath?: matchN(1, [[...string], string])

		// Space-separated list of plugins required to run pytest. Can
		// include version specifiers.
		required_plugins?: matchN(1, [[...string], string])

		// Sets directories to search for tests when no specific paths are
		// given on the command line. Paths are relative to root
		// directory. Shell-style wildcards can be used.
		testpaths?: matchN(1, [[...string], string])

		// Number of sessions to retain `tmp_path` directories for.
		tmp_path_retention_count?: int

		// Controls which `tmp_path` directories to retain based on test
		// outcome.
		tmp_path_retention_policy?: "all" | "failed" | "none"

		// List of fixtures that will be applied to all test functions.
		usefixtures?: matchN(1, [[...string], string])

		// Sets verbosity specific to assertion-related output. Can be
		// integer or 'auto'.
		verbosity_assertions?: matchN(1, [int & >=0, "auto"])

		// Sets verbosity specific to test case execution output. Can be
		// integer or 'auto'.
		verbosity_test_cases?: matchN(1, [int & >=0, "auto"])

		// If true, test suite will fail if a test marked with
		// `@pytest.mark.xfail` unexpectedly passes.
		xfail_strict?: bool
		...
	}

	// Configuration options for pytest-asyncio.
	// https://pytest-asyncio.readthedocs.io/en/latest/reference/configuration.html
	#IniOptionsAsyncio: {
		asyncio_default_fixture_loop_scope?: #AsyncioScope
		asyncio_default_test_loop_scope?:    #AsyncioScope

		// Sets the asyncio mode for pytest-asyncio.
		asyncio_mode?: matchN(1, ["auto", "strict"])
		...
	}

	// A minimum log level. Can be level name or integer value.
	#LogLevel: matchN(1, [int & >=0, "CRITICAL" | "ERROR" | "WARNING" | "INFO" | "DEBUG" | "NOTSET", "FATAL" | "WARN"])
}

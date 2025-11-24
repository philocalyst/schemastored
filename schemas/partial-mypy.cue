package mypackage

import "struct"

#Partial_mypy: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/partial-mypy.json")
	close({
		// Specifies the paths to use, after trying the paths from
		// `MYPYPATH` environment variable. Useful if you'd like to keep
		// stubs in your repo, along with the config file. Multiple paths
		// are always separated with a `:` or `,` regardless of the
		// platform. User home directory and environment variables will
		// be expanded.
		mypy_path?: matchN(1, [string, [...string]])

		// A comma-separated list of paths which should be checked by mypy
		// if none are given on the command line. Supports recursive file
		// globbing using `glob`, where `*` (e.g. `*.py`) matches files
		// in the current directory and `**/` (e.g. `**/*.py`) matches
		// files in any directories below the current one. User home
		// directory and environment variables will be expanded.
		files?: matchN(1, [string, [...string]])

		// A comma-separated list of packages which should be checked by
		// mypy if none are given on the command line. Mypy WILL NOT
		// recursively type check any submodules of the provided module.
		modules?: matchN(1, [string, [...string]])

		// A comma-separated list of packages which should be checked by
		// mypy if none are given on the command line. Mypy WILL
		// recursively type check any submodules of the provided package.
		// This flag is identical to `modules` apart from this behavior.
		packages?: matchN(1, [string, [...string]])

		// A regular expression that matches file names, directory names
		// and paths which mypy should ignore while recursively
		// discovering files to check. Use forward slashes (`/`) as
		// directory separators on all platforms.
		exclude?: matchN(1, [string, [...string]])

		// This flag will add everything that matches `.gitignore` file(s)
		// to `exclude`
		// (https://mypy.readthedocs.io/en/stable/config_file.html#confval-exclude).
		// This option may only be set in the global section (`[mypy]`).
		exclude_gitignore?: bool

		// Enables PEP 420 style namespace packages. See the corresponding
		// flag `--no-namespace-packages`
		// (https://mypy.readthedocs.io/en/stable/command_line.html#cmdoption-mypy-no-namespace-packages)
		// for more information.
		namespace_packages?: bool

		// This flag tells mypy that top-level packages will be based in
		// either the current directory, or a member of the `MYPYPATH`
		// environment variable or `mypy_path` config option. This option
		// is only useful in the absence of `__init__.py`. See Mapping
		// file paths to modules
		// (https://mypy.readthedocs.io/en/stable/running_mypy.html#mapping-paths-to-modules)
		// for details.
		explicit_package_bases?: bool

		// Suppresses error messages about imports that cannot be
		// resolved.
		ignore_missing_imports?: _#defs."/properties/ignore_missing_imports"

		// Makes mypy analyze imports from installed packages even if
		// missing a py.typed marker or stubs.
		follow_untyped_imports?: _#defs."/properties/follow_untyped_imports"

		// Directs what to do with imports when the imported module is
		// found as a `.py` file and not part of the files, modules and
		// packages provided on the command line.
		follow_imports?: _#defs."/properties/follow_imports"

		// Determines whether to respect the `follow_imports` setting even
		// for stub (`.pyi`) files.
		follow_imports_for_stubs?: _#defs."/properties/follow_imports_for_stubs"

		// Specifies the path to the Python executable to inspect to
		// collect a list of available PEP 561 packages
		// (https://mypy.readthedocs.io/en/stable/installed_packages.html#installed-packages).
		// User home directory and environment variables will be
		// expanded. Defaults to the executable used to run mypy.
		python_executable?: string

		// Disables using type information in installed packages (see PEP
		// 561). This will also disable searching for a usable Python
		// executable. This acts the same as :option:`--no-site-packages
		// <mypy --no-site-packages>` command line flag.
		no_site_packages?: _#defs."/properties/no_site_packages"

		// Enables reporting error messages generated within installed
		// packages (see PEP 561 for more details on distributing type
		// information). Those error messages are suppressed by default,
		// since you are usually not able to control errors in 3rd party
		// code.
		no_silence_site_packages?: bool

		// Specifies the Python version used to parse and check the target
		// program. The string should be in the format `MAJOR.MINOR` (for
		// example, `2.7`). The default is the version of the Python
		// interpreter used to run mypy.
		python_version?: string

		// Specifies the OS platform for the target program, for example
		// `darwin` or `win32` (meaning OS X or Windows, respectively).
		// The default is the current platform as revealed by Python's
		// `sys.platform` variable.
		platform?: string

		// Specifies a list of variables that mypy will treat as
		// compile-time constants that are always true.
		always_true?: _#defs."/properties/always_true"

		// Specifies a list of variables that mypy will treat as
		// compile-time constants that are always false.
		always_false?: _#defs."/properties/always_false"

		// Disallows usage of types that come from unfollowed imports
		// (anything imported from an unfollowed import is automatically
		// given a type of `Any`).
		disallow_any_unimported?: _#defs."/properties/disallow_any_unimported"

		// Disallows all expressions in the module that have type `Any`.
		disallow_any_expr?: _#defs."/properties/disallow_any_expr"

		// Disallows functions that have `Any` in their signature after
		// decorator transformation.
		disallow_any_decorated?: _#defs."/properties/disallow_any_decorated"

		// Disallows explicit `Any` in type positions such as type
		// annotations and generic type parameters.
		disallow_any_explicit?: _#defs."/properties/disallow_any_explicit"

		// Disallows usage of generic types that do not specify explicit
		// type parameters.
		disallow_any_generics?: _#defs."/properties/disallow_any_generics"

		// Disallows subclassing a value of type `Any`.
		disallow_subclassing_any?: _#defs."/properties/disallow_subclassing_any"

		// Disallows calling functions without type annotations from
		// functions with type annotations. Note that when used in
		// per-module options, it enables/disables this check INSIDE the
		// module(s) specified, not for functions that come from that
		// module(s).
		disallow_untyped_calls?: _#defs."/properties/disallow_untyped_calls"

		// Selectively excludes functions and methods defined in specific
		// packages, modules, and classes from action of
		// `disallow_untyped_calls`. This also applies to all submodules
		// of packages (i.e. everything inside a given prefix). Note,
		// this option does not support per-file configuration, the
		// exclusions list is defined globally for all your code.
		untyped_calls_exclude?: _#defs."/properties/untyped_calls_exclude"

		// Disallows defining functions without type annotations or with
		// incomplete type annotations (a superset of
		// `disallow_incomplete_defs`).
		disallow_untyped_defs?: _#defs."/properties/disallow_untyped_defs"

		// Disallows defining functions with incomplete type annotations,
		// while still allowing entirely unannotated definitions.
		disallow_incomplete_defs?: _#defs."/properties/disallow_incomplete_defs"

		// Type-checks the interior of functions without type annotations.
		check_untyped_defs?: _#defs."/properties/check_untyped_defs"

		// Reports an error whenever a function with type annotations is
		// decorated with a decorator without annotations.
		disallow_untyped_decorators?: _#defs."/properties/disallow_untyped_decorators"

		// Causes mypy to treat arguments with a `None` default value as
		// having an implicit `typing.Optional` type.
		implicit_optional?: _#defs."/properties/implicit_optional"

		// Inverse of implicit_optional.
		no_implicit_optional?: _#defs."/properties/no_implicit_optional"

		// By default, imported values to a module are treated as exported
		// and mypy allows other modules to import them. This flag
		// changes the behavior to not re-export unless the item is
		// imported using from-as or is included in `__all__`. Note this
		// is always treated as enabled for stub files.
		no_implicit_reexport?: _#defs."/properties/no_implicit_reexport"

		// Disable treating `bytearray` and `memoryview` as subtypes of
		// `bytes`. This will be enabled by default in mypy 2.0.
		strict_bytes?: _#defs."/properties/strict_bytes"

		// Enables or disables strict `Optional` checks. If `False`, mypy
		// treats `None` as compatible with every type.
		strict_optional?: _#defs."/properties/strict_optional"

		// Warns about casting an expression to its inferred type.
		warn_redundant_casts?: bool

		// Warns about unneeded `# type: ignore` comments.
		warn_unused_ignores?: _#defs."/properties/warn_unused_ignores"

		// Shows errors for missing return statements on some execution
		// paths.
		warn_no_return?: _#defs."/properties/warn_no_return"

		// Shows a warning when returning a value with type `Any` from a
		// function declared with a non-`Any` return type.
		warn_return_any?: _#defs."/properties/warn_return_any"

		// Shows a warning when encountering any code inferred to be
		// unreachable or redundant after performing type analysis.
		warn_unreachable?: _#defs."/properties/warn_unreachable"

		// Ignores all non-fatal errors.
		ignore_errors?: _#defs."/properties/ignore_errors"

		// Causes mypy to suppress errors caused by not being able to
		// fully infer the types of global and class variables.
		allow_untyped_globals?: _#defs."/properties/allow_untyped_globals"

		// By default, mypy won't allow a variable to be redefined with an
		// unrelated type. This experimental flag enables the
		// redefinition of unannotated variables with an arbitrary type.
		// You will also need to enable `local_partial_types`
		// (https://mypy.readthedocs.io/en/stable/config_file.html#confval-local_partial_types).
		allow_redefinition_new?: _#defs."/properties/allow_redefinition_new"

		// Allows variables to be redefined with an arbitrary type, as
		// long as the redefinition is in the same block and nesting
		// level as the original definition.
		allow_redefinition?: _#defs."/properties/allow_redefinition"

		// Disallows inferring variable type for `None` from two
		// assignments in different scopes. This is always implicitly
		// enabled when using the mypy daemon
		// (https://mypy.readthedocs.io/en/stable/mypy_daemon.html).
		local_partial_types?: _#defs."/properties/local_partial_types"

		// Allows disabling one or multiple error codes globally.
		disable_error_code?: _#defs."/properties/disable_error_code"

		// Allows enabling one or multiple error codes globally.
		enable_error_code?: _#defs."/properties/enable_error_code"

		// By default, imported values to a module are treated as exported
		// and mypy allows other modules to import them. When false, mypy
		// will not re-export unless the item is imported using from-as
		// or is included in `__all__`. Note that mypy treats stub files
		// as if this is always disabled.
		implicit_reexport?: _#defs."/properties/implicit_reexport"

		// Make arguments prepended via `Concatenate` be truly
		// positional-only.
		strict_concatenate?: _#defs."/properties/strict_concatenate"

		// Enable additional checks that are technically correct but
		// impractical.
		extra_checks?: _#defs."/properties/extra_checks"

		// Prohibit equality checks, identity checks, and container checks
		// between non-overlapping types.
		strict_equality?: _#defs."/properties/strict_equality"

		// Enable all optional error checking flags. You can see the list
		// of flags enabled by strict mode in the full `mypy --help`
		// output. The exact list of flags enabled by `strict` may change
		// over time.
		strict?: _#defs."/properties/strict"

		// Prefixes each error with the relevant context.
		show_error_context?: _#defs."/properties/show_error_context"

		// Shows column numbers in error messages.
		show_column_numbers?: _#defs."/properties/show_column_numbers"

		// Hides error codes
		// (https://mypy.readthedocs.io/en/stable/error_codes.html#error-codes)
		// in error messages.
		hide_error_codes?: _#defs."/properties/hide_error_codes"

		// Use visually nicer output in error messages: use soft word
		// wrap, show source code snippets, and show error location
		// markers.
		pretty?: _#defs."/properties/pretty"

		// Shows error messages with color enabled.
		color_output?: _#defs."/properties/color_output"

		// Shows a short summary line after error messages.
		error_summary?: _#defs."/properties/error_summary"

		// Show absolute paths to files.
		show_absolute_path?: _#defs."/properties/show_absolute_path"

		// Always use `List` instead of `list` in error messages, even on
		// Python 3.9+.
		force_uppercase_builtins?: _#defs."/properties/force_uppercase_builtins"

		// Always use `Union[]` and `Optional[]` for union types in error
		// messages (instead of the `|` operator), even on Python 3.10+.
		force_union_syntax?: _#defs."/properties/force_union_syntax"

		// Enables incremental mode
		// (https://mypy.readthedocs.io/en/stable/command_line.html#incremental).
		incremental?: _#defs."/properties/incremental"

		// Specifies the location where mypy stores incremental cache
		// info. User home directory and environment variables will be
		// expanded. This setting will be overridden by the
		// `MYPY_CACHE_DIR` environment variable.
		cache_dir?: _#defs."/properties/cache_dir"

		// Use an SQLite database to store the cache.
		sqlite_cache?: _#defs."/properties/sqlite_cache"

		// Include fine-grained dependency information in the cache for
		// the mypy daemon
		// (https://mypy.readthedocs.io/en/stable/mypy_daemon.html).
		cache_fine_grained?: _#defs."/properties/cache_fine_grained"

		// Makes mypy use incremental cache data even if it was generated
		// by a different version of mypy. (By default, mypy will perform
		// a version check and regenerate the cache if it was written by
		// older versions of mypy.)
		skip_version_check?: _#defs."/properties/skip_version_check"

		// Skip cache internal consistency checks based on mtime.
		skip_cache_mtime_checks?: _#defs."/properties/skip_cache_mtime_checks"

		// A comma-separated list of mypy plugins.
		plugins?: _#defs."/properties/plugins"

		// Invokes `pdb` (https://docs.python.org/3/library/pdb.html) on
		// fatal error.
		pdb?: _#defs."/properties/pdb"

		// Shows traceback on fatal error.
		show_traceback?: _#defs."/properties/show_traceback"

		// Raise exception on fatal error.
		raise_exceptions?: _#defs."/properties/raise_exceptions"

		// Specifies a custom module to use as a substitute for the
		// `typing` module.
		custom_typing_module?: _#defs."/properties/custom_typing_module"

		// This specifies the directory where mypy looks for standard
		// library typeshed stubs, instead of the typeshed that ships
		// with mypy. This is primarily intended to make it easier to
		// test typeshed changes before submitting them upstream, but
		// also allows you to use a forked version of typeshed.
		custom_typeshed_dir?: _#defs."/properties/custom_typeshed_dir"

		// Warns about missing type annotations in typeshed. This is only
		// relevant in combination with `disallow_untyped_defs` or
		// `disallow_incomplete_defs`.
		warn_incomplete_stub?: _#defs."/properties/warn_incomplete_stub"

		// Causes mypy to generate a text file report documenting how many
		// expressions of type `Any` are present within your codebase.
		any_exprs_report?: _#defs."/properties/any_exprs_report"

		// Causes mypy to generate a Cobertura XML type checking coverage
		// report.
		cobertura_xml_report?: _#defs."/properties/cobertura_xml_report"

		// Causes mypy to generate a text file report documenting the
		// functions and lines that are typed and untyped within your
		// codebase.
		linecount_report?: _#defs."/properties/linecount_report"

		// Causes mypy to generate a JSON file that maps each source
		// file's absolute filename to a list of line numbers that belong
		// to typed functions in that file.
		linecoverage_report?: _#defs."/properties/linecoverage_report"

		// Causes mypy to generate a flat text file report with per-module
		// statistics of how many lines are typechecked etc.
		lineprecision_report?: _#defs."/properties/lineprecision_report"

		// Causes mypy to generate an XML type checking coverage report.
		xml_report?: _#defs."/properties/xml_report"

		// Causes mypy to generate a JUnit XML test result document with
		// type checking results. This can make it easier to integrate
		// mypy with continuous integration (CI) tools.
		junit_xml?: _#defs."/properties/junit_xml"

		// Makes script `x` become module `x` instead of `__main__`. This
		// is useful when checking multiple scripts in a single run.
		scripts_are_modules?: _#defs."/properties/scripts_are_modules"

		// Warns about per-module sections in the config file that do not
		// match any files processed when invoking mypy. (This requires
		// turning off incremental mode using `incremental = False`.)
		warn_unused_configs?: _#defs."/properties/warn_unused_configs"

		// Controls how much debug output will be generated. Higher
		// numbers are more verbose.
		verbosity?: _#defs."/properties/verbosity"

		// DEPRECATED and UNDOCUMENTED: Now defaults to true, use
		// `hide_error_codes` if you need to disable error codes instead.
		show_error_codes?: bool

		// UNDOCUMENTED: show links for error codes.
		show_error_code_links?: _#defs."/properties/show_error_code_links"

		// UNDOCUMENTED. Disables automatic promotion of `bytearray` to
		// `bytes` type. Is set to `true` in strict mode.
		disable_bytearray_promotion?: bool

		// UNDOCUMENTED. Disables automatic promotion of `memoryview` to
		// `bytes` type. Is set to `true` in strict mode.
		disable_memoryview_promotion?: bool

		// Enable a preview of incomplete features that are not yet
		// enabled by default by the current version of mypy. Note that
		// it is not guaranteed that all features will be ultimately
		// enabled by default.
		enable_incomplete_feature?: matchN(1, [string, [...string]])
		overrides?: [...struct.MinFields(2) & close({
			module!: matchN(1, [string, [...string] & [_, ...]])
			ignore_missing_imports?:      _#defs."/properties/ignore_missing_imports"
			follow_untyped_imports?:      _#defs."/properties/follow_untyped_imports"
			follow_imports?:              _#defs."/properties/follow_imports"
			follow_imports_for_stubs?:    _#defs."/properties/follow_imports_for_stubs"
			no_site_packages?:            _#defs."/properties/no_site_packages"
			always_true?:                 _#defs."/properties/always_true"
			always_false?:                _#defs."/properties/always_false"
			disallow_any_unimported?:     _#defs."/properties/disallow_any_unimported"
			disallow_any_expr?:           _#defs."/properties/disallow_any_expr"
			disallow_any_decorated?:      _#defs."/properties/disallow_any_decorated"
			disallow_any_explicit?:       _#defs."/properties/disallow_any_explicit"
			disallow_any_generics?:       _#defs."/properties/disallow_any_generics"
			disallow_subclassing_any?:    _#defs."/properties/disallow_subclassing_any"
			disallow_untyped_calls?:      _#defs."/properties/disallow_untyped_calls"
			untyped_calls_exclude?:       _#defs."/properties/untyped_calls_exclude"
			disallow_untyped_defs?:       _#defs."/properties/disallow_untyped_defs"
			disallow_incomplete_defs?:    _#defs."/properties/disallow_incomplete_defs"
			check_untyped_defs?:          _#defs."/properties/check_untyped_defs"
			disallow_untyped_decorators?: _#defs."/properties/disallow_untyped_decorators"
			implicit_optional?:           _#defs."/properties/implicit_optional"
			no_implicit_optional?:        _#defs."/properties/no_implicit_optional"
			no_implicit_reexport?:        _#defs."/properties/no_implicit_reexport"
			strict_optional?:             _#defs."/properties/strict_optional"
			warn_unused_ignores?:         _#defs."/properties/warn_unused_ignores"
			warn_no_return?:              _#defs."/properties/warn_no_return"
			warn_return_any?:             _#defs."/properties/warn_return_any"
			warn_unreachable?:            _#defs."/properties/warn_unreachable"
			ignore_errors?:               _#defs."/properties/ignore_errors"
			allow_untyped_globals?:       _#defs."/properties/allow_untyped_globals"
			allow_redefinition_new?:      _#defs."/properties/allow_redefinition_new"
			allow_redefinition?:          _#defs."/properties/allow_redefinition"
			local_partial_types?:         _#defs."/properties/local_partial_types"
			disable_error_code?:          _#defs."/properties/disable_error_code"
			enable_error_code?:           _#defs."/properties/enable_error_code"
			extra_checks?:                _#defs."/properties/extra_checks"
			implicit_reexport?:           _#defs."/properties/implicit_reexport"
			strict_concatenate?:          _#defs."/properties/strict_concatenate"
			strict_equality?:             _#defs."/properties/strict_equality"
			strict_bytes?:                _#defs."/properties/strict_bytes"
			strict?:                      _#defs."/properties/strict"
			show_error_context?:          _#defs."/properties/show_error_context"
			show_column_numbers?:         _#defs."/properties/show_column_numbers"
			show_error_code_links?:       _#defs."/properties/show_error_code_links"
			hide_error_codes?:            _#defs."/properties/hide_error_codes"
			pretty?:                      _#defs."/properties/pretty"
			color_output?:                _#defs."/properties/color_output"
			error_summary?:               _#defs."/properties/error_summary"
			show_absolute_path?:          _#defs."/properties/show_absolute_path"
			force_uppercase_builtins?:    _#defs."/properties/force_uppercase_builtins"
			force_union_syntax?:          _#defs."/properties/force_union_syntax"
			incremental?:                 _#defs."/properties/incremental"
			cache_dir?:                   _#defs."/properties/cache_dir"
			sqlite_cache?:                _#defs."/properties/sqlite_cache"
			cache_fine_grained?:          _#defs."/properties/cache_fine_grained"
			skip_version_check?:          _#defs."/properties/skip_version_check"
			skip_cache_mtime_checks?:     _#defs."/properties/skip_cache_mtime_checks"
			plugins?:                     _#defs."/properties/plugins"
			pdb?:                         _#defs."/properties/pdb"
			show_traceback?:              _#defs."/properties/show_traceback"
			raise_exceptions?:            _#defs."/properties/raise_exceptions"
			custom_typing_module?:        _#defs."/properties/custom_typing_module"
			custom_typeshed_dir?:         _#defs."/properties/custom_typeshed_dir"
			warn_incomplete_stub?:        _#defs."/properties/warn_incomplete_stub"
			any_exprs_report?:            _#defs."/properties/any_exprs_report"
			cobertura_xml_report?:        _#defs."/properties/cobertura_xml_report"
			linecount_report?:            _#defs."/properties/linecount_report"
			linecoverage_report?:         _#defs."/properties/linecoverage_report"
			lineprecision_report?:        _#defs."/properties/lineprecision_report"
			xml_report?:                  _#defs."/properties/xml_report"
			junit_xml?:                   _#defs."/properties/junit_xml"
			scripts_are_modules?:         _#defs."/properties/scripts_are_modules"
			warn_unused_configs?:         _#defs."/properties/warn_unused_configs"
			verbosity?:                   _#defs."/properties/verbosity"
		})]

		// Install detected missing library stub packages using pip
		install_types?: bool

		// Install stubs without asking for confirmation and hide errors,
		// with --install-types
		non_interactive?: bool
	})

	// Allows variables to be redefined with an arbitrary type, as
	// long as the redefinition is in the same block and nesting
	// level as the original definition.
	_#defs: "/properties/allow_redefinition": bool

	// By default, mypy won't allow a variable to be redefined with an
	// unrelated type. This experimental flag enables the
	// redefinition of unannotated variables with an arbitrary type.
	// You will also need to enable `local_partial_types`
	// (https://mypy.readthedocs.io/en/stable/config_file.html#confval-local_partial_types).
	_#defs: "/properties/allow_redefinition_new": bool

	// Causes mypy to suppress errors caused by not being able to
	// fully infer the types of global and class variables.
	_#defs: "/properties/allow_untyped_globals": bool

	// Specifies a list of variables that mypy will treat as
	// compile-time constants that are always false.
	_#defs: "/properties/always_false": matchN(1, [string, [...string]])

	// Specifies a list of variables that mypy will treat as
	// compile-time constants that are always true.
	_#defs: "/properties/always_true": matchN(1, [string, [...string]])

	// Causes mypy to generate a text file report documenting how many
	// expressions of type `Any` are present within your codebase.
	_#defs: "/properties/any_exprs_report": string

	// Specifies the location where mypy stores incremental cache
	// info. User home directory and environment variables will be
	// expanded. This setting will be overridden by the
	// `MYPY_CACHE_DIR` environment variable.
	_#defs: "/properties/cache_dir": string

	// Include fine-grained dependency information in the cache for
	// the mypy daemon
	// (https://mypy.readthedocs.io/en/stable/mypy_daemon.html).
	_#defs: "/properties/cache_fine_grained": bool

	// Type-checks the interior of functions without type annotations.
	_#defs: "/properties/check_untyped_defs": bool

	// Causes mypy to generate a Cobertura XML type checking coverage
	// report.
	_#defs: "/properties/cobertura_xml_report": string

	// Shows error messages with color enabled.
	_#defs: "/properties/color_output": bool

	// This specifies the directory where mypy looks for standard
	// library typeshed stubs, instead of the typeshed that ships
	// with mypy. This is primarily intended to make it easier to
	// test typeshed changes before submitting them upstream, but
	// also allows you to use a forked version of typeshed.
	_#defs: "/properties/custom_typeshed_dir": string

	// Specifies a custom module to use as a substitute for the
	// `typing` module.
	_#defs: "/properties/custom_typing_module": string

	// Allows disabling one or multiple error codes globally.
	_#defs: "/properties/disable_error_code": matchN(1, [string, [...string]])

	// Disallows functions that have `Any` in their signature after
	// decorator transformation.
	_#defs: "/properties/disallow_any_decorated": bool

	// Disallows explicit `Any` in type positions such as type
	// annotations and generic type parameters.
	_#defs: "/properties/disallow_any_explicit": bool

	// Disallows all expressions in the module that have type `Any`.
	_#defs: "/properties/disallow_any_expr": bool

	// Disallows usage of generic types that do not specify explicit
	// type parameters.
	_#defs: "/properties/disallow_any_generics": bool

	// Disallows usage of types that come from unfollowed imports
	// (anything imported from an unfollowed import is automatically
	// given a type of `Any`).
	_#defs: "/properties/disallow_any_unimported": bool

	// Disallows defining functions with incomplete type annotations,
	// while still allowing entirely unannotated definitions.
	_#defs: "/properties/disallow_incomplete_defs": bool

	// Disallows subclassing a value of type `Any`.
	_#defs: "/properties/disallow_subclassing_any": bool

	// Disallows calling functions without type annotations from
	// functions with type annotations. Note that when used in
	// per-module options, it enables/disables this check INSIDE the
	// module(s) specified, not for functions that come from that
	// module(s).
	_#defs: "/properties/disallow_untyped_calls": bool

	// Reports an error whenever a function with type annotations is
	// decorated with a decorator without annotations.
	_#defs: "/properties/disallow_untyped_decorators": bool

	// Disallows defining functions without type annotations or with
	// incomplete type annotations (a superset of
	// `disallow_incomplete_defs`).
	_#defs: "/properties/disallow_untyped_defs": bool

	// Allows enabling one or multiple error codes globally.
	_#defs: "/properties/enable_error_code": matchN(1, [string, [...string]])

	// Shows a short summary line after error messages.
	_#defs: "/properties/error_summary": bool

	// Enable additional checks that are technically correct but
	// impractical.
	_#defs: "/properties/extra_checks": bool

	// Directs what to do with imports when the imported module is
	// found as a `.py` file and not part of the files, modules and
	// packages provided on the command line.
	_#defs: "/properties/follow_imports": "normal" | "silent" | "skip" | "error"

	// Determines whether to respect the `follow_imports` setting even
	// for stub (`.pyi`) files.
	_#defs: "/properties/follow_imports_for_stubs": bool

	// Makes mypy analyze imports from installed packages even if
	// missing a py.typed marker or stubs.
	_#defs: "/properties/follow_untyped_imports": bool

	// Always use `Union[]` and `Optional[]` for union types in error
	// messages (instead of the `|` operator), even on Python 3.10+.
	_#defs: "/properties/force_union_syntax": bool

	// Always use `List` instead of `list` in error messages, even on
	// Python 3.9+.
	_#defs: "/properties/force_uppercase_builtins": bool

	// Hides error codes
	// (https://mypy.readthedocs.io/en/stable/error_codes.html#error-codes)
	// in error messages.
	_#defs: "/properties/hide_error_codes": bool

	// Ignores all non-fatal errors.
	_#defs: "/properties/ignore_errors": bool

	// Suppresses error messages about imports that cannot be
	// resolved.
	_#defs: "/properties/ignore_missing_imports": bool

	// Causes mypy to treat arguments with a `None` default value as
	// having an implicit `typing.Optional` type.
	_#defs: "/properties/implicit_optional": bool

	// By default, imported values to a module are treated as exported
	// and mypy allows other modules to import them. When false, mypy
	// will not re-export unless the item is imported using from-as
	// or is included in `__all__`. Note that mypy treats stub files
	// as if this is always disabled.
	_#defs: "/properties/implicit_reexport": bool

	// Enables incremental mode
	// (https://mypy.readthedocs.io/en/stable/command_line.html#incremental).
	_#defs: "/properties/incremental": bool

	// Causes mypy to generate a JUnit XML test result document with
	// type checking results. This can make it easier to integrate
	// mypy with continuous integration (CI) tools.
	_#defs: "/properties/junit_xml": string

	// Causes mypy to generate a text file report documenting the
	// functions and lines that are typed and untyped within your
	// codebase.
	_#defs: "/properties/linecount_report": string

	// Causes mypy to generate a JSON file that maps each source
	// file's absolute filename to a list of line numbers that belong
	// to typed functions in that file.
	_#defs: "/properties/linecoverage_report": string

	// Causes mypy to generate a flat text file report with per-module
	// statistics of how many lines are typechecked etc.
	_#defs: "/properties/lineprecision_report": string

	// Disallows inferring variable type for `None` from two
	// assignments in different scopes. This is always implicitly
	// enabled when using the mypy daemon
	// (https://mypy.readthedocs.io/en/stable/mypy_daemon.html).
	_#defs: "/properties/local_partial_types": bool

	// Inverse of implicit_optional.
	_#defs: "/properties/no_implicit_optional": bool

	// By default, imported values to a module are treated as exported
	// and mypy allows other modules to import them. This flag
	// changes the behavior to not re-export unless the item is
	// imported using from-as or is included in `__all__`. Note this
	// is always treated as enabled for stub files.
	_#defs: "/properties/no_implicit_reexport": bool

	// Disables using type information in installed packages (see PEP
	// 561). This will also disable searching for a usable Python
	// executable. This acts the same as :option:`--no-site-packages
	// <mypy --no-site-packages>` command line flag.
	_#defs: "/properties/no_site_packages": bool

	// Invokes `pdb` (https://docs.python.org/3/library/pdb.html) on
	// fatal error.
	_#defs: "/properties/pdb": bool

	// A comma-separated list of mypy plugins.
	_#defs: "/properties/plugins": matchN(1, [string, [...string]])

	// Use visually nicer output in error messages: use soft word
	// wrap, show source code snippets, and show error location
	// markers.
	_#defs: "/properties/pretty": bool

	// Raise exception on fatal error.
	_#defs: "/properties/raise_exceptions": bool

	// Makes script `x` become module `x` instead of `__main__`. This
	// is useful when checking multiple scripts in a single run.
	_#defs: "/properties/scripts_are_modules": bool

	// Show absolute paths to files.
	_#defs: "/properties/show_absolute_path": bool

	// Shows column numbers in error messages.
	_#defs: "/properties/show_column_numbers": bool

	// UNDOCUMENTED: show links for error codes.
	_#defs: "/properties/show_error_code_links": bool

	// Prefixes each error with the relevant context.
	_#defs: "/properties/show_error_context": bool

	// Shows traceback on fatal error.
	_#defs: "/properties/show_traceback": bool

	// Skip cache internal consistency checks based on mtime.
	_#defs: "/properties/skip_cache_mtime_checks": bool

	// Makes mypy use incremental cache data even if it was generated
	// by a different version of mypy. (By default, mypy will perform
	// a version check and regenerate the cache if it was written by
	// older versions of mypy.)
	_#defs: "/properties/skip_version_check": bool

	// Use an SQLite database to store the cache.
	_#defs: "/properties/sqlite_cache": bool

	// Enable all optional error checking flags. You can see the list
	// of flags enabled by strict mode in the full `mypy --help`
	// output. The exact list of flags enabled by `strict` may change
	// over time.
	_#defs: "/properties/strict": bool

	// Disable treating `bytearray` and `memoryview` as subtypes of
	// `bytes`. This will be enabled by default in mypy 2.0.
	_#defs: "/properties/strict_bytes": bool

	// Make arguments prepended via `Concatenate` be truly
	// positional-only.
	_#defs: "/properties/strict_concatenate": bool

	// Prohibit equality checks, identity checks, and container checks
	// between non-overlapping types.
	_#defs: "/properties/strict_equality": bool

	// Enables or disables strict `Optional` checks. If `False`, mypy
	// treats `None` as compatible with every type.
	_#defs: "/properties/strict_optional": bool

	// Selectively excludes functions and methods defined in specific
	// packages, modules, and classes from action of
	// `disallow_untyped_calls`. This also applies to all submodules
	// of packages (i.e. everything inside a given prefix). Note,
	// this option does not support per-file configuration, the
	// exclusions list is defined globally for all your code.
	_#defs: "/properties/untyped_calls_exclude": matchN(1, [string, [...string]])

	// Controls how much debug output will be generated. Higher
	// numbers are more verbose.
	_#defs: "/properties/verbosity": int

	// Warns about missing type annotations in typeshed. This is only
	// relevant in combination with `disallow_untyped_defs` or
	// `disallow_incomplete_defs`.
	_#defs: "/properties/warn_incomplete_stub": bool

	// Shows errors for missing return statements on some execution
	// paths.
	_#defs: "/properties/warn_no_return": bool

	// Shows a warning when returning a value with type `Any` from a
	// function declared with a non-`Any` return type.
	_#defs: "/properties/warn_return_any": bool

	// Shows a warning when encountering any code inferred to be
	// unreachable or redundant after performing type analysis.
	_#defs: "/properties/warn_unreachable": bool

	// Warns about per-module sections in the config file that do not
	// match any files processed when invoking mypy. (This requires
	// turning off incremental mode using `incremental = False`.)
	_#defs: "/properties/warn_unused_configs": bool

	// Warns about unneeded `# type: ignore` comments.
	_#defs: "/properties/warn_unused_ignores": bool

	// Causes mypy to generate an XML type checking coverage report.
	_#defs: "/properties/xml_report": string
}

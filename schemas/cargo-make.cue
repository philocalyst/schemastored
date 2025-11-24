// Makefile.toml
//
// A schema for cargo-make makefiles
package mypackage

import "list"

#Cargo_make: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://github.com/sagiegurari/cargo-make")
	close({
		// Extend External Makefile
		//
		// Extend an external makefile by importing its tasks and
		// properties to this file. Paths are relative to this makefile
		extend?: matchN(1, [string, #extend, list.UniqueItems() & [...#extend]])

		// Config
		//
		// Configuration options for this makefile
		config?: close({
			// If true, the default core tasks will not be loaded
			skip_core_tasks?: bool

			// If true, the Git related environment variables will not be
			// loaded
			skip_git_env_info?: bool

			// If true, the rust related environment variables will not be
			// loaded
			skip_rust_env_info?: bool

			// If true, the current crate related environment variables will
			// not be loaded
			skip_crate_env_info?: bool

			// Options to modify all the core tasks
			modify_core_tasks?: close({
				// If true, all core tasks will be set to private (default false)
				private?: bool

				// Namespace
				//
				// If set to some value, all core tasks are modified to:
				// `namespace::name`
				namespace?: string
			})

			// Task Name
			//
			// Init task name which will be invoked at the start of every run
			init_task?: string

			// Task Name
			//
			// End task name which will be invoked at the end of every run
			end_task?: string

			// Task Name
			//
			// The name of the task to run in case of any error during the
			// invocation of the flow
			on_error_task?: string

			// Task Name
			//
			// The name of the task which runs legacy migration flows
			legacy_migration_task?: string

			// List of Profiles
			//
			// Additional profile names to load
			additional_profiles?: list.UniqueItems() & [...string]
			min_version?: #semver

			// The default value for the `workspace` value of tasks in this
			// makefile
			default_to_workspace?: bool

			// Set to true to reduce console output for non CI execution
			reduce_output?: bool

			// Set to true to print time summary at the end of the flow
			time_summary?: bool

			// Automatically load cargo aliases as cargo-make tasks
			load_cargo_aliases?: bool

			// Crate
			//
			// The project information member (used by workspaces)
			main_project_member?: string
			load_script?:         #script
			linux_load_script?:   #script
			windows_load_script?: #script
			mac_load_script?:     #script
			unstable_features?:   #unstable_feature_flags
		})
		env_files?: #env_files

		// List of Env Scripts
		//
		// The environment scripts to execute after environment files and
		// the env block. These scripts can be used to run anything
		// needed before starting up the flow.
		env_scripts?: [...#script]
		env?: #env

		// Task definitions
		tasks?: [string]: #task
	})

	// Env Vars
	//
	// Setup environment variables
	#env: [string]: #env_value

	// List of Env Files
	//
	// Load environment files
	#env_files: list.UniqueItems() & [...#envfile]

	// Env Value
	//
	// An environment variable value
	#env_value: matchN(>=1, [bool, int, string, [...string], #env_value_unset, #env_value_script, #env_value_decode, #env_value_conditioned, #env_value_path_glob, #env])

	// Conditional Env Value
	//
	// Environment variable value set if condition is met
	#env_value_conditioned: close({
		// Env Value
		//
		// The value to set (can be an env expression)
		value!:     string
		condition?: #task_condition
	})

	// Env Value Mapping
	//
	// Environment variable value provided by decoding other values
	#env_value_decode: close({
		// Env Var
		//
		// The source environment variable (can be an env expression)
		source!: string

		// Env Value
		//
		// The default value in case no decode mapping was found, if not
		// provided it will default to the source value
		default_value?: string

		// Value Mapping
		//
		// The decoding mapping from one value to another value
		mapping!: [string]: string
	})

	// Env Value Glob
	//
	// Environment value holding a list of paths based on given glob
	// definitions
	#env_value_path_glob: close({
		// Glob Pattern
		//
		// The glob used to fetch all paths
		glob!: string

		// If true, include files in glob
		include_files?: bool

		// If true, include directories in glob
		include_dirs?: bool

		// Ignore Source
		//
		// An ignore source that enables respecting ignore files from that
		// source
		ignore_type?: "git"
	})

	// Env Value Script
	//
	// Provide environment variable via script
	#env_value_script: close({
		// Script Lines
		script!: [...string]

		// Enable multi-line values
		multi_line?: bool
	})

	// Unset
	//
	// Unsets environment variable
	#env_value_unset: close({
		// If true, the env variable will be unset, else ignored
		unset!: bool
	})

	// Env File
	//
	// File containing environment variables and their values
	#envfile: matchN(1, [string, close({
		// File Path
		//
		// The path to the env file
		path!: string

		// Directory Path
		//
		// The path base directory (relative paths are from this base
		// path)
		base_path?: string

		// Profile
		//
		// The profile name this file is relevant to
		profile?: string
	})])

	// External Makefile
	//
	// A potentially optional external makefile to extend
	#extend: close({
		// File Path
		//
		// The path of the external makefile, relative to this file
		path!: string

		// If true, the external makefile is optional and does not need to
		// exist
		optional?: bool

		// Where the path is relative to
		relative?: matchN(1, ["git", "crate", "workspace", null])
	})

	// Script
	#script: matchN(1, [string, [...string], close({
		// File Path
		//
		// Script file name
		file!: string

		// If true, the `file` value is an absolute path
		absolute_path?: bool
	}), close({
		// Pre-Main Script
		//
		// Pre-main script section
		pre?: string

		// Main Script
		//
		// Main script section
		main?: string

		// Post-Main Script
		//
		// Post-main script section
		post?: string
	})])

	// Semantic Version
	#semver: =~"^(0|[1-9][0-9]*)\\.(0|[1-9][0-9]*)\\.(0|[1-9][0-9]*)(?:-((?:0|[1-9][0-9]*|[0-9]*[a-zA-Z-][0-9a-zA-Z-]*)(?:\\.(?:0|[1-9][0-9]*|[0-9]*[a-zA-Z-][0-9a-zA-Z-]*))*))?(?:\\+([0-9a-zA-Z-]+(?:\\.[0-9a-zA-Z-]+)*))?$"

	// Task
	//
	// A task is a command, script, rust code or other sub tasks to
	// execute. Tasks can have dependencies which are also tasks that
	// will be executed before the task itself.
	#task: close({
		// If true, it should ignore all data in the base task
		clear?: bool

		// Description
		//
		// A description used to document the task
		description?: string

		// Category
		//
		// Category name used to document the task
		category?: string

		// If true, the command/script of this task will not be invoked,
		// but dependencies will be
		disabled?: bool

		// If true, the task is hidden from the list of available tasks
		// and also cannot be invoked directly from CLI
		private?: bool

		// If set, this task is documented as deprecated. This can be a
		// boolean or a string deprecation message.
		deprecated?: matchN(1, [bool, string])

		// Task Name
		//
		// Extends the specified task as a base task
		extend?: string

		// Set to false to specify that this is not a workspace and should
		// not call the task for every member (same as --no-workspace CLI
		// flag)
		workspace?: bool

		// Watch for file changes and invoke the task operation
		watch?: matchN(1, [bool, close({
			version?: #semver

			// Postpone first run until a file changes
			postpone?: bool

			// Glob Pattern
			//
			// Ignore a glob/gitignore-style pattern while watching
			ignore_pattern?: string

			// Do not use .gitignore files while watching
			no_git_ignore?: bool

			// List of Paths
			//
			// List of files and folders to watch
			watch?: [...string]
		})])
		condition?: #task_condition

		// Script
		//
		// If script exit code is not 0, the command/script of this task
		// will not be invoked, dependencies however will be
		condition_script?: [...string]

		// If true, any error while executing the task will be printed but
		// will not break the build
		ignore_errors?: bool

		// DEPRECATED, replaced with `ignore_errors`
		force?:     bool
		env_files?: #env_files
		env?:       #env

		// Directory Path
		//
		// The working directory for the task to execute its
		// command/script
		cwd?: string

		// Task Name
		//
		// If defined, task points to another task and all other
		// properties are ignored
		alias?: string

		// Task Name
		//
		// If defined and this platform is Linux, task points to another
		// task and all other properties are ignored (takes precedence
		// over `alias` on Linux)
		linux_alias?: string

		// Task Name
		//
		// If defined and this platform is Windows, task points to another
		// task and all other properties are ignored (takes precedence
		// over `alias` on Windows)
		windows_alias?: string

		// Task Name
		//
		// If defined and this platform is Mac, task points to another
		// task and all other properties are ignored (takes precedence
		// over `alias` on Mac)
		mac_alias?: string

		// Indicates the provided crate needs to be installed (if needed)
		// before running the task
		install_crate?: matchN(1, [bool, string, close({
			// Crate Name
			//
			// Name of the crate to install
			crate_name!: string

			// Component Name
			//
			// The component to install via rustup
			rustup_component_name?: string

			// File Name
			//
			// The binary file name to be used to test if the crate is already
			// installed
			binary!: string

			// Args
			//
			// Arguments used to check whether a crate or rustup component is
			// installed.
			test_arg!: matchN(1, [string, [...string]])
			min_version?: #semver
			version?:     #semver

			// Install Command
			//
			// The alternative cargo install command to install the crate
			install_command?: string

			// Enable Force flag
			//
			// Set to false to disable --force being passed to the install
			// command
			force?: bool
		}), close({
			// Component Name
			//
			// The component to install via rustup
			rustup_component_name!: string

			// File Name
			//
			// The binary file name to be used to test if the crate is already
			// installed
			binary?: string

			// Args
			//
			// Arguments used to check whether a crate or rustup component is
			// installed.
			test_arg?: matchN(1, [string, [...string]])
		}), close({
			// Crate Name
			//
			// Name of the crate to install
			crate_name!:  string
			min_version!: #semver
		})])

		// Args
		//
		// Additional cargo install args
		install_crate_args?: [...string]
		install_script?: #script

		// File Name
		//
		// The command to execute for this task
		command?: string

		// Args
		//
		// The args for the executed command
		args?: [...string]
		script?: #script

		// Script Runner
		//
		// The script attribute may hold non OS scripts, for example rust
		// code to be compiled and executed. In order to use non OS
		// script runners, you must define the special script_runner with
		// the @ prefix.
		script_runner?: string

		// Args
		//
		// The script runner arguments before the script file path
		script_runner_args?: string

		// File Extension
		//
		// The file extension to use for the script
		script_extension?: string
		"x-taplo"?:        _

		// Run a task as a sub-task at the end of executing this task
		run_task?: matchN(1, [string, close({
			// Task Name
			//
			// Name(s) of the sub-task to execute
			name!: matchN(1, [string, [...string]])

			// Fork the sub-task into a a new subprocess
			fork?: bool

			// Run tasks in parallel
			parallel?: bool

			// Task Name
			//
			// A task to run after all specified sub-tasks have completed
			cleanup_task?: string
		}), [...close({
			// Task Name
			//
			// Name(s) of the sub-task to execute
			name!: matchN(1, [string, [...string]])

			// Fork the sub-task into a a new subprocess
			fork?: bool

			// Run tasks in parallel
			parallel?: bool

			// Task Name
			//
			// A task to run after all specified sub-tasks have completed
			cleanup_task?: string
			condition?:    #task_condition

			// Script
			//
			// If script exit code is not 0, the sub tasks will not be invoked
			condition_script?: [...string]
		})]])

		// List of Tasks
		//
		// A list of tasks to execute before this task
		dependencies?: [...matchN(1, [string, close({
			// Task Name
			//
			// The task name to execute
			name!: string

			// File Path
			//
			// The path to the makefile the task resides in
			path?: string
		})])]

		// Toolchain
		//
		// The rust toolchain used to invoke the command or install the
		// needed crates/components
		toolchain?: string
		linux?:     #task
		windows?:   #task
		mac?:       #task
	})

	// Condition
	//
	// Conditions allow you to evaluate at runtime if to run a
	// specific task or not
	#task_condition: close({
		// Message
		//
		// Message to display when the condition fails
		fail_message?: string

		// List of Profiles
		//
		// Profile names to match for the condition
		profiles?: [...string]

		// List of Platforms
		//
		// Platform names to match for the condition
		platforms?: [..."linux" | "windows" | "mac"]

		// List of Channels
		//
		// Rust channels to match for the condition
		channels?: [..."stable" | "beta" | "nightly"]

		// List of Env Vars
		//
		// List of environment variables which must be defined
		env_set?: [...string]

		// List of Env Vars
		//
		// List of environment variables which must not be defined
		env_not_set?: [...string]

		// List of Env Vars
		//
		// List of environment variables which must be defined and must
		// not be set to any of the following (case insensitive):
		// `false`, `no`, `0`, or empty
		env_true?: [...string]

		// List of Env Vars
		//
		// List of environment variables which must be defined and must be
		// set to any of the following (case insensitive): `false`, `no`,
		// `0`, or empty
		env_false?: [...string]

		// Env Vars
		//
		// Map of environment variables that must be defined and equal to
		// the provided values
		env?: [string]: string

		// Env Vars
		//
		// Map of environment variables that must be defined and contain
		// (case insensitive) the provided values
		env_contains?: [string]: string

		// Rust Version Criteria
		//
		// A definition of min, max and/or specific rust version
		rust_version?: close({
			min?:   #semver
			max?:   #semver
			equal?: #semver
		})

		// List of Files
		//
		// List of absolute path files to check they exist. Environment
		// substitution is supported so you can define relative paths
		files_exist?: [...string]

		// List of Files
		//
		// List of absolute path files to check they do not exist.
		// Environment substitution is supported so you can define
		// relative paths
		files_not_exist?: [...string]

		// Lists input and output globs
		//
		// If any input file is newer than all output files, the condition
		// is met. Environment substitution is supported so you can
		// define relative paths
		files_modified?: close({
			// List of input globs
			input?: [...string]

			// List of output globs
			output?: [...string]
		})

		// How multiple conditions are evaluated
		condition_type?: "And" | "Or" | "GroupOr"
	})

	// Unstable Feature Flag
	//
	// Unstable feature flag
	#unstable_feature_flag: "CTRL_C_HANDLING"

	// List of Unstable Feature Flags
	//
	// Specify unstable features to enable
	#unstable_feature_flags: list.UniqueItems() & [...#unstable_feature_flag]
}

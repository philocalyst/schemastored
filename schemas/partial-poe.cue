// Poe the Poet configuration
//
// Poe the Poet is a task runner and build tool that uses simple
// configuration to define project tasks. It can work as a
// standalone tool or as a plugin for Poetry.
package mypackage

import "strings"

#Partial_poe: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/partial-poe.json")
	close({
		// When a task is declared as a string inside an array (e.g.
		// inline in a sequence task), then it is interpreted as the
		// default array item task type, which will be 'ref' unless
		// otherwise specified.
		default_array_item_task_type?: "cmd" | "expr" | "ref" | "script" | "shell"

		// When a task is declared as an array (instead of a table), then
		// it is interpreted as the default array task type, which will
		// be 'sequence' unless otherwise specified.
		default_array_task_type?: string

		// Sets the default task type for tasks defined as strings. By
		// default, tasks are interpreted as shell commands ('cmd'). This
		// can be overridden to 'script' or other supported types.
		default_task_type?: "cmd" | "expr" | "ref" | "script" | "shell"

		// Define environment variables to be exposed to all tasks.
		// Supports POSIX variable interpolation and setting default
		// values with a '.default' suffix.
		env?: close({
			{[=~"^.+$"]: matchN(1, [string, {
				// A default value for an environment variable that will be used
				// only if the variable is not already set.
				default?: string, ...
			}])
			}
		})

		// Link to one or more files defining environment variables to be
		// exposed to all tasks.
		envfile?: matchN(>=1, [string, [...string]])

		// Configure the executor type for running tasks. Can be 'auto',
		// 'poetry', 'virtualenv', or 'simple', with 'auto' being the
		// default.
		executor?: close({
			// Specifies the location of the virtualenv relative to the parent
			// directory. Relevant when 'type' is set to 'virtualenv'.
			location?: string

			// Specifies the executor type. 'auto' uses the most appropriate
			// executor, 'poetry' uses the poetry environment, 'uv' uses `uv
			// run` to run tasks, 'virtualenv' specifies a virtual
			// environment, and 'simple' runs tasks without any specific
			// environment setup.
			type?: "auto" | "poetry" | "uv" | "virtualenv" | "simple"
		})

		// Specify one or more other toml or json files to load tasks
		// from.
		include?: matchN(>=1, [string, [...string], {
			[string]: string
		}])

		// Change the name of the task poe registers with poetry when used
		// as a plugin.
		poetry_command?: string

		// Register tasks to run automatically before or after other
		// poetry CLI commands.
		poetry_hooks?: [string]: string

		// Change the default shell interpreter for executing shell tasks.
		// Normally, tasks are executed using a posix shell, but this can
		// be overridden here.
		shell_interpreter?: matchN(>=1, [string, [...string]])
		tasks?: close({
			{[=~"^[a-zA-Z_][a-zA-Z0-9_:-]*$"]: matchN(1, [#one_of_tasks, #tasks_array])}
		})

		// Sets the default verbosity level for all commands. '-1' is
		// quieter, '0' is the default level, and '1' is more verbose.
		// The command line arguments are incremental, with '--quiet' or
		// '-q' decreasing verbosity, and '--verbose' or '-v' increasing
		// it.
		verbosity?: int & <=1 & >=-1
	})

	#cmd_task: matchN(2, [#common_task, {
		// Command to execute
		//
		// Executes a single command as a subprocess without a shell.
		// Supports glob patterns for file matching, parameter expansion,
		// and pattern matching. Environment variable templating is also
		// supported within the command.
		cmd!: string
		...
	}]) & {
		...
	}

	#common_task: {
		// Define CLI options, positional arguments, or flags that this
		// task should accept.
		args?: matchN(>=1, [[...matchN(>=1, [string, _#defs."/definitions/common_task/properties/args/definitions/args"])], {
			[string]: _#defs."/definitions/common_task/properties/args/definitions/args"
		}])

		// Redirects the task output to a file with the given path.
		// Supports environment variable interpolation.
		capture_stdout?: =~"^(?:\\$\\{[^\\}]+\\}/)?.+$"

		// Specify the current working directory that this task should run
		// with. This can be a relative path from the project root or an
		// absolute path, and environment variables can be used in the
		// format ${VAR_NAME}.
		cwd?: strings.MinRunes(1)

		// A list of task invocations that will be executed before this
		// one. Each item in the list is a reference to another task
		// defined within the tasks object.
		deps?: [...string]
		env?: close({
			{[=~"^.+$"]: matchN(1, [string, {
				// A default value for an environment variable that will be used
				// only if the variable is not already set.
				default?: string, ...
			}])
			}
		})

		// Provide one or more env files to be loaded before running this
		// task. If an array is provided, files will be loaded in the
		// given order.
		envfile?: matchN(1, [string, [...string]])

		// Help text to be displayed next to the task name in the
		// documentation when poe is run without specifying a task.
		help?: matchN(>=1, [string, null])

		// Specify that this task should be executed in the same process,
		// instead of as a subprocess. Note: This feature has
		// limitations, such as not being compatible with tasks that are
		// referenced by other tasks and not working on Windows.
		use_exec?: bool

		// Allows this task to use the output of other tasks which are
		// executed first. The values are references to the names of the
		// tasks, and the keys are environment variables by which the
		// results of those tasks will be accessible in this task.
		uses?: [string]: string
		...
	}

	#expr_task: matchN(2, [#common_task, {
		// A boolean indicating if the task will fail when the result of
		// the expression is falsy.
		assert?: bool

		// A Python expression to be evaluated. Can include environment
		// variables and arguments.
		expr!: string

		// A list of Python modules to be imported for use in the
		// expression.
		imports?: [...string]
		...
	}]) & {
		...
	}

	#one_of_tasks: matchN(1, [string, #cmd_task, #script_task, #shell_task, #sequence_task, #expr_task, #switch_task, #ref_task])

	#ref_task: matchN(2, [#common_task, {
		// A reference to another task by name, with optional additional
		// arguments appended.
		ref!: string
		...
	}]) & {
		...
	}

	#script_task: matchN(2, [#common_task, {
		// If true then the return value of the Python callable will be
		// output to stdout, unless it is None.
		print_result?: bool

		// A reference to a Python callable to import and execute, and
		// optionally values or expressions to pass as arguments. If the
		// target Python function is an async function then it will be
		// executed with asyncio.run.
		script!: string
		...
	}]) & {
		...
	}

	#sequence_task: matchN(2, [#common_task, {
		// Change the default item type that strings in the sequence are
		// interpreted as.
		default_item_type?: string

		// If set, the sequence will continue running even if one of the
		// tasks fails.
		ignore_fail?: matchN(1, [bool, "return_zero" | "return_non_zero"])
		sequence!: #tasks_array
		...
	}]) & {
		...
	}

	#shell_task: matchN(2, [#common_task, {
		// Specify the shell interpreter that this task should execute
		// with, or a list of interpreters in order of preference.
		interpreter?: matchN(1, [string, [...string]])

		// A simple command line or a sequence of commands to be executed
		// inside a new shell. It can consist of multiple statements.
		// These tasks can leverage the full syntax of the shell
		// interpreter such as command substitution, pipes, background
		// processes, etc.
		shell!: string
		...
	}]) & {
		...
	}

	#switch_task: matchN(2, [#common_task, {
		control!: #one_of_tasks

		// Defines the default behavior if no cases are matched. Can
		// either pass or fail.
		default?: "pass" | "fail"

		// A list of cases with tasks to execute based on the control
		// task's output.
		switch!: [...#one_of_tasks]
		...
	}]) & {
		...
	}

	#tasks_array: [...#one_of_tasks]

	_#defs: "/definitions/common_task/properties/args/definitions/args": {
		// The default value for the argument when not provided.
		default?: matchN(>=1, [string, int, number, bool, null])

		// A short description of the argument to include in the
		// documentation of the task.
		help?: string

		// Indicates if multiple values are allowed for the argument.
		multiple?: matchN(>=1, [bool, int])

		// The name of the argument.
		name!: string

		// A list of options to be provided along with the argument.
		options?: [...string]

		// Indicates if the argument is positional.
		positional?: bool

		// Indicates if the argument is required.
		required?: bool

		// The type of the argument.
		type?: matchN(>=1, [string, [...], {
			...
		}, bool, number, null])
		...
	}
}

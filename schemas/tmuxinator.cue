package mypackage

import "strings"

#Tmuxinator: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/tmuxinator.json")
	close({
		defaults?: {
			...
		}
		name?: matchN(1, [number, strings.MinRunes(1)])

		// Name of project root (deprecated, use `name`)
		project_name?: string
		root?:         string

		// Name of project root (deprecated, use `root`)
		project_root?: string

		// Optional tmux socket.
		socket_name?: string

		// Runs on project start, always.
		on_project_start?: matchN(1, [string, [...string]])

		// Run on project start, the first time.
		on_project_first_start?: matchN(1, [string, [...string]])

		// Run on project start, after the first time.
		on_project_restart?: matchN(1, [string, [...string]])

		// Run on project exit (detaching from tmux session).
		on_project_exit?: matchN(1, [string, [...string]])

		// Run on project stop.
		on_project_stop?: matchN(1, [string, [...string]])

		// Runs before everything (deprecated).
		pre?: string

		// Runs after everything (deprecated).
		post?: string

		// Specify version for rbenv (deprecated)
		rbenv?: string

		// Pass arguments to tmux (deprecated)
		cli_args?: string

		// Specify tabs (deprecated)
		tabs?: [...string | {
			...
		}]

		// Runs in each window and pane before window/pane specific
		// commands. Useful for setting up interpreter versions.
		pre_window?: string

		// Pass command line options to tmux. Useful for specifying a
		// different tmux.conf.
		tmux_options?: string

		// Change the command to call tmux. This can be used by
		// derivatives/wrappers like byobu.
		tmux_command?: string

		// Specifies (by name or index) which window will be selected on
		// project startup. If not set, the first window is used.
		startup_window?: matchN(1, [string, int])

		// Specifies (by index) which pane of the specified window will be
		// selected on project startup. If not set, the first pane is
		// used.
		startup_pane?: int

		// Controls whether the tmux session should be attached to
		// automatically. Defaults to true.
		attach?: bool

		// Deprecated. Use `attach`
		tmux_detached?: bool

		// Enables the display of pane titles.
		enable_pane_titles?: bool

		// Configures pane title position.
		pane_title_position?: string

		// Configures pane title format.
		pane_title_format?: string
		windows?: [...matchN(1, [string, {
			pre?: [...string]

			// The layout setting gets handed down to tmux directly, so you
			// can choose from one of the five tmux standard layouts or
			// specify your own.
			layout?: string

			// Panes are optional and are children of window entries.
			panes?: [...matchN(1, [number, strings.MinRunes(1), [...matchN(1, [string, {
				{[=~"."]: matchN(1, [string, [...string]])}
				...
			}])]])]
			...
		}])]
	})
}

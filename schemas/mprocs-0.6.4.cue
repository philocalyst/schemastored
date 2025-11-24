// mprocs Configuration Schema
//
// Schema for mprocs (https://github.com/pvolok/mprocs)
// configuration files (YAML/JSON).
package mypackage

#Mprocs_0_6_4: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://gist.githubusercontent.com/Vorelli/54255d010838ed9f71dd98f800a6595c/raw/217102af8baa2245578ea14a5f8cfd639f908bfe/mprocs-schema-0.6.4.json")
	close({
		// Processes to run. Only allowed in local config.
		procs?: {
			{[=~"^[a-zA-Z0-9_-]+$"]: matchN(1, [{
				shell!: _
				...
			}, {
				cmd!: _
				...
			}]) & close({
				// Shell command to run (exactly one of shell or cmd must be
				// provided).
				shell?: matchN(1, [#selectOperator, string])

				// Array of command and args to run (exactly one of shell or cmd
				// must be provided).
				cmd?: [...string]

				// Set working directory for the process. Prefix <CONFIG_DIR> will
				// be replaced with the path of the directory where the config is
				// located.
				cwd?: string

				// Set env variables. Object keys are variable names. Assign
				// variable to null, to clear variables inherited from parent
				// process.
				env?: [string]: matchN(1, [string, null, #selectOperator])

				// Add entries to the PATH environment variable.
				add_path?: matchN(1, [string, [...string], #selectOperator])

				// Start process when mprocs starts. Default: true.
				autostart?: bool

				// Restart process when it exits. Default: false. Note: If process
				// exits within 1 second of starting, it will not be restarted.
				autorestart?: bool

				// A way to stop a process (using `x` key or when quitting
				// mprocs).
				stop?: matchN(1, ["SIGINT" | "SIGTERM" | "SIGKILL" | "hard-kill", {
					"send-keys"!: [...string]
					...
				}])
			})
			}
			...
		}

		// Hide the pane at the bottom of the screen showing key bindings.
		hide_keymap_window?: bool

		// Number of lines to scroll per one mouse scroll.
		mouse_scroll_speed?: int

		// Process list window width.
		proc_list_width?: int
		keymap_procs?:    #keymap
		keymap_term?:     #keymap
		keymap_copy?:     #keymap
	})

	// Command to run when keybind is triggered.
	#c: string

	// Keymap configuration
	#keymap: {
		// Clear key bindings from previous levels.
		reset?: bool

		{[=~"^<[^>]+>$" & !~"^(reset)$"]: matchN(1, [null, {
			c!: #c

			// Commands to run when keybind is triggered.
			cmds?: [...{
				c!: #c, ...
			}]
			...
		}])
		}
		...
	}

	// Operator for OS-specific configurations
	#selectOperator: close({
		// Default value
		$else?: string

		// This is the parameter select is targeting.
		$select!: "os"

		{[=~"^(windows|macos|linux|android|freebsd|openbsd|netbsd|dragonfly|solaris|illumos|ios)$" & !~"^(\\$else|\\$select)$"]: string}
	})
}

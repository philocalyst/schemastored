// ui settings
//
// Settings
// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
package mypackage

import "list"

#Lazydocker: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/lazydocker.json")

	// gui
	//
	// UI settings
	// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
	gui?: {
		// scroll height
		//
		// A scroll height
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		scrollHeight?: int & >=1

		// language
		//
		// A language
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		language?: "auto" | "en" | "pl" | "nl" | "de" | "tr"

		// theme
		//
		// Theme settings
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		theme?: {
			// active border color
			//
			// An active border color
			// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
			activeBorderColor?: list.UniqueItems() & [_, ...] & [...#color]

			// inactive border color
			//
			// An inactive border color
			// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
			inactiveBorderColor?: list.UniqueItems() & [_, ...] & [...#color]

			// selected line background color
			//
			// A selected line background color
			// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
			selectedLineBgColor?: list.UniqueItems() & [_, ...] & [...#color]

			// options text color
			//
			// An option text color
			// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
			optionsTextColor?: list.UniqueItems() & [_, ...] & [...#color]
			...
		}

		// return immediately
		//
		// Whether to return immediately
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		returnImmediately?: bool

		// wrap main panel
		//
		// Whether to wrap main panel
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		wrapMainPanel?: bool

		// side panel width
		//
		// A side panel ratio of screen's width
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		sidePanelWidth?: >=0

		// show bottom line
		//
		// Whether to show bottom line
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		showBottomLine?: bool

		// expand focused side panel
		//
		// Whether to expand focused side panel
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		expandFocusedSidePanel?: bool

		// screen mode
		//
		// A screen mode
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		screenMode?: "normal" | "half" | "fullscreen"

		// container status health style
		//
		// A style of container status and it's health display
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		containerStatusHealthStyle?: "long" | "short" | "icon"
		...
	}

	// logs
	//
	// Log settings
	// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
	logs?: {
		// timestamps
		//
		// Whether to show timestamps
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		timestamps?: bool

		// since
		//
		// A start time
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		since?: string

		// tail
		//
		// A last line count
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		tail?: matchN(1, [string, int & >=0])
		...
	}

	// command templates
	//
	// Command templates
	// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
	commandTemplates?: {
		// docker compose
		//
		// A docker compose command
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		dockerCompose?: string

		// restart service
		//
		// A restart service command
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		restartService?: string

		// up
		//
		// An up command
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		up?: string

		// down
		//
		// A down command
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		down?: string

		// down with volumes
		//
		// A down with volumes command
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		downWithVolumes?: string

		// up service
		//
		// An up service command
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		upService?: string

		// start service
		//
		// A start service command
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		startService?: string

		// stop service
		//
		// A stop service command
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		stopService?: string

		// service logs
		//
		// A service logs command
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		serviceLogs?: string

		// view service logs
		//
		// A view service logs command
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		viewServiceLogs?: string

		// rebuild service
		//
		// A rebuild service command
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		rebuildService?: string

		// recreate service
		//
		// A recreate service command
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		recreateService?: string

		// all logs
		//
		// An all logs command
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		allLogs?: string

		// view al logs
		//
		// A view al logs command
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		viewAlLogs?: string

		// docker compose config
		//
		// A docker compose config command
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		dockerComposeConfig?: string

		// check docker compose config
		//
		// A check docker compose config command
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		checkDockerComposeConfig?: string

		// service top
		//
		// A service top command
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		serviceTop?: string
		...
	}

	// os
	//
	// OS settings
	// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
	os?: {
		// open command
		//
		// An open command
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		openCommand?: string

		// open link command
		//
		// An open link command
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		openLinkCommand?: string
		...
	}

	// stats
	//
	// Statistic settings
	// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
	stats?: {
		// graphs
		//
		// Graph settings
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		graphs?: [...{
			// caption
			//
			// A caption
			// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
			caption?: string

			// stat path
			//
			// A path
			// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
			statPath?: string
			color?:    #color
			...
		}]
		...
	}

	// custom commands
	//
	// Custom commands
	// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
	customCommands?: {
		// containers
		//
		// Container settings
		// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
		containers?: list.UniqueItems() & [...{
			// name
			//
			// A name
			// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
			name?: string

			// attach
			//
			// Whether to attach
			// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
			attach?: bool

			// command
			//
			// A command
			// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
			command?: string

			// service names
			//
			// Service names
			// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
			serviceNames?: list.UniqueItems() & [...string]
			...
		}]
		...
	}

	// replacements
	//
	// Replacement settings
	// https://github.com/jesseduffield/lazydocker/blob/master/docs/Config.md#default
	replacements?: {
		{[=~"."]: {
			{[=~"."]: string}
			...
		}}
		...
	}

	#color: matchN(1, ["black" | "red" | "green" | "yellow" | "blue" | "magenta" | "cyan" | "white" | "bold" | "default" | "reverse" | "underline" | "strikethrough", =~"^#[0-9a-fA-F]{6}$"])
	...
}

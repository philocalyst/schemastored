// GlazeWM settings
//
// GlazeWM settings
package mypackage

import (
	"strings"
	"list"
	"struct"
)

#Glazewm: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/glazewm.json")

	// general
	//
	// General settings
	// https://github.com/glzr-io/glazewm?tab=readme-ov-file#general
	general?: close({
		// focus follows cursor
		//
		// Whether to automatically focus windows underneath the cursor
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#general
		focus_follows_cursor?: bool

		// cursor follows focus
		//
		// Whether to jump the cursor between windows focused by the WM
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#general
		cursor_follows_focus?: bool

		// toggle workspace on refocus
		//
		// Whether to switch back and forth between the previously focused
		// workspace when focusing the current workspace
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#general
		toggle_workspace_on_refocus?: bool

		// show floating on top
		//
		// Whether to show floating windows as always on top
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#general
		show_floating_on_top?: bool

		// floating window move amount
		//
		// An amount to move floating windows by
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#general
		floating_window_move_amount?: strings.MinRunes(2) & =~"^\\d+%$"

		// center new floating windows
		//
		// Whether to center new floating windows
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#general
		center_new_floating_windows?: bool

		// window animations
		//
		// Whether to enable window transition animations
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#general
		window_animations?: matchN(1, [bool, "unchanged"])
	})

	// keybindings
	//
	// Keybindings
	// https://github.com/glzr-io/glazewm?tab=readme-ov-file#keybindings
	keybindings?: list.UniqueItems() & [_, ...] & [...matchN(1, [close({
		binding?: #binding
		command?: #command
	}), close({
		bindings?: #bindings
		command?:  #command
	}), close({
		binding?:  #binding
		commands?: #commands
	}), close({
		bindings?: #bindings
		commands?: #commands
	})]) & (struct.MinFields(2) & struct.MaxFields(2))]

	// focus borders
	//
	// Focus settings
	// https://github.com/glzr-io/glazewm?tab=readme-ov-file#focus-window-border-configuration
	focus_borders?: close({
		// active
		//
		// An active border
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#focus-window-border-configuration
		active?: close({
			// enabled
			//
			// Whether to enable the active border
			// https://github.com/glzr-io/glazewm?tab=readme-ov-file#focus-window-border-configuration
			enabled?: bool
			color?:   #color
		})

		// inactive
		//
		// An inactive border
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#focus-window-border-configuration
		inactive?: close({
			// enabled
			//
			// Whether to enable the inactive border
			// https://github.com/glzr-io/glazewm?tab=readme-ov-file#focus-window-border-configuration
			enabled?: bool
			color?:   #color
		})
	})

	// gaps
	//
	// Gap settings
	// https://github.com/glzr-io/glazewm?tab=readme-ov-file#gap-configuration
	gaps?: close({
		// inner gap
		//
		// An inner gap
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#gap-configuration
		inner_gap?: matchN(0, [#."invalid-shorthand-property"]) & strings.MinRunes(1)

		// outer gap
		//
		// An outer gap
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#gap-configuration
		outer_gap?: matchN(0, [#."invalid-shorthand-property"]) & strings.MinRunes(1)
	})

	// workspaces
	//
	// Workspace settings
	// https://github.com/glzr-io/glazewm?tab=readme-ov-file#workspaces-configuration
	workspaces?: list.UniqueItems() & [_, ...] & [...close({
		// name
		//
		// A unique name of the workspace
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#workspaces-configuration
		name?: strings.MinRunes(1) & =~"\\S"

		// display name
		//
		// A display name of the workspace
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#workspaces-configuration
		display_name?: strings.MinRunes(1) & =~"\\S"

		// bind to monitor
		//
		// Whether to bind the workspace to a specific monitor
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#workspaces-configuration
		bind_to_monitor?: bool

		// keep alive
		//
		// Whether not to destroy the workspace when it's empty
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#workspaces-configuration
		keep_alive?: bool
	})]

	// bar
	//
	// Bar settings
	// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-configuration
	bar?: close({
		// title
		//
		// Whether to enable the bar
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-configuration
		enabled?: bool
		height?:  #length

		// position
		//
		// A position of the bar
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-configuration
		position?: "top" | "bottom"

		// always on top
		//
		// Whether to keep the bar above other windows
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-configuration
		always_on_top?: bool
		opacity?:       #."opacity-property"
		background?:    #."background-property"
		foreground?:    #."foreground-property"
		font_family?:   #."font-family-property"
		font_size?:     #."font-size-property"
		font_weight?:   #."font-weight-property"
		border_width?:  #."border-width-property"
		border_color?:  #."border-color-property"

		// padding
		//
		// A padding of the bar
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-configuration
		padding?: matchN(0, [#."invalid-shorthand-property"]) & strings.MinRunes(1)

		// offset x
		//
		// A horizontal offset of the bar
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-configuration
		offset_x?: int

		// offset y
		//
		// A vertical offset of the bar
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-configuration
		offset_y?: int

		// border radius
		//
		// A border radius of the bar
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-configuration
		border_radius?:     int
		components_left?:   #components
		components_center?: #components
		components_right?:  #components
	})

	// windows rules
	//
	// Windows rule settings
	// https://github.com/glzr-io/glazewm?tab=readme-ov-file#window-rules
	window_rules?: list.UniqueItems() & [...close({
		command?: #command

		// match process name
		//
		// A process name to match
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#window-rules
		match_process_name?: strings.MinRunes(1)

		// match title
		//
		// A window title to match
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#window-rules
		match_title?: strings.MinRunes(1)

		// match class name
		//
		// A class name to match
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#window-rules
		match_class_name?: strings.MinRunes(1)
	})]

	#: "background-property": #color

	#: "border-color-property": #color

	// border width
	#: "border-width-property": matchN(0, [#."invalid-shorthand-property"]) & strings.MinRunes(1)

	#: "component.background-property": #."background-property"

	#: "component.border-color-property": #."border-color-property"

	#: "component.border-width-property": #."border-width-property"

	#: "component.font-family-property": #."font-family-property"

	#: "component.font-size-property": #."font-size-property"

	#: "component.font-weight-property": #."font-weight-property"

	#: "component.foreground-property": #."foreground-property"

	// margin
	//
	// A margin of the component
	// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-configuration
	#: "component.margin-property": matchN(0, [#."invalid-shorthand-property"]) & strings.MinRunes(1)

	#: "component.opacity-property": #."opacity-property"

	#: "component.padding-property": #."padding-property"

	// type
	//
	// A type of the component
	// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-configuration
	#: "component.type-property": strings.MinRunes(1) & =~"\\S"

	// font family
	#: "font-family-property": strings.MinRunes(1) & =~"^\\S+(\\s+\\S+)*$"

	#: "font-size-property": #length

	// font weight
	#: "font-weight-property": int & >=0

	#: "foreground-property": #color

	#: "invalid-shorthand-property": null | bool | number | =~"^\\s+$|\\spx\\s|\\spx$|^px" | [...] | {
		...
	}

	// opacity
	#: "opacity-property": >=0 & <=1

	// padding
	#: "padding-property": matchN(0, [#."invalid-shorthand-property"]) & strings.MinRunes(1)

	// binding
	//
	// A binding
	// https://github.com/glzr-io/glazewm?tab=readme-ov-file#keybindings
	#binding: matchN(0, [null | bool | number | =~"^\\s+$" | [...] | {
		...
	}]) & string

	// bindings
	//
	// Bindings
	// https://github.com/glzr-io/glazewm?tab=readme-ov-file#keybindings
	#bindings: list.UniqueItems() & [_, _, ...] & [...#binding]

	#color: =~"^\\S+$"

	// command
	//
	// A command
	// https://github.com/glzr-io/glazewm?tab=readme-ov-file#available-commands
	#command: matchN(0, [#."invalid-shorthand-property"]) & strings.MinRunes(1)

	// commands
	//
	// Commands
	// https://github.com/glzr-io/glazewm?tab=readme-ov-file#available-commands
	#commands: list.UniqueItems() & [_, _, ...] & [...#command]

	#components: null | bool | number | string | list.UniqueItems() & [_, ...] & [...matchN(12, [matchIf({
		type?: "clock"
		...
	}, close({
		type?:         #."component.type-property"
		margin?:       #."component.margin-property"
		padding?:      #."component.padding-property"
		opacity?:      #."component.opacity-property"
		background?:   #."component.background-property"
		foreground?:   #."component.foreground-property"
		font_family?:  #."component.font-family-property"
		font_size?:    #."component.font-size-property"
		font_weight?:  #."component.font-weight-property"
		border_width?: #."component.border-width-property"
		border_color?: #."component.border-color-property"

		// time formatting
		//
		// A time formatting of the 'Clock' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-clock
		time_formatting?: string
	}), _) & {
		...
	}, matchIf({
		type?: "battery"
		...
	}, close({
		type?:         #."component.type-property"
		margin?:       #."component.margin-property"
		padding?:      #."component.padding-property"
		opacity?:      #."component.opacity-property"
		background?:   #."component.background-property"
		foreground?:   #."component.foreground-property"
		font_family?:  #."component.font-family-property"
		font_size?:    #."component.font-size-property"
		font_weight?:  #."component.font-weight-property"
		border_width?: #."component.border-width-property"
		border_color?: #."component.border-color-property"

		// label draining
		//
		// A draining label of the 'Battery' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-battery
		label_draining?: string

		// label power saver
		//
		// A power saver label of the 'Battery' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-battery
		label_power_saver?: string

		// label charging
		//
		// A charging label of the 'Battery' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-battery
		label_charging?: string
	}), _) & {
		...
	}, matchIf({
		type?: "cpu"
		...
	}, close({
		type?:         #."component.type-property"
		margin?:       #."component.margin-property"
		padding?:      #."component.padding-property"
		opacity?:      #."component.opacity-property"
		background?:   #."component.background-property"
		foreground?:   #."component.foreground-property"
		font_family?:  #."component.font-family-property"
		font_size?:    #."component.font-size-property"
		font_weight?:  #."component.font-weight-property"
		border_width?: #."component.border-width-property"
		border_color?: #."component.border-color-property"

		// label
		//
		// A label for the 'CPU Usage' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-cpu-usage
		label?: string

		// refresh interval ms
		//
		// A refresh interval for the 'CPU Usage' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-cpu-usage
		refresh_interval_ms?: int & >=0
	}), _) & {
		...
	}, matchIf({
		type?: "gpu"
		...
	}, close({
		type?:         #."component.type-property"
		margin?:       #."component.margin-property"
		padding?:      #."component.padding-property"
		opacity?:      #."component.opacity-property"
		background?:   #."component.background-property"
		foreground?:   #."component.foreground-property"
		font_family?:  #."component.font-family-property"
		font_size?:    #."component.font-size-property"
		font_weight?:  #."component.font-weight-property"
		border_width?: #."component.border-width-property"
		border_color?: #."component.border-color-property"

		// label
		//
		// A label for the 'GPU Usage' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-gpu-usage
		label?: string

		// refresh interval ms
		//
		// A refresh interval for the 'GPU Usage' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-gpu-usage
		refresh_interval_ms?: int & >=0
	}), _) & {
		...
	}, matchIf({
		type?: "memory"
		...
	}, close({
		type?:         #."component.type-property"
		margin?:       #."component.margin-property"
		padding?:      #."component.padding-property"
		opacity?:      #."component.opacity-property"
		background?:   #."component.background-property"
		foreground?:   #."component.foreground-property"
		font_family?:  #."component.font-family-property"
		font_size?:    #."component.font-size-property"
		font_weight?:  #."component.font-weight-property"
		border_width?: #."component.border-width-property"
		border_color?: #."component.border-color-property"

		// label
		//
		// A label for the 'Memory Usage' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-memory-usage
		label?: string

		// refresh interval ms
		//
		// A refresh interval for the 'Memory Usage' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-memory-usage
		refresh_interval_ms?: int & >=0
	}), _) & {
		...
	}, matchIf({
		type?: "network"
		...
	}, close({
		type?:         #."component.type-property"
		margin?:       #."component.margin-property"
		padding?:      #."component.padding-property"
		opacity?:      #."component.opacity-property"
		background?:   #."component.background-property"
		foreground?:   #."component.foreground-property"
		font_family?:  #."component.font-family-property"
		font_size?:    #."component.font-size-property"
		font_weight?:  #."component.font-weight-property"
		border_width?: #."component.border-width-property"
		border_color?: #."component.border-color-property"

		// label no internet
		//
		// A label for the 'Network' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-network
		label_no_internet?: string

		// label ethernet
		//
		// An ethernet label for the 'Network' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-network
		label_ethernet?: string

		// label wifi strength 0
		//
		// A 0% strength WiFi label for the 'Network' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-network
		label_wifi_strength_0?: string

		// label wifi strength 25
		//
		// A 25% strength WiFi label for the 'Network' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-network
		label_wifi_strength_25?: string

		// label wifi strength 50
		//
		// A 50% strength WiFi label for the 'Network' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-network
		label_wifi_strength_50?: string

		// label wifi strength 75
		//
		// A 75% strength WiFi label for the 'Network' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-network
		label_wifi_strength_75?: string

		// label wifi strength 100
		//
		// A 100% strength WiFi label for the 'Network' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-network
		label_wifi_strength_100?: string
	}), _) & {
		...
	}, matchIf({
		type?: "volume"
		...
	}, close({
		type?:         #."component.type-property"
		margin?:       #."component.margin-property"
		padding?:      #."component.padding-property"
		opacity?:      #."component.opacity-property"
		background?:   #."component.background-property"
		foreground?:   #."component.foreground-property"
		font_family?:  #."component.font-family-property"
		font_size?:    #."component.font-size-property"
		font_weight?:  #."component.font-weight-property"
		border_width?: #."component.border-width-property"
		border_color?: #."component.border-color-property"

		// label low
		//
		// A low volume label for the 'Volume' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-volume
		label_low?: string

		// label medium
		//
		// A medium volume label for the 'Volume' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-volume
		label_medium?: string

		// label high
		//
		// A high volume label for the 'Volume' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-volume
		label_high?: string

		// label mute
		//
		// A no volume label for the 'Volume' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-volume
		label_mute?: string
	}), _) & {
		...
	}, matchIf({
		type?: "text file"
		...
	}, close({
		type?:         #."component.type-property"
		margin?:       #."component.margin-property"
		padding?:      #."component.padding-property"
		opacity?:      #."component.opacity-property"
		background?:   #."component.background-property"
		foreground?:   #."component.foreground-property"
		font_family?:  #."component.font-family-property"
		font_size?:    #."component.font-size-property"
		font_weight?:  #."component.font-weight-property"
		border_width?: #."component.border-width-property"
		border_color?: #."component.border-color-property"

		// file path
		//
		// A file path for the 'Text File' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-text-file
		file_path?: strings.MinRunes(1)
	}), _) & {
		...
	}, matchIf({
		type?: "weather"
		...
	}, close({
		type?:         #."component.type-property"
		margin?:       #."component.margin-property"
		padding?:      #."component.padding-property"
		opacity?:      #."component.opacity-property"
		background?:   #."component.background-property"
		foreground?:   #."component.foreground-property"
		font_family?:  #."component.font-family-property"
		font_size?:    #."component.font-size-property"
		font_weight?:  #."component.font-weight-property"
		border_width?: #."component.border-width-property"
		border_color?: #."component.border-color-property"

		// latitude
		//
		// A latitude for the 'Weather' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-weather
		latitude?: >=-90 & <=90

		// longitude
		//
		// A longitude for the 'Weather' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-weather
		longitude?: >=-180 & <=180

		// label
		//
		// A label for the 'Weather' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-weather
		label?: string

		// label sun
		//
		// A sun label for the 'Weather' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-weather
		label_sun?: string

		// label moon
		//
		// A moon label for the 'Weather' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-weather
		label_moon?: string

		// label cloud moon
		//
		// A cloud moon label for the 'Weather' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-weather
		label_cloud_moon?: string

		// label cloud sun
		//
		// A cloud sun label for the 'Weather' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-weather
		label_cloud_sun?: string

		// label cloud moon rain
		//
		// A cloud moon rain label for the 'Weather' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-weather
		label_cloud_moon_rain?: string

		// label cloud sun rain
		//
		// A cloud sun rain label for the 'Weather' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-weather
		label_cloud_sun_rain?: string

		// label cloud rain
		//
		// A cloud rain label for the 'Weather' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-weather
		label_cloud_rain?: string

		// label snow flake
		//
		// A snow flake label for the 'Weather' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-weather
		label_snow_flake?: string

		// label thunderstorm
		//
		// A thunderstorm label for the 'Weather' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-weather
		label_thunderstorm?: string

		// label cloud
		//
		// A cloud label for the 'Weather' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-weather
		label_cloud?: string
	}), _) & {
		...
	}, matchIf({
		type?: "image"
		...
	}, close({
		type?:         #."component.type-property"
		margin?:       #."component.margin-property"
		padding?:      #."component.padding-property"
		opacity?:      #."component.opacity-property"
		background?:   #."component.background-property"
		foreground?:   #."component.foreground-property"
		font_family?:  #."component.font-family-property"
		font_size?:    #."component.font-size-property"
		font_weight?:  #."component.font-weight-property"
		border_width?: #."component.border-width-property"
		border_color?: #."component.border-color-property"

		// source
		//
		// A source path for the 'Image' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-image
		source?: strings.MinRunes(1)
	}), _) & {
		...
	}, matchIf({
		type?: "system tray"
		...
	}, close({
		type?:         #."component.type-property"
		margin?:       #."component.margin-property"
		padding?:      #."component.padding-property"
		opacity?:      #."component.opacity-property"
		background?:   #."component.background-property"
		foreground?:   #."component.foreground-property"
		font_family?:  #."component.font-family-property"
		font_size?:    #."component.font-size-property"
		font_weight?:  #."component.font-weight-property"
		border_width?: #."component.border-width-property"
		border_color?: #."component.border-color-property"

		// label expand text
		//
		// An expand label for the 'System Tray' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-system-tray
		label_expand_text?: string

		// label collapse text
		//
		// An collapse label for the 'System Tray' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-system-tray
		label_collapse_text?: string
	}), _) & {
		...
	}, matchIf({
		type?: "music"
		...
	}, close({
		type?:         #."component.type-property"
		margin?:       #."component.margin-property"
		padding?:      #."component.padding-property"
		opacity?:      #."component.opacity-property"
		background?:   #."component.background-property"
		foreground?:   #."component.foreground-property"
		font_family?:  #."component.font-family-property"
		font_size?:    #."component.font-size-property"
		font_weight?:  #."component.font-weight-property"
		border_width?: #."component.border-width-property"
		border_color?: #."component.border-color-property"

		// label not playing
		//
		// A not playing label for the 'Music' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-music
		label_not_playing?: string

		// label paused
		//
		// A paused label for the 'Music' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-music
		label_paused?: string

		// label playing
		//
		// A playing label for the 'Music' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-music
		label_playing?: string

		// max title length
		//
		// A maximum title length for the 'Music' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-music
		max_title_length?: int & >=0

		// max artist length
		//
		// A maximum artist length for the 'Music' component
		// https://github.com/glzr-io/glazewm?tab=readme-ov-file#bar-component-music
		max_artist_length?: int & >=0
	}), _) & {
		...
	}]) & {
		type?:         #."component.type-property"
		margin?:       #."component.margin-property"
		padding?:      #."component.padding-property"
		opacity?:      #."component.opacity-property"
		background?:   #."component.background-property"
		foreground?:   #."component.foreground-property"
		font_family?:  #."component.font-family-property"
		font_size?:    #."component.font-size-property"
		font_weight?:  #."component.font-weight-property"
		border_width?: #."component.border-width-property"
		border_color?: #."component.border-color-property"
		...
	}] | {
		...
	}

	#empty: null | bool | number | =~"^\\s+$" | [...] | {
		...
	}

	#length: =~"^\\d+px$"
	...
}

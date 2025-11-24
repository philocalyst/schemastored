// gui structure
//
// GUI structure of Cinnamon extension
// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
package mypackage

import (
	"strings"
	"struct"
)

#Cinnamon_spice_settings: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://raw.githubusercontent.com/cinnamon-spice-settings.json")
	close({
		{[=~"\\S"]: matchN(14, [matchIf({
			type?: "checkbox", ...
		}, #."checkbox-definition" & {
			...
		}, _) & {
			...
		}, matchIf({
			type?: "entry", ...
		}, #."entry-definition" & {
			...
		}, _) & {
			...
		}, matchIf({
			type?: "colorchooser", ...
		}, #."colorchooser-definition" & {
			...
		}, _) & {
			...
		}, matchIf({
			type?: "keybinding", ...
		}, #."keybinding-definition" & {
			...
		}, _) & {
			...
		}, matchIf({
			type?: "radiogroup", ...
		}, #."radiogroup-definition" & {
			...
		}, _) & {
			...
		}, matchIf({
			type?: "filechooser", ...
		}, #."filechooser-definition" & {
			...
		}, _) & {
			...
		}, matchIf({
			type?: "iconfilechooser", ...
		}, #."iconfilechooser-definition" & {
			...
		}, _) & {
			...
		}, matchIf({
			type?: "combobox", ...
		}, #."combobox-definition" & {
			...
		}, _) & {
			...
		}, matchIf({
			type?: "spinbutton", ...
		}, #."spinbutton-definition" & {
			...
		}, _) & {
			...
		}, matchIf({
			type?: "scale", ...
		}, #."scale-definition" & {
			...
		}, _) & {
			...
		}, matchIf({
			type?: "generic", ...
		}, #."generic-definition" & {
			...
		}, _) & {
			...
		}, matchIf({
			type?: "header", ...
		}, #."header-definition" & {
			...
		}, _) & {
			...
		}, matchIf({
			type?: "separator", ...
		}, #."separator-definition" & {
			...
		}, _) & {
			...
		}, matchIf({
			type?: "button", ...
		}, #."button-definition" & {
			...
		}, _) & {
			...
		}]) & {
			type!: _, ...
		}}
	})

	// button
	//
	// A button widget
	// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
	#: "button-definition": close({
		type?:        #."type-property"
		description?: #."string-property-partial"
		tooltip?:     #."string-property-partial"
		callback?:    #."string-property-partial"

		// indent
		//
		// Whether to indent the button
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		indent?:     bool
		dependency?: #."string-property-partial"
	})

	// checkbox
	//
	// A checkbox widget
	// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
	#: "checkbox-definition": close({
		type?:        #."type-property"
		description?: #."string-property-partial"
		tooltip?:     #."string-property-partial"

		// default
		//
		// A default value of the checkbox
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		default?: bool

		// indent
		//
		// Whether to indent the checkbox
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		indent?:     bool
		dependency?: #."string-property-partial"
	})

	// color chooser
	//
	// A color chooser widget
	// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
	#: "colorchooser-definition": close({
		type?:        #."type-property"
		description?: #."string-property-partial"
		tooltip?:     #."string-property-partial"

		// default
		//
		// A default value of the color chooser
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		default?: strings.MinRunes(1)

		// indent
		//
		// Whether to indent the color chooser
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		indent?:     bool
		dependency?: #."string-property-partial"
	})

	// combobox
	//
	// A combobox widget
	// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
	#: "combobox-definition": close({
		type?:        #."type-property"
		description?: #."string-property-partial"
		tooltip?:     #."string-property-partial"

		// default
		//
		// A default value of the combobox from `options`
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		default?: bool | number | string

		// options
		//
		// Options of the the combobox
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		options?: struct.MinFields(1) & close({
			{[=~"\\S"]: bool | number | string}
		})

		// indent
		//
		// Whether to indent the combobox
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		indent?:     bool
		dependency?: #."string-property-partial"
	})

	// entry
	//
	// A text entry widget
	// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
	#: "entry-definition": close({
		type?:        #."type-property"
		description?: #."string-property-partial"
		tooltip?:     #."string-property-partial"

		// default
		//
		// A default value of the text entry
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		default?: string

		// indent
		//
		// Whether to indent the text entry
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		indent?:     bool
		dependency?: #."string-property-partial"
	})

	// file chooser
	//
	// A file chooser widget
	// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
	#: "filechooser-definition": close({
		type?:        #."type-property"
		description?: #."string-property-partial"
		tooltip?:     #."string-property-partial"

		// default
		//
		// A default value of the file chooser
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		default?: string

		// select directory
		//
		// Whether to allow select just directories for the the file
		// chooser
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		"select-dir"?: bool

		// indent
		//
		// Whether to indent the file chooser
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		indent?:     bool
		dependency?: #."string-property-partial"
	})

	// generic
	//
	// A header widget
	// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
	#: "generic-definition": close({
		type?:        #."type-property"
		description?: #."string-property-partial"
		tooltip?:     #."string-property-partial"

		// default
		//
		// A default value of the generic widget
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		default?: _

		// indent
		//
		// Whether to indent the generic widget
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		indent?:     bool
		dependency?: #."string-property-partial"
	})

	// header
	//
	// A header widget
	// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
	#: "header-definition": close({
		type?:        #."type-property"
		description?: #."string-property-partial"

		// indent
		//
		// Whether to indent the header
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		indent?:     bool
		dependency?: #."string-property-partial"
	})

	// icon file chooser
	//
	// An icon file chooser widget
	// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
	#: "iconfilechooser-definition": close({
		type?:        #."type-property"
		description?: #."string-property-partial"
		tooltip?:     #."string-property-partial"

		// default
		//
		// A default value of the icon file chooser
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		default?: string

		// indent
		//
		// Whether to indent the icon file chooser
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		indent?:     bool
		dependency?: #."string-property-partial"
	})

	// keybinding
	//
	// A keybinding widget
	// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
	#: "keybinding-definition": close({
		type?:        #."type-property"
		description?: #."string-property-partial"
		tooltip?:     #."string-property-partial"

		// default
		//
		// A default value of the keybinding
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		default?: string

		// indent
		//
		// Whether to indent the keybinding
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		indent?:     bool
		dependency?: #."string-property-partial"
	})

	// radiogroup
	//
	// A radiogroup widget
	// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
	#: "radiogroup-definition": close({
		type?:        #."type-property"
		description?: #."string-property-partial"
		tooltip?:     #."string-property-partial"

		// default
		//
		// A default value of the radiogroup from `options`
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		default?: number | string

		// options
		//
		// Options of the the radiogroup
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		options?: struct.MinFields(1) & close({
			{[=~"\\S"]: number | string}
		})

		// indent
		//
		// Whether to indent the radiogroup
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		indent?:     bool
		dependency?: #."string-property-partial"
	})

	// spinbutton
	//
	// A scale widget
	// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
	#: "scale-definition": close({
		type?:        #."type-property"
		description?: #."string-property-partial"
		tooltip?:     #."string-property-partial"

		// default
		//
		// A default value of the scale
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		default?: number

		// minimum
		//
		// A minimum value of the scale
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		min?: number

		// maximum
		//
		// A maximum value of the scale
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		max?: number

		// step
		//
		// A step value of the scale
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		step?: >0

		// indent
		//
		// Whether to indent the scale
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		indent?:     bool
		dependency?: #."string-property-partial"
	})

	// separator
	//
	// A separator widget
	// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
	#: "separator-definition": close({
		type?: #."type-property"

		// indent
		//
		// Whether to indent the separator
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		indent?:     bool
		dependency?: #."string-property-partial"
	})

	// spinbutton
	//
	// A spinbutton widget
	// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
	#: "spinbutton-definition": close({
		type?:        #."type-property"
		description?: #."string-property-partial"
		tooltip?:     #."string-property-partial"

		// default
		//
		// A default value of the spinbutton
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		default?: number

		// minimum
		//
		// A minimum value of the spinbutton
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		min?: number

		// maximum
		//
		// A maximum value of the spinbutton
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		max?: number

		// step
		//
		// A step value of the spinbutton
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		step?:  >0
		units?: #."string-property-partial"

		// indent
		//
		// Whether to indent the spinbutton
		// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
		indent?:     bool
		dependency?: #."string-property-partial"
	})

	#: "string-property-partial": strings.MinRunes(1) & =~"\\S"

	// type
	//
	// A type of the widget
	// https://projects.linuxmint.com/reference/git/cinnamon-tutorials/xlet-settings-ref.html
	#: "type-property": "checkbox" | "entry" | "colorchooser" | "keybinding" | "radiogroup" | "filechooser" | "iconfilechooser" | "combobox" | "spinbutton" | "scale" | "generic" | "header" | "separator" | "button"
}

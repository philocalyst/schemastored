// Adobe UXP plug-in manifest
package mypackage

import (
	"struct"
	"list"
)

#Uxp_manifest_5: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/uxp-manifest-5.json")
	close({
		// Plug-in ID
		//
		// A unique identifier for this plug-in. A globally unique ID may
		// be obtained from Adobe's Developer Distribution portal
		// https://developer.adobe.com/distribute/home
		id!: string

		// Plug-in name
		//
		// The name of this plug-in. It should match the project name from
		// Adobe's Developer Distribution portal
		name!: string

		// Plug-in version
		//
		// The current version number of this plug-in, in the format
		// "major.minor.patch", where "minor" and "patch" are optional
		version!: =~"^\\d{1,2}(\\.\\d{1,2})?(\\.\\d{1,2})?$"

		// Manifest version
		//
		// The version of this UXP manifest file (5)
		manifestVersion!: 5 & int

		// Main entry point
		//
		// Relative path to the plug-in initialization file, which must be
		// either a JavaScript program or an HTML document
		main?: string

		// Plug-in icons
		//
		// An icon representing the plug-in as a whole, adapted to
		// different themes. Must be of the "pluginList" species and
		// 24x24 in size
		icons?: [...matchN(2, [#iconDefinition, {
			species?: ["pluginList"]
			...
		}]) & {
			...
		}]

		// Host program
		//
		// The host program(s) this plug-in is intended to run on. An
		// array may only be provided during development; a single host
		// must be specified when submitting to the plug-in marketplace
		host?: matchN(1, [#hostDefinition, [...#hostDefinition]])

		// Entry points
		//
		// A list of commands and panels that this plug-in provides
		entrypoints!: [...matchN(1, [matchIf({
			type?: "command"
			...
		}, close({
			type?:  _
			id?:    _
			label?: _

			// Keyboard shortcut
			//
			// This feature is only available for Adobe XD plug-ins. The
			// keyboard shortcuts used to invoke this command, in the format
			// "(modifier)+(key)", with several modifiers allowed. Only
			// case-insensitive letters and numbers may be used for the key.
			// If the shortcut is already taken by the host app or another
			// plug-in, it will be ignored.
			shortcut?: {
				// macOS shortcut
				//
				// Modifiers may include "Cmd", "Ctrl", "Opt", "Alt", and "Shift".
				// The shortcut must contain "Cmd" or "Ctrl"
				mac?: matchN(2, [=~"^((Cmd|Ctrl|Opt|Alt|Shift)\\+)+[a-zA-Z0-9]$", =~"Cmd|Ctrl"])

				// Windows shortcut
				//
				// Modifiers may include "Ctrl", "Alt", and "Shift". The shortcut
				// must contain "Ctrl"
				win?: matchN(2, [=~"^((Ctrl|Alt|Shift)\\+)+[a-zA-Z0-9]$", =~"Ctrl"])
				...
			}
		}), _|_) & {
			...
		}, matchIf({
			type?: "panel"
			...
		}, close({
			type?:                  _
			id?:                    _
			label?:                 _
			minimumSize?:           #sizeSpecifier
			maximumSize?:           #sizeSpecifier
			preferredDockedSize?:   #sizeSpecifier
			preferredFloatingSize?: #sizeSpecifier

			// Panel icons
			//
			// The icon representing this panel, adapted to different themes.
			// Must be of the "toolbar" species and 23x23 in size
			icons?: [...matchN(2, [#iconDefinition, {
				species?: ["toolbar"]
				...
			}]) & {
				...
			}]
			shortcut?: _|_
		}), _|_) & {
			...
		}, {
			type?: matchN(0, ["command" | "panel"])
			...
		}]) & {
			// Entry point type
			type!: "command" | "panel"

			// Entry point ID
			//
			// A unique identifier associated with this entry point
			id!: string

			// Entry point label
			//
			// A textual label associated with this entry point that will be
			// displayed to the user
			label!: matchN(1, [string, #localizedString])
			...
		}]
		requiredPermissions?: close({
			// Network access
			//
			// Allows the plug-in to access the network
			network?: close({
				// Allowed domain names
				//
				// A list of host names that the plug-in may send requests to, or
				// "all"
				domains!: matchN(1, [[...string], "all"])
			})

			// Clipboard access
			//
			// Allows the plug-in to access the clipboard
			clipboard?: matchN(1, ["read", "readAndWrite"])

			// Local file system access
			//
			// Allows the plug-in to access the local file system
			localFileSystem?: matchN(1, ["plugin", "request", "fullAccess"])

			// Process launching
			//
			// Allows the plug-in to launch external processes through
			// associated schemes and file extensions
			launchProcess?: close({
				// Allowed URI schemes
				//
				// A list of URI schemes that the plug-in may launch
				schemes!: [...string]

				// Allowed file extensions
				//
				// A list of allowed file extensions that the plug-in may launch
				// when using the "file://" schema
				extensions!: [...string]
			})

			// String-based evaluation
			//
			// Allows the plug-in to evaluate code from strings, including
			// JavaScript eval() and HTML inline event handlers
			allowCodeGenerationFromStrings?: bool

			// Inter-plugin communication
			//
			// Allows the plug-in to communicate with other plug-ins
			ipc?: close({
				// Enables this permission
				enablePluginCommunication!: bool
			})

			// WebView support
			//
			// This feature is only available from UXP 6.0. Allows the plug-in
			// to use WebViews
			// https://developer.adobe.com/photoshop/uxp/2022/guides/uxp_guide/uxp-misc/manifest-v5/#webviews
			webview?: close({
				// Enables this permission
				allow!: "yes"

				// Allowed domain names
				//
				// A list of host names that the plug-in may request within
				// WebViews
				domains!: [...string]
			})

			// User identification
			//
			// This feature is only available from UXP 7.3. Allows the plug-in
			// to identify the current user's Creative Cloud account
			// https://developer.adobe.com/photoshop/uxp/2022/guides/uxp_guide/uxp-misc/manifest-v5/#guid
			enableUserInfo?: bool
		})

		// Experimental feature flags
		//
		// Enables specific experimental features for this plug-in
		// https://developer.adobe.com/indesign/uxp/plugins/concepts/manifest/#featureflags
		featureFlags?: {
			// Enable Spectrum Web Components
			//
			// Enables the usage of Spectrum Web Components as custom HTML
			// elements
			// https://developer.adobe.com/photoshop/uxp/2022/uxp-api/reference-spectrum/swc/
			enableSWCSupport?: bool

			// Enable CSS variables for "fill" attribute
			//
			// Enables the usage of CSS variables (custom attributes) for the
			// "fill" attribute in SVG elements
			enableFillAsCustomAttribute?: bool
			...
		}

		// Localized strings
		//
		// Specifies a set of localized strings that may be reused in
		// other parts of the manifest file by specifying the string name
		// as a value (for example "'label': 'my-string'"), such as panel
		// menus and command names
		// https://developer.adobe.com/indesign/uxp/plugins/concepts/manifest/#stringsdefinition
		strings?: [string]: #localizedString
	})

	#hostDefinition: matchIf({
		app?: "PS"
		...
	}, close({
		app?:        _
		minVersion?: _
		maxVersion?: _

		// Host-specific information
		//
		// Photoshop-specific configuration for executing this plug-in
		// https://developer.adobe.com/photoshop/uxp/2022/guides/uxp_guide/uxp-misc/manifest-v4/photoshop-manifest/
		data?: struct.MinFields(1) & close({
			// UXP interface version
			//
			// Specifies the execution model for plug-in actions that modify
			// the document state
			// https://developer.adobe.com/photoshop/uxp/2022/guides/uxp_guide/uxp-misc/manifest-v4/photoshop-manifest/#apiversion
			apiVersion?: matchN(1, [1, 2]) & int

			// Plug-in initialization event
			//
			// Specifies at which point the plug-in is initialized
			// https://developer.adobe.com/photoshop/uxp/2022/guides/uxp_guide/uxp-misc/manifest-v4/photoshop-manifest/#loadevent
			loadEvent?: matchN(1, ["use", "startup"])

			// Enable recording actions for panel menus
			//
			// Determines whether panel menu items may be recorded into an
			// action by the user
			// https://developer.adobe.com/photoshop/uxp/2022/guides/uxp_guide/uxp-misc/manifest-v4/photoshop-manifest/#enablemenurecording
			enableMenuRecording?: bool
		})
	}), close({
		app?:        _
		minVersion?: _
		maxVersion?: _
	})) & {
		// App
		//
		// The host program
		app!: matchN(1, ["PS", "ID", "XD"])

		// Minimum version
		//
		// The minimum host version required to run this plug-in. At least
		// two segments must be specified
		minVersion!: =~"^\\d{1,2}\\.\\d{1,2}(\\.\\d{1,2})?$"

		// Maximum version
		//
		// The maximum host version supported by this plug-in. At least
		// two segments ("x.y") must be specified
		maxVersion?: =~"^\\d{1,2}\\.\\d{1,2}(\\.\\d{1,2})?$"
		...
	}

	#iconDefinition: close({
		// Icon width
		//
		// The icon width in logical pixels
		width!: int & >=1

		// Icon height
		//
		// The icon's height in logical pixels
		height!: int & >=1

		// Base icon path
		//
		// Relative base path of the icon files, excluding the "@1x" scale
		// descriptor. For example, use "icons/icons.png" for the true
		// file names "icons/icons@1x.png" and "icons/icons@2x.png"
		path!: string

		// Available icon scales
		//
		// A list of image scales provided. The image file names must
		// suffix the base name with "@(scale)x"; for example,
		// "icons/icon@1x.png" and "icons/icon@2x.png" for scales [1, 2]
		scale?: list.UniqueItems() & [...number] & [_, ...]

		// Supported themes
		//
		// A list of user interface themes that contrast well enough with
		// this icon
		theme?: matchN(1, [list.UniqueItems() & [_, ...] & [..."lightest" | "light" | "dark" | "darkest"], ["all"]])

		// Icon species
		//
		// Specifies the contexts in which this icon should be displayed
		species?: matchN(1, [["generic"], ["toolbar"], ["pluginList"]])
	})

	// Specifies a localized text string
	#localizedString: {
		// Default string
		//
		// The default string in case the user's language is unsupported
		default!: string
		{[!~"^(default)$"]: string}
	}

	#sizeSpecifier: close({
		// The width dimension in pixels
		width!: int & >=1

		// The height dimension in pixels
		height!: int & >=1
	})
}

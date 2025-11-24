// JSON schema for Microsoft Band manifests
package mypackage

import (
	"strings"
	"struct"
	"net"
)

#Band_manifest: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/band-manifest.json")

	// Defines the contract between the web tile developer and the
	// Microsoft Health app. It must be set to 1 for the current
	// release.
	manifestVersion!: 1

	// Defines the name of the web tile.
	name!: strings.MaxRunes(21)

	// Provides description about the web tile.
	description?: strings.MaxRunes(100)

	// Indicates the version number of the web tile which will not be
	// shown to users.
	version?: number

	// Indicates the web tile version as shown to users. If not
	// provided, it displays the version.
	versionString?: strings.MaxRunes(10)

	// Specifies the author of the web tile.
	author?: strings.MaxRunes(50)

	// Specifies the organization associated with the web tile.
	organization?: strings.MaxRunes(100)

	// Provides contact info of the web tile author. Used for
	// administrative purposes and analytics by Microsoft Band team.
	contactEmail?: strings.MaxRunes(100)

	// Specifies the location of the large tile icon.
	tileIcon!: {
		"46"!: #icon
		...
	}

	// Specifies the location of the small tile icon. If not provided,
	// the badging functionality is not enabled.
	badgeIcon?: {
		"24"!: #icon
		...
	}

	// Specifies the custom theme colors for the web tile.
	tileTheme?: {
		base?:         #color
		highlight?:    #color
		lowlight?:     #color
		secondary?:    #color
		highcontrast?: #color
		muted?:        #color
		...
	}

	// Specifies the desired data refresh interval, in minutes.
	// Refresh intervals shorter than 15 will not be honored. If not
	// provided, it defaults to 30.
	refreshIntervalMinutes?: int & >=15

	// Each web tile must refer to one or more web resources. Each
	// resource object describes a web data from which content for
	// the tile will be extracted.
	resources!: [...#resource]

	// All PNG icons used by the tile within its pages must be
	// provided here.
	icons?: struct.MaxFields(8) & {
		[string]: #icon
	}

	// Each tile consists of one or more pages, as described by the
	// objects in this array. Each page object specifies the layout
	// and content of the page.
	pages!: [...#page]

	// Creates notification that gets delivered when certain
	// conditions are detected in the new web data.
	notifications?: [...#notification]

	// The format of the color values is 'RRGGBB' where RR is the hex
	// value for red, GG for green, and BB for blue.
	#color: =~"^[A-Fa-f0-9]{6}$"

	// If set, then must be set to 'true' for this release
	#condition: "true"

	// The numeric id of the icon layout element based on the
	// predefined layout selected.
	#elementId: "1" | "2" | "3" | "11" | "12" | "21" | "22" | "31" | "32"

	#icon: =~"\\.png$"

	#iconBinding: {
		elementId!: #elementId

		// For this release, this must contain an array with a single
		// 'condition' object whose 'condition' is true, and whose 'icon'
		// member specifies the name of the icon to be used.
		conditions!: [...{
			condition?: #condition

			// The name of the icon as specified in the 'icons' node.
			icon?: string
			...
		}]
		...
	}

	#notification: {
		// The condition to be evaluated to determine whether to trigger
		// the notification. The conditional expression has the syntax
		// '<Operand1> <Operator> <Operand2>' or 'true'.
		condition!: string

		// The text to use for the notification title. If longer than 20
		// characters, it will be truncated.
		title!: string

		// The text to use for the notification body. If longer than 20
		// characters, it will be truncated.
		body?: string
		...
	}

	#page: null | bool | number | string | [...] | {
		// The name of the layout for the page. The layout name should
		// refer to one of the predefined page layouts.
		layout!:    "MSBand_ScrollingText" | "MSBand_NoScrollingText" | "MSBand_SingleMetric" | "MSBand_SingleMetricWithIcon" | "MSBand_MetricsWithIcons" | "MSBand_SingleMetricWithSecondary"
		condition?: #condition

		// Similar to textBindings, but used to select one of the web tile
		// icons in icons list for each icon in the page. If there are no
		// icon elements on the page, this member may be omitted.
		iconBindings?: [_, ...] & [...#iconBinding]

		// An array of objects corresponding to each page element that
		// contains string content. Each binding object provides the
		// numeric id of the page element based on the predefined layout
		// selected, and the string value that it should contain.
		textBindings?: [_, ...] & [...#textBinding]
		...
	}

	#resource: {
		// The URL to be referenced. For resources that require
		// authentication, the URL must be HTTPS.
		url!: net.AbsURL

		// Specifies the kind of web resource being accessed. Permitted
		// values are 'Simple' and 'Feed'.
		style!: =~"^([sS]imple|[fF]eed)$"

		// This member specifies how to extract content from the web
		// response.
		content!: struct.MinFields(1) & {
			[string]: string
		}
		...
	}

	#textBinding: null | bool | number | string | [...] | {
		elementId!: #elementId
		value!:     string
		...
	}
	...
}

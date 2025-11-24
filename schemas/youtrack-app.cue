// JetBrains YouTrack App Manifest Schema
//
// Schema for the JetBrains YouTrack app manifest file
package mypackage

import (
	"list"
	"strings"
)

#Youtrack_app: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/youtrack-app.json")

	// The URL for the JSON schema that defines the structure of the
	// manifest file.
	$schema?: string

	// The prefix for AI tool names in the app. The prefix is intended
	// to separate the custom tools from the YouTrack predefined
	// tools and avoid name collisions with other apps. If not set,
	// the app name will be used as a prefix.
	aiToolPrefix?: =~"^[A-Za-z0-9._-]+$"

	// The name of the app. This is used as a unique identifier in
	// YouTrack.
	name!: =~"^[a-z0-9-_.~]+$"

	// The title of the app. This is a user-friendly name that is
	// shown in the JetBrains Marketplace and the YouTrack UI.
	title?: string

	// The description of the app. You can see this description in the
	// app details on the Apps administration page.
	description?: string
	version?:     #semver

	// An object that contains the description of the app vendor.
	vendor?: {
		name!:  string
		url?:   #url
		email?: string
		...
	}
	icon?:               #icon
	iconDark?:           #icon
	minYouTrackVersion?: #semver
	maxYouTrackVersion?: #semver

	// A description of changes available in a specific version of the
	// app. This information is only displayed in the JetBrains
	// Marketplace.
	changeNotes?: string
	url?:         #url
	visual?:      bool

	// An array of widget objects included in the app. Each widget
	// represents a frontend extension.
	widgets?: [_, ...] & [...matchN(4, [matchIf({
		extensionPoint!: "HELPDESK_CHANNEL"
		...
	}, {
		description!: _
		iconPath!:    _
		...
	}, _) & {
		...
	}, matchIf(matchN(0, [matchN(>=1, [null | bool | number | string | [...] | {
		extensionPoint!: "MARKDOWN"
		...
	}, null | bool | number | string | [...] | {
		extensionPoint!: "DASHBOARD_WIDGET"
		...
	}])]) & {
		...
	}, {
		expectedDimensions?: #expectedDimensions
		...
	}, {
		settingsSchemaPath?: #settingsSchemaPath
		...
	}) & {
		...
	}, matchIf({
		extensionPoint!: "MARKDOWN"
		...
	}, {
		defaultDimensions?: #defaultDimensions
		...
	}, _) & {
		...
	}, matchIf({
		extensionPoint!: "DASHBOARD_WIDGET"
		...
	}, {
		defaultDimensions?: #defaultDimensions
		...
	}, _) & {
		...
	}]) & {
		// The unique key identifier of the widget. This is a mandatory
		// field that must be unique within the app.
		key!: =~"^[a-z0-9-_.~]+$"

		// The name of the widget shown in the app settings in YouTrack.
		name!: string

		// The path to the index.html file that defines the content and
		// structure of the widget. The path is relative to the widgets
		// folder inside the app package.
		indexPath!: =~".*index\\.html(\\?.*)?$"

		// The location in the YouTrack UI where the widget will be
		// embedded.
		extensionPoint!: #extensionPoints & string & string

		// The description of the widget.
		description?: string
		iconPath?:    #icon

		// The set of permissions required to view and use the widget.
		// Depending on the app scope, these permissions can be required
		// at the global or project level.
		"permissions:"?: list.UniqueItems() & [_, ...] & [...#permissions]
		...
	}]

	// The default width and height of the widget.
	#defaultDimensions: {
		...
	}

	// The expected dimensions of the widget in pixels. YouTrack will
	// try to display the widget according to these dimensions if the
	// monitor settings allow.
	#expectedDimensions: {
		width?:  int
		height?: int
		...
	}

	#extensionPoints: "ADMINISTRATION_MENU_ITEM" | "ARTICLE_ABOVE_ACTIVITY_STREAM" | "ARTICLE_BELOW_SUMMARY" | "ARTICLE_OPTIONS_MENU_ITEM" | "DASHBOARD_WIDGET" | "HELPDESK_CHANNEL" | "ISSUE_ABOVE_ACTIVITY_STREAM" | "ISSUE_BELOW_SUMMARY" | "ISSUE_FIELD_PANEL_FIRST" | "ISSUE_FIELD_PANEL_LAST" | "ISSUE_OPTIONS_MENU_ITEM" | "MAIN_MENU_ITEM" | "MARKDOWN" | "PROJECT_SETTINGS" | "USER_CARD" | "USER_PROFILE_SETTINGS"

	#fractionValue: =~"^[1-9]\\d*fr$"

	#icon: =~".*\\.(svg|png|jpg|jpeg|ico)$"

	#permissions: "READ_PROJECT_BASIC" | "CREATE_PROJECT" | "READ_PROJECT" | "UPDATE_PROJECT" | "DELETE_PROJECT" | "READ_USERGROUP" | "CREATE_USERGROUP" | "UPDATE_USERGROUP" | "DELETE_USERGROUP" | "READ_ORGANIZATION" | "UPDATE_ORGANIZATION" | "CREATE_ORGANIZATION" | "DELETE_ORGANIZATION" | "UPDATE_PROFILE" | "READ_USER_BASIC" | "READ_USER" | "UPDATE_USER" | "CREATE_USER" | "DELETE_USER" | "READ_ROLE" | "MANAGE_ROLE" | "ADMIN_READ_APP" | "ADMIN_UPDATE_APP" | "READ_ISSUE" | "PRIVATE_READ_ISSUE" | "UPDATE_ISSUE" | "CREATE_ISSUE" | "DELETE_ISSUE" | "LINK_ISSUE" | "PRIVATE_UPDATE_ISSUE" | "APPLY_COMMANDS_SILENTLY" | "VIEW_WATCHERS" | "UPDATE_WATCHERS" | "VIEW_VOTERS" | "CREATE_ATTACHMENT_ISSUE" | "UPDATE_ATTACHMENT_ISSUE" | "DELETE_ATTACHMENT_ISSUE" | "CREATE_COMMENT" | "READ_COMMENT" | "UPDATE_COMMENT" | "DELETE_COMMENT" | "UPDATE_NOT_OWN_COMMENT" | "DELETE_NOT_OWN_COMMENT" | "READ_HIDDEN_STUFF" | "CREATE_WATCH_FOLDER" | "UPDATE_WATCH_FOLDER" | "DELETE_WATCH_FOLDER" | "SHARE_WATCH_FOLDER" | "READ_WORK_ITEM" | "UPDATE_WORK_ITEM"

	#pixelOrPercentValue: =~"^(\\d+px|\\d+%$)"

	#semver: strings.MinRunes(5) & strings.MaxRunes(14) & =~"^(?:0|[1-9]\\d*)\\.(?:0|[1-9]\\d*)\\.(?:0|[1-9]\\d*)$"

	// The path to the JSON file that stores the settings scheme for
	// Markdown and dashboard widgets.
	#settingsSchemaPath: =~".*\\.json$"

	#url: strings.MinRunes(1) & strings.MaxRunes(255)
	...
}

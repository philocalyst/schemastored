// Slack app manifest
//
// A manifest file for a Slack app, as described on this page:
// https://api.slack.com/reference/manifests
package mypackage

import (
	"strings"
	"list"
)

#Slack_app_manifest: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/slack-app-manifest.json")
	close({
		// Settings that describe the manifest.
		// https://api.slack.com/reference/manifests#metadata
		"_metadata"?: close({
			// An integer that specifies the major version of the manifest
			// schema to target.
			major_version?: int

			// An integer that specifies the minor version of the manifest
			// schema to target.
			minor_version?: int
		})

		// Settings that describe parts of an app's appearance within
		// Slack. If you're distributing the app via the App Directory,
		// read our listing guidelines to pick the best values for these
		// settings.
		// https://api.slack.com/reference/manifests#display
		display_information!: close({
			// The name of the app.
			name!: strings.MaxRunes(35)

			// A short description of the app for display to users.
			description?: strings.MaxRunes(140)

			// A longer version of the description of the app.
			long_description?: strings.MaxRunes(4000)

			// A hex color value that specifies the background color used on
			// hovercards that display information about your app. Can be
			// 3-digit (#000) or 6-digit (#000000) hex values. Once an app
			// has set a background color value, it cannot be removed, only
			// updated.
			background_color?: =~"^#(?:[\\da-fA-F]{3}){1,2}$"
		})

		// Settings section of the app config pages.
		// https://api.slack.com/reference/manifests#settings
		settings?: close({
			// IP addresses that conform to the Allowed IP Ranges feature
			allowed_ip_address_ranges?: [...string]

			// Events API configuration for the app.
			event_subscriptions?: close({
				// The full https URL that acts as the Events API request URL. If
				// set, you'll need to manually verify the Request URL in the App
				// Manifest section of App Management.
				request_url?: string

				// The event types you want to the app to subscribe to.
				bot_events?: list.MaxItems(100) & [...string]

				// The event types you want to the app to subscribe to on behalf
				// of authorized users.
				user_events?: list.MaxItems(100) & [...string]
			})

			// Interactivity configuration for the app.
			interactivity?: close({
				// Whether or not interactivity features are enabled.
				is_enabled!: bool

				// The full https URL that acts as the interactive Request URL.
				request_url?: string

				// The full https URL that acts as the interactive Options Load
				// URL.
				message_menu_options_url?: string
			})

			// Whether or not org-wide deploy is enabled.
			org_deploy_enabled?: bool

			// Whether or not Socket Mode is enabled.
			socket_mode_enabled?: bool

			// Whether or not token rotation is enabled for access tokens.
			token_rotation_enabled?: bool
		})

		// Features section of the app config pages.
		// https://api.slack.com/reference/manifests#features
		features?: close({
			// App Home configuration.
			app_home?: close({
				// Whether or not the Home tab is enabled.
				home_tab_enabled?: bool

				// Whether or not the Messages tab in your App Home is enabled.
				messages_tab_enabled?: bool

				// Whether or not the users can send messages to your app in the
				// Messages tab of your App Home.
				messages_tab_read_only_enabled?: bool
			})

			// Bot user configuration.
			bot_user?: close({
				// The display name of the bot user. Allowed characters: a-z, 0-9,
				// -, _, and .
				display_name!: strings.MaxRunes(80) & =~"^[\\w\\-.]+$"

				// Whether or not the bot user will always appear to be online.
				always_online?: bool
			})

			// Shortcuts configuration.
			shortcuts?: [...close({
				// The name of the shortcut.
				name!: string

				// The callback_id of this shortcut.
				callback_id!: strings.MaxRunes(255)

				// A short description of this shortcut.
				description!: strings.MaxRunes(150)

				// Specifies which type of shortcut is being described.
				type!: "message" | "global"
			})]

			// Slash commands configuration.
			slash_commands?: [...close({
				// The actual slash command. Should include the leading /
				// character
				command!: strings.MaxRunes(32) & =~"^/.*$"

				// A description of the slash command that will be displayed to
				// users.
				description!: strings.MaxRunes(2000)

				// Whether or not channels, users, and links typed with the slash
				// command should be escaped.
				should_escape?: bool

				// The full https URL that acts as the slash command's request
				// URL.
				url?: string

				// A short usage hint about the slash command for users.
				usage_hint?: strings.MaxRunes(1000)
			})]

			// Valid unfurl domains to register. Please consult the unfurl
			// docs for a list of domain requirements.
			unfurl_domains?: list.MaxItems(5) & [...string]

			// Workflow steps configuration.
			workflow_steps?: list.MaxItems(10) & [...close({
				// The name of the workflow step.
				name!: strings.MaxRunes(50)

				// The callback_id of the workflow step.
				callback_id!: strings.MaxRunes(50)
			})]
		})

		// OAuth configuration for the app.
		// https://api.slack.com/reference/manifests#oauth
		oauth_config?: close({
			// OAuth redirect URLs.
			redirect_urls?: list.MaxItems(1000) & [...string]

			// Permission scopes configuration.
			scopes?: close({
				// Bot scopes to request upon app installation.
				bot?: list.MaxItems(255) & [...string]

				// User scopes to request upon app installation.
				user?: list.MaxItems(255) & [...string]
			})
		})
	})
}

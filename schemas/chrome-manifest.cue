// JSON schema for Google Chrome extension manifest files
package mypackage

import (
	"list"
	"strings"
	"struct"
)

#Chrome_manifest: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/chrome-manifest.json")
	matchIf({
		manifest_version?: 3
		...
	}, {
		// The background page is an HTML page that runs in the extension
		// process. It exists for the lifetime of your extension, and
		// only one instance of it at a time is active.
		background?: {
			// The service worker js file.
			service_worker?: string
			type?:           "module"
			page?:           _
			if page != _|_ {
				matchN(0, [null | bool | number | string | [...] | {
					scripts!: _
					...
				}])
			}
			scripts?: _
			if scripts != _|_ {
				matchN(0, [null | bool | number | string | [...] | {
					page!: _
					...
				}])
			}
			{}
			...
		}
		host_permissions?: #permissions
		action?:           #action_v3
		content_security_policy?: {
			extension_pages?: #content_security_policy
			sandbox?:         #content_security_policy
			...
		}

		// An array of objects that declare resource access rules. Each
		// object maps an array of extension resources to an array of
		// URLs and/or extension IDs that can access those resources.
		web_accessible_resources?: list.UniqueItems() & [_, ...] & [...#web_resource]
		browser_action?: _
		if browser_action != _|_ {
			matchN(0, [null | bool | number | string | [...] | {
				browser_action!: _
				...
			}])
		}
		page_action?: _
		if page_action != _|_ {
			matchN(0, [null | bool | number | string | [...] | {
				page_action!: _
				...
			}])
		}
		{}
		...
	}, {
		// The background page is an HTML page that runs in the extension
		// process. It exists for the lifetime of your extension, and
		// only one instance of it at a time is active.
		background?: {
			// When false, makes the background page an event page (loaded
			// only when needed).
			persistent?: bool
			"page"?:     #page
			"scripts"?:  #scripts
			page?:       _
			if page != _|_ {
				matchN(0, [null | bool | number | string | [...] | {
					scripts!: _
					...
				}])
			}
			scripts?: _
			if scripts != _|_ {
				matchN(0, [null | bool | number | string | [...] | {
					page!: _
					...
				}])
			}
			{}
			...
		}
		"browser_action"?:        #action_v2
		"page_action"?:           #action_v2
		content_security_policy?: #content_security_policy

		// An array of strings specifying the paths (relative to the
		// package root) of packaged resources that are expected to be
		// usable in the context of a web page.
		web_accessible_resources?: list.UniqueItems() & [_, ...] & [...#uri]
		page_action?: _
		if page_action != _|_ {
			matchN(0, [null | bool | number | string | [...] | {
				browser_action!: _
				...
			}])
		}
		browser_action?: _
		if browser_action != _|_ {
			matchN(0, [null | bool | number | string | [...] | {
				page_action!: _
				...
			}])
		}
		{}
		...
	}) & {
		content_scripts?: _
		if content_scripts != _|_ {
			matchN(0, [null | bool | number | string | [...] | {
				script_badge!: _
				...
			}])
		}
		script_badge?: _
		if script_badge != _|_ {
			matchN(0, [null | bool | number | string | [...] | {
				content_scripts!: _
				...
			}])
		}
		{}

		// One integer specifying the version of the manifest file format
		// your package requires.
		manifest_version!: 2 | 3

		// The name of the extension
		name!:    strings.MaxRunes(45)
		version!: #version_string

		// Specifies the subdirectory of _locales that contains the
		// default strings for this extension.
		default_locale?: string

		// A plain text description of the extension
		description?: strings.MaxRunes(132)

		// One or more icons that represent the extension, app, or theme.
		// Recommended format: PNG; also BMP, GIF, ICO, JPEG.
		icons?: struct.MinFields(1) & {
			"16"?:  #icon
			"48"?:  #icon
			"128"?: #icon
			"256"?: #icon
			...
		}

		// Override pages are a way to substitute an HTML file from your
		// extension for a page that Google Chrome normally provides.
		chrome_url_overrides?: struct.MaxFields(1) & close({
			bookmarks?: #page
			history?:   #page
			newtab?:    #page
		})

		// Use the commands API to add keyboard shortcuts that trigger
		// actions in your extension, for example, an action to open the
		// browser action or send a command to the extension.
		commands?: {
			{[=~".*"]: #command}

			{[=~"^_execute_browser_action$"]: #command}

			{[=~"^_execute_page_action$"]: #command}
			...
		}

		// Content scripts are JavaScript files that run in the context of
		// web pages.
		"content_scripts"?: list.UniqueItems() & [_, ...] & [...close({
			// Specifies which pages this content script will be injected
			// into.
			matches!: list.UniqueItems() & [_, ...] & [...#match_pattern]

			// Excludes pages that this content script would otherwise be
			// injected into.
			exclude_matches?: list.UniqueItems() & [...#match_pattern]

			// The list of CSS files to be injected into matching pages. These
			// are injected in the order they appear in this array, before
			// any DOM is constructed or displayed for the page.
			css?: list.UniqueItems() & [...#uri]
			js?: #scripts

			// The JavaScript world for a script to execute within.
			world?: "ISOLATED" | "MAIN"

			// Controls when the files in js are injected.
			run_at?: "document_start" | "document_end" | "document_idle"

			// Controls whether the content script runs in all frames of the
			// matching page, or only the top frame.
			all_frames?: bool

			// Applied after matches to include only those URLs that also
			// match this glob. Intended to emulate the @include Greasemonkey
			// keyword.
			include_globs?: list.UniqueItems() & [...#glob_pattern]

			// Applied after matches to exclude URLs that match this glob.
			// Intended to emulate the @exclude Greasemonkey keyword.
			exclude_globs?: list.UniqueItems() & [...#glob_pattern]

			// Whether to insert the content script on about:blank and
			// about:srcdoc.
			match_about_blank?: bool
		})]
		devtools_page?: #page

		// Declares which extensions, apps, and web pages can connect to
		// your extension via runtime.connect and runtime.sendMessage.
		externally_connectable?: close({
			ids?: [...string]
			matches?: [...string]

			// Indicates that the extension would like to make use of the TLS
			// channel ID of the web page connecting to it. The web page must
			// also opt to send the TLS channel ID to the extension via
			// setting includeTlsChannelId to true in runtime.connect's
			// connectInfo or runtime.sendMessage's options.
			accepts_tls_channel_id?: bool
		})

		// You can use this API to enable users to upload files to your
		// website.
		file_browser_handlers?: [_, ...] & [...close({
			// Used by event handling code to differentiate between multiple
			// file handlers
			id!: string

			// What the button will display.
			default_title!: string

			// Filetypes to match.
			file_filters!: [_, ...] & [...string]
		})]
		homepage_url?: #uri

		// Specify how this extension will behave if allowed to run in
		// incognito mode.
		incognito?: "spanning" | "split" | "not_allowed"

		// Allows your extension to handle keystrokes, set the
		// composition, and manage the candidate window.
		input_components?: [...close({
			name!:        string
			type!:        string
			id!:          string
			description!: string
			language!:    string
			layouts!: [...]
		})]

		// This value can be used to control the unique ID of an
		// extension, app, or theme when it is loaded during development.
		key?:                    string
		minimum_chrome_version?: #version_string

		// One or more mappings from MIME types to the Native Client
		// module that handles each type.
		nacl_modules?: list.UniqueItems() & [_, ...] & [...close({
			path!:      #uri
			mime_type!: #mime_type
		})]

		// Use the Chrome Identity API to authenticate users: the
		// getAuthToken for users logged into their Google Account and
		// the launchWebAuthFlow for users logged into a non-Google
		// account.
		oauth2?: close({
			// You need to register your app in the Google APIs Console to get
			// the client ID.
			client_id!: string
			scopes!: [_, ...] & [...string]
		})

		// Whether the app or extension is expected to work offline. When
		// Chrome detects that it is offline, apps with this field set to
		// true will be highlighted on the New Tab page.
		offline_enabled?: bool

		// The omnibox API allows you to register a keyword with Google
		// Chrome's address bar, which is also known as the omnibox.
		omnibox?: close({
			// The keyword that will trigger your extension.
			keyword!: string
		})
		optional_permissions?: #permissions
		options_page?:         #page

		// To allow users to customize the behavior of your extension, you
		// may wish to provide an options page. If you do, an Options
		// link will be shown on the extensions management page at
		// chrome://extensions which opens a dialogue containing your
		// options page.
		options_ui?: {
			// The path to your options page, relative to your extension's
			// root.
			page!: string

			// If true, a Chrome user agent stylesheet will be applied to your
			// options page. The default value is false, but we recommend you
			// enable it for a consistent UI with Chrome.
			chrome_style?: bool

			// If true, your extension's options page will be opened in a new
			// tab rather than embedded in chrome://extensions. The default
			// is false, and we recommend that you don't change it. This is
			// only useful to delay the inevitable deprecation of the old
			// options UI! It will be removed soon, so try not to use it. It
			// will break.
			open_in_tab?: bool
			...
		}
		permissions?: #permissions

		// Technologies required by the app or extension. Hosting sites
		// such as the Chrome Web Store may use this list to dissuade
		// users from installing apps or extensions that will not work on
		// their computer.
		requirements?: close({
			// Indicates if an app or extension requires NPAPI to run. This
			// requirement is enabled by default when the manifest includes
			// the 'plugins' field.
			plugins?: close({
				npapi!: bool
			})

			// The '3D' requirement denotes GPU hardware acceleration.
			"3D"?: close({
				// List of the 3D-related features your app requires.
				features!: list.UniqueItems() & [_, ...] & [..."webgl"]
			})
		})

		// Defines an collection of app or extension pages that are to be
		// served in a sandboxed unique origin, and optionally a Content
		// Security Policy to use with them.
		sandbox?: close({
			pages!: list.UniqueItems() & [_, ...] & [...#page]
			content_security_policy?: #content_security_policy
		})

		// The short name is typically used where there is insufficient
		// space to display the full name.
		short_name?: strings.MaxRunes(12)
		update_url?: #uri

		// Register itself as a speech engine.
		tts_engine?: close({
			// Voices the extension can synthesize.
			voices!: list.UniqueItems() & [_, ...] & [...close({
				// Identifies the name of the voice and the engine used.
				voice_name!: string

				// Almost always, a voice can synthesize speech in just a single
				// language. When an engine supports more than one language, it
				// can easily register a separate voice for each language.
				lang?: string

				// If your voice corresponds to a male or female voice, you can
				// use this parameter to help clients choose the most appropriate
				// voice for their application.
				gender?: string

				// Events sent to update the client on the progress of speech
				// synthesis.
				event_types!: list.UniqueItems() & [_, ...] & [..."start" | "word" | "sentence" | "marker" | "end" | "error"]
			})]
		})

		// In addition to the version field, which is used for update
		// purposes, version_name can be set to a descriptive version
		// string and will be used for display purposes if present.
		version_name?:              string
		chrome_settings_overrides?: _
		content_pack?:              _
		current_locale?:            _
		import?:                    _
		platforms?:                 _
		signature?:                 _
		spellcheck?:                _
		storage?:                   _
		system_indicator?:          _
		...
	}

	#action_v2: {
		// Tooltip for the main toolbar icon.
		default_title?: string
		default_popup?: #uri
		default_icon?: matchN(>=1, [string, {
			"19"?: #icon
			"38"?: #icon
			...
		}])
		name?: _
		if name != _|_ {
			matchN(0, [null | bool | number | string | [...] | {
				name!: _
				...
			}])
		}
		icons?: _
		if icons != _|_ {
			matchN(0, [null | bool | number | string | [...] | {
				icons!: _
				...
			}])
		}
		popup?: _
		if popup != _|_ {
			matchN(0, [null | bool | number | string | [...] | {
				popup!: _
				...
			}])
		}
		{}
		...
	}

	#action_v3: {
		// Tooltip for the main toolbar icon.
		default_title?: string
		default_popup?: #uri
		default_icon?: {
			"16"?: #icon
			"24"?: #icon
			"32"?: #icon
			...
		}
		name?: _
		if name != _|_ {
			matchN(0, [null | bool | number | string | [...] | {
				name!: _
				...
			}])
		}
		icons?: _
		if icons != _|_ {
			matchN(0, [null | bool | number | string | [...] | {
				icons!: _
				...
			}])
		}
		popup?: _
		if popup != _|_ {
			matchN(0, [null | bool | number | string | [...] | {
				popup!: _
				...
			}])
		}
		{}
		...
	}

	#command: matchIf({
		global!: true
		...
	}, close({
		description?: string

		// Whether this command should work while Chrome does not have
		// focus. Keyboard shortcut suggestions for global commands are
		// limited to Ctrl+Shift+[0..9]
		global?: bool
		suggested_key?: close({
			{[=~"^(default|mac|windows|linux|chromeos)$"]: =~"^(Ctrl|Command|MacCtrl)\\+Shift\\+[0-9]"}
		})
	}), close({
		description?: string

		// Whether this command should work while Chrome does not have
		// focus. Keyboard shortcut suggestions for global commands are
		// limited to Ctrl+Shift+[0..9]
		global?: bool
		suggested_key?: close({
			{[=~"^(default|mac|windows|linux|chromeos)$"]: =~"^(Ctrl|Command|MacCtrl|Alt|Option)\\+(Shift\\+)?[A-Z]"}
		})
	})) & {
		...
	}

	// This introduces some fairly strict policies that will make
	// extensions more secure by default, and provides you with the
	// ability to create and enforce rules governing the types of
	// content that can be loaded and executed by your extensions and
	// applications.
	#content_security_policy: string

	#glob_pattern: string

	#icon: #uri

	#match_pattern: =~"^((\\*|http|https|file|ftp|chrome-extension):\\/\\/(\\*|\\*\\.[^\\/\\*]+|[^\\/\\*]+)?(\\/.*))|urn:(\\*|.*)|<all_urls>$"

	#mime_type: =~"^(?:application|audio|image|message|model|multipart|text|video)\\/[-+.\\w]+$"

	#page: #uri

	#permissions: list.UniqueItems() & [...matchN(>=1, ["accessibilityFeatures.modify" | "accessibilityFeatures.read" | "activeTab" | "alarms" | "audio" | "background" | "bookmarks" | "browsingData" | "certificateProvider" | "clipboardRead" | "clipboardWrite" | "contentSettings" | "contextMenus" | "cookies" | "debugger" | "declarativeContent" | "declarativeNetRequest" | "declarativeNetRequestWithHostAccess" | "declarativeNetRequestFeedback" | "dns" | "desktopCapture" | "documentScan" | "downloads" | "downloads.open" | "downloads.ui" | "enterprise.deviceAttributes" | "enterprise.hardwarePlatform" | "enterprise.networkingAttributes" | "enterprise.platformKeys" | "favicon" | "fileBrowserHandler" | "fileSystemProvider" | "fontSettings" | "gcm" | "geolocation" | "history" | "identity" | "identity.email" | "idle" | "loginState" | "management" | "nativeMessaging" | "notifications" | "offscreen" | "pageCapture" | "platformKeys" | "power" | "printerProvider" | "printing" | "printingMetrics" | "privacy" | "processes" | "proxy" | "readingList" | "runtime" | "scripting" | "search" | "sessions" | "sidePanel" | "storage" | "system.cpu" | "system.display" | "system.memory" | "system.storage" | "tabCapture" | "tabGroups" | "tabs" | "topSites" | "tts" | "ttsEngine" | "unlimitedStorage" | "vpnProvider" | "wallpaper" | "webAuthenticationProxy" | "webNavigation" | "webRequest" | "webRequestBlocking", string])]

	#scripts: list.UniqueItems() & [_, ...] & [...#uri]

	#uri: string

	#version_string: =~"^(?:\\d{1,5}\\.){0,3}\\d{1,5}$"

	#web_resource: {
		// An array of resources to be exposed. Resources are specified as
		// strings and may contain * for wildcard matches. For example,
		// "/images/*" exposes everything in the extension's /images
		// directory recursively while "*.png" exposes all PNG files.
		resources!: [...#glob_pattern]

		// A list of URL match patterns specifying which pages can access
		// the resources. Only the origin is used to match URLs;
		// subdomains patterns (*.google.com) and paths are ignored.
		matches?: [...#match_pattern]

		// A list of extension IDs, specifying which extensions can access
		// the resources.
		extension_ids?: [...string]

		// If true, only allow resources to be accessible through dynamic
		// ID. The dynamic ID is generated per session. It's regenerated
		// on browser restart or extension reload.
		use_dynamic_url?: bool
		...
	}
}

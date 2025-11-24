// JSON schema for Streamlit config.toml files
//
// Schema for Streamlit configuration files that define settings
// for your working directory or global development environment
package mypackage

import (
	"strings"
	"net"
	"math"
	"list"
)

#Streamlit_config: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/streamlit-config.json")
	global?:  #Global
	logger?:  #Logger
	client?:  #Client
	runner?:  #Runner
	server?:  #Server
	browser?: #Browser
	mapbox?:  #Mapbox
	theme?:   #Theme
	secrets?: #Secrets

	// Browser
	//
	// Browser configuration options for Streamlit
	#Browser: {
		// Server Address
		//
		// Address to connect to when opening browser
		serverAddress?: string

		// Gather Usage Stats
		//
		// Whether to send usage statistics to Streamlit
		gatherUsageStats?: bool

		// Server Port
		//
		// Port where users should point their browsers to connect to the
		// app. This is used to set the correct URL for XSRF protection,
		// show the URL on the terminal, and open the browser
		// automatically. This option is for advanced use cases - to
		// change the port of your app, use server.Port instead. Defaults
		// to whatever value is set in server.port.
		serverPort?: int & >=1
		...
	}

	// Client
	//
	// Client-side configuration options
	#Client: {
		// Show Error Details
		//
		// Controls whether uncaught app exceptions and deprecation
		// warnings are displayed in the browser
		showErrorDetails?: "full" | "stacktrace" | "type" | "none"

		// Toolbar Mode
		//
		// Change the visibility of items in the toolbar, options menu,
		// and settings dialog (top right of the app)
		toolbarMode?: "auto" | "developer" | "viewer" | "minimal"

		// Show Sidebar Navigation
		//
		// Controls whether to display the default sidebar page navigation
		// in a multi-page app. This only applies when app's pages are
		// defined by the 'pages/' directory.
		showSidebarNavigation?: bool
		...
	}

	// Color
	#Color: matchN(1, [=~"^#[0-9A-Fa-f]{6}$", string])

	// Font
	//
	// The font family for all text, except code blocks. Can be
	// 'sans-serif', 'serif', 'monospace', a custom font family
	// value, or a comma-separated list of these for fallbacks
	#Font: matchN(1, ["sans-serif" | "serif" | "monospace", string])

	// Font Face
	#FontFace: {
		// The font family name
		family!: strings.MinRunes(1)

		// URL or path to the font file
		url!: net.AbsURL

		// Font weight (e.g. '400', '700')
		weight?: string

		// Font style (e.g. 'normal', 'italic')
		style?: string

		// Unicode range for the font
		unicodeRange?: string
		...
	}

	// Font Size
	#FontSize: matchN(1, [=~"^\\d+(\\.\\d+)?(px|rem)$", string])

	// Font Weight
	#FontWeight: int & math.MultipleOf(100) & >=100 & <=900

	// Global
	//
	// Global configuration options for Streamlit
	#Global: {
		// Disable Widget State Duplication Warning
		//
		// By default, Streamlit displays a warning when a user sets both
		// a widget default value in the function defining the widget and
		// a widget value via the widget's key in st.session_state. If
		// you'd like to turn off this warning, set this to True.
		disableWidgetStateDuplicationWarning?: bool

		// Show Warning On Direct Execution
		//
		// If True, will show a warning when you run a Streamlit-enabled
		// script via 'python my_script.py'.
		showWarningOnDirectExecution?: bool
		...
	}

	// Logger
	//
	// Configuration for Streamlit's internal logger
	#Logger: {
		// Log Level
		//
		// Level of logging for Streamlit's internal logger
		level?: "error" | "warning" | "info" | "debug"

		// Message Format
		//
		// String format for logging messages. If logger.datetimeFormat is
		// set, logger messages will default to '%(asctime)s.%(msecs)03d
		// %(message)s'. See Python's documentation for available
		// attributes.
		messageFormat?: string
		...
	}

	// Mapbox
	//
	// Configuration for Mapbox integration (DEPRECATED)
	#Mapbox: {
		// Token
		//
		// Mapbox API token for displaying maps. DEPRECATED: Use
		// MAPBOX_API_KEY environment variable or PyDeck's api_keys
		// argument instead. This option will be removed on or after
		// 2026-05-01.
		token?: string
		...
	}

	// Radius
	#Radius: matchN(1, ["none" | "small" | "medium" | "large" | "full", =~"^\\d+(\\.\\d+)?(px|rem)$", string])

	// Runner
	//
	// Configuration for Streamlit's script runner
	#Runner: {
		// Magic Enabled
		//
		// Allows you to type a variable or string by itself in a single
		// line of Python code to write it to the app.
		magicEnabled?: bool

		// Fast Reruns
		//
		// Handle script rerun requests immediately, rather than waiting
		// for script execution to reach a yield point. This makes
		// Streamlit much more responsive to user interaction, but it can
		// lead to race conditions in apps that mutate session_state data
		// outside of explicit session_state assignment statements.
		fastReruns?: bool

		// Enforce Serializable Session State
		//
		// Raise an exception after adding unserializable data to Session
		// State. Some execution environments may require serializing all
		// data in Session State, so it may be useful to detect
		// incompatibility during development, or when the execution
		// environment will stop supporting it in the future.
		enforceSerializableSessionState?: bool

		// Enum Coercion
		//
		// Controls how 'options' widgets (radio, selectbox, multiselect)
		// coerce Enum members. This is particularly useful when Enum
		// classes are redefined during script reruns. 'off' disables
		// coercion completely, 'nameOnly' allows coercion when member
		// names match, and 'nameAndValue' requires both member names and
		// values to match for coercion.
		enumCoercion?: "off" | "nameOnly" | "nameAndValue"
		...
	}

	// Secrets
	//
	// Configuration for Streamlit secrets management
	#Secrets: {
		// List of locations where secrets are searched.
		//
		// An entry can be a path to a TOML file or directory path where
		// Kubernetes style secrets are saved. Order is important, import
		// is first to last, so secrets in later files will take
		// precedence over earlier ones.
		files?: [...string]
		...
	}

	// Server
	//
	// Server configuration options for Streamlit
	#Server: {
		// Folder Watch List
		//
		// List of directories to watch for changes. By default, Streamlit
		// watches files in the current working directory and its
		// subdirectories. Use this option to specify additional
		// directories to watch. Paths must be absolute.
		folderWatchList?: [...string]

		// Folder Watch Blacklist
		//
		// List of directories to ignore for changes. By default,
		// Streamlit watches files in the current working directory and
		// its subdirectories. Use this option to specify exceptions
		// within watched directories. Paths can be absolute or relative
		// to the current working directory.
		folderWatchBlacklist?: [...string]

		// File Watcher Type
		//
		// Change the type of file watcher used by Streamlit, or turn it
		// off completely. 'auto' attempts to use watchdog module and
		// falls back to polling, 'watchdog' forces watchdog module,
		// 'poll' forces polling, 'none' disables file watching.
		fileWatcherType?: "auto" | "watchdog" | "poll" | "none"

		// Cookie Secret
		//
		// Symmetric key used to produce signed cookies. If deploying on
		// multiple replicas, this should be set to the same value across
		// all replicas to ensure they all share the same secret.
		cookieSecret?: string

		// Headless
		//
		// If false, will attempt to open a browser window on start.
		// Default is false unless on a Linux box where DISPLAY is unset,
		// or running in the Streamlit Atom plugin.
		headless?: bool

		// Show Email Prompt
		//
		// Whether to show a terminal prompt for the user's email address
		// when they run Streamlit (locally) for the first time. If
		// server.headless=True, Streamlit will not show this prompt.
		showEmailPrompt?: bool

		// Run On Save
		//
		// Automatically rerun script when the file is modified on disk.
		runOnSave?: bool

		// Address
		//
		// The address where the server will listen for client and browser
		// connections. If set, the server will only be accessible from
		// this address, and not from any aliases (like localhost).
		address?: string

		// Port
		//
		// The port where the server will listen for browser connections.
		port?: int & >=1

		// Base URL Path
		//
		// The base path for the URL where Streamlit should be served
		// from.
		baseUrlPath?: string

		// Enable CORS
		//
		// Enables support for Cross-Origin Resource Sharing (CORS)
		// protection, for added security. If XSRF protection is enabled
		// and CORS protection is disabled at the same time, Streamlit
		// will enable them both instead.
		enableCORS?: bool

		// CORS Allowed Origins
		//
		// If CORS protection is enabled, use this option to set a list of
		// allowed origins that the Streamlit server will accept traffic
		// from. This config option does nothing if CORS protection is
		// disabled.
		corsAllowedOrigins?: [...string]

		// Enable XSRF Protection
		//
		// Enables support for Cross-Site Request Forgery (XSRF)
		// protection, for added security. If XSRF protection is enabled
		// and CORS protection is disabled at the same time, Streamlit
		// will enable them both instead.
		enableXsrfProtection?: bool

		// Max Upload Size
		//
		// Max size, in megabytes, for files uploaded with the
		// file_uploader.
		maxUploadSize?: int & >=1

		// Max Message Size
		//
		// Max size, in megabytes, of messages that can be sent via the
		// WebSocket connection.
		maxMessageSize?: int & >=1

		// Enable Websocket Compression
		//
		// Enables support for websocket compression.
		enableWebsocketCompression?: bool

		// Enable Static Serving
		//
		// Enable serving files from a 'static' directory in the running
		// app's directory.
		enableStaticServing?: bool

		// Disconnected Session TTL
		//
		// TTL in seconds for sessions whose websockets have been
		// disconnected. The server may choose to clean up session state,
		// uploaded files, etc for a given session with no active
		// websocket connection at any point after this time has passed.
		disconnectedSessionTTL?: int & >=1

		// SSL Certificate File
		//
		// Server certificate file for connecting via HTTPS. Must be set
		// at the same time as 'server.sslKeyFile'. DO NOT USE THIS
		// OPTION IN A PRODUCTION ENVIRONMENT. It has not gone through
		// security audits or performance tests. For the production
		// environment, we recommend performing SSL termination by the
		// load balancer or the reverse proxy.
		sslCertFile?: string

		// SSL Key File
		//
		// Cryptographic key file for connecting via HTTPS. Must be set at
		// the same time as 'server.sslCertFile'. DO NOT USE THIS OPTION
		// IN A PRODUCTION ENVIRONMENT. It has not gone through security
		// audits or performance tests. For the production environment,
		// we recommend performing SSL termination by the load balancer
		// or the reverse proxy.
		sslKeyFile?: string
		...
	}

	// Theme
	//
	// Theme configuration for Streamlit apps
	#Theme: {
		// Base Theme
		//
		// The preset Streamlit theme that your custom theme inherits
		// from. Can be either 'light' or 'dark'.
		base?:                     "light" | "dark"
		primaryColor?:             #Color
		backgroundColor?:          #Color
		secondaryBackgroundColor?: #Color
		textColor?:                #Color
		linkColor?:                #Color

		// Link Underline
		//
		// Whether or not links should be displayed with an underline
		linkUnderline?:       bool
		codeBackgroundColor?: #Color
		font?:                #Font

		// Font Faces
		//
		// An array of fonts to use in your app. Each font is a dictionary
		// with attributes like family, url, weight, style, and
		// unicodeRange
		fontFaces?: [...#FontFace]

		// Base Font Size
		//
		// The root font size in pixels for the app. Must be a positive
		// integer. Defaults to 16px if not set
		baseFontSize?: int & >=1

		// Base Font Weight
		//
		// The root font weight for the app.
		baseFontWeight?: int & math.MultipleOf(100) & >=100 & <=600
		headingFont?:    #Font

		// Heading Font Sizes
		//
		// Font sizes for h1-h6 headings. Can be a single value or array
		// of up to 6 values in pixels or rem
		headingFontSizes?: matchN(1, [#FontSize, list.MaxItems(6) & [...#FontSize]])

		// Heading Font Weights
		//
		// Font weights for h1-h6 headings. Can be a single value or array
		// of up to 6 values between 100 and 900
		headingFontWeights?: matchN(1, [#FontWeight, list.MaxItems(6) & [...#FontWeight]])
		codeFont?:                       #Font
		codeFontSize?:                   #FontSize
		codeFontWeight?:                 #FontWeight
		baseRadius?:                     #Radius
		buttonRadius?:                   #Radius
		borderColor?:                    #Color
		dataframeBorderColor?:           #Color
		dataframeHeaderBackgroundColor?: #Color

		// Show Widget Border
		//
		// Whether to show a border around input widgets
		showWidgetBorder?: bool

		// Show Sidebar Border
		//
		// Whether to show a vertical separator between the sidebar and
		// the main content area
		showSidebarBorder?: bool

		// Chart Categorical Colors
		//
		// An array of colors to use for categorical chart data in Plotly,
		// Altair, and Vega-Lite charts
		chartCategoricalColors?: [...#Color]

		// Chart Sequential Colors
		//
		// An array of exactly ten colors to use for sequential or
		// continuous chart data in Plotly, Altair, and Vega-Lite charts
		chartSequentialColors?: list.MaxItems(10) & [...#Color] & [_, _, _, _, _, _, _, _, _, _, ...]
		sidebar?: #ThemeSidebar
		...
	}

	// Theme Sidebar
	//
	// Theme configuration specifically for the sidebar
	#ThemeSidebar: {
		primaryColor?:             #Color
		backgroundColor?:          #Color
		secondaryBackgroundColor?: #Color
		textColor?:                #Color
		linkColor?:                #Color

		// Link Underline
		//
		// Whether or not links should be displayed with an underline in
		// the sidebar
		linkUnderline?:       bool
		codeBackgroundColor?: #Color
		font?:                #Font
		headingFont?:         #Font

		// Heading Font Sizes
		//
		// One or more font sizes for h1-h6 headings in the sidebar
		headingFontSizes?: matchN(1, [#FontSize, list.MaxItems(6) & [...#FontSize] & [_, ...]])

		// Heading Font Weights
		//
		// One or more font weights for h1-h6 headings in the sidebar
		headingFontWeights?: matchN(1, [#FontWeight, list.MaxItems(6) & [...#FontWeight] & [_, ...]])
		codeFont?:                       #Font
		codeFontSize?:                   #FontSize
		baseRadius?:                     #Radius
		buttonRadius?:                   #Radius
		borderColor?:                    #Color
		dataframeBorderColor?:           #Color
		dataframeHeaderBackgroundColor?: #Color

		// Show Widget Border
		//
		// Whether to show a border around input widgets in the sidebar
		showWidgetBorder?: bool
		...
	}
	...
}

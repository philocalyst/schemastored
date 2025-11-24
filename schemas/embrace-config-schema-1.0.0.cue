// Embrace Config Schema
//
// JSON Schema definition for the Embrace configuration file.
package mypackage

import (
	"strings"
	"struct"
	"list"
)

#Embrace_config_schema_1_0_0: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/embrace-config-schema-1.0.0.json")

	// Your 5 character app ID.
	app_id?: strings.MaxRunes(5) & strings.MinRunes(5)

	// Your API 32-hexdigit token.
	api_token?: strings.MaxRunes(32) & strings.MinRunes(32)

	// Enables NDK crash capture. Defaults to false.
	ndk_enabled?: bool
	sdk_config?: struct.MinFields(1) & {
		automatic_data_capture?: struct.MinFields(1) & {
			// Enables memory warning capture. Defaults to true.
			memory_info?: bool

			// Enables power save mode capture. Defaults to true.
			power_save_mode_info?: bool

			// Enables network connectivity capture. Defaults to true.
			network_connectivity_info?: bool

			// Enables ANR capture. Defaults to true.
			anr_info?: bool
			...
		}
		taps?: struct.MinFields(1) & {
			// Set to false to disable capturing tap coordinates. Defaults to
			// true.
			capture_coordinates?: bool
			...
		}
		view_config?: struct.MinFields(1) & {
			// Enables capturing activity lifecycle changes in breadcrumbs.
			// Defaults to true.
			enable_automatic_activity_capture?: bool
			...
		}
		webview?: struct.MinFields(1) & {
			// Set to false to disable capturing of web view query parameters.
			// Defaults to true. If webview:enable is set to false, this
			// setting has no effect since all capture of web view
			// information is disabled.
			capture_query_params?: bool

			// Set to false to disable capturing of web views. Defaults to
			// true.
			enable?: bool
			...
		}
		crash_handler?: struct.MinFields(1) & {
			// Set to false to prevent the SDK from connecting to the uncaught
			// exception handler. Defaults to true.
			enabled?: bool
			...
		}
		compose?: struct.MinFields(1) & {
			// Enables capture of Jetpack Compose click events. Defaults to
			// false.
			capture_compose_onclick?: bool
			...
		}

		// Enables PII data within FCM capture. Defaults to false.
		capture_fcm_pii_data?: bool
		networking?: struct.MinFields(1) & {
			// Default capture limit for specified domains. Defaults to 1000.
			default_capture_limit?: int

			// List of domain names and their respective limits.
			domains?: list.UniqueItems() & [...struct.MinFields(1) & {
				// Domain URL.
				domain_name?: string

				// Limit for the number of requests to be tracked.
				domain_limit?: int
				...
			}] & [_, ...]

			// Disable capture of network length which can interfere with
			// certain streaming network requests. Defaults to true.
			capture_request_content_length?: bool

			// Specify one or more regular expressions to exclude network
			// request with URLs matching one of the regular expressions from
			// being captured.
			disabled_url_patterns?: list.UniqueItems() & [...string] & [_, ...]

			// Enable capture of network requests made using the native Java
			// network API. Defaults to true.
			enable_native_monitoring?: bool

			// Enables network span forwarding. Defaults to false.
			enable_network_span_forwarding?: bool
			...
		}

		// Declares the key that should be used to capture network request
		// bodies, if any.
		capture_public_key?: string

		// List of sensitive keys whose values should be redacted on
		// capture.
		sensitive_keys_denylist?: list.UniqueItems() & [...string] & [_, ...]
		anr?: struct.MinFields(1) & {
			// Enables Unity ANR capture. Defaults to false.
			capture_unity_thread?: bool
			...
		}
		app?: struct.MinFields(1) & {
			// The SDK collects the disk usage for the app. You can disable
			// this if your app has a large number of local files to prevent
			// excessive resource usage, especially on lower-end devices.
			// Defaults to true.
			report_disk_usage?: bool
			...
		}
		background_activity?: struct.MinFields(1) & {
			// Enables background activity capture. Defaults to false.
			capture_enabled?: bool
			...
		}
		base_urls?: struct.MinFields(1) & {
			// Base config URL for the SDK.
			config?: string

			// Base data URL for the SDK.
			data?: int
			...
		}
		session?: struct.MinFields(1) & {
			// Allowlist of session components that should be included in the
			// session payload. The presence of this property denotes that
			// the gating feature is enabled.
			components?: list.UniqueItems() & [...string]

			// List of events allowed to send a full session payload if the
			// gating feature is enabled.
			send_full_for?: list.UniqueItems() & [...string] & [_, ...]
			...
		}

		// Enables 3rd party signal handler detection. Defaults to true.
		sig_handler_detection?: bool
		app_exit_info?: struct.MinFields(1) & {
			// Defines the max size of bytes to allow capturing AppExitInfo
			// NDK/ANR traces.
			app_exit_info_traces_limit?: bool

			// Enables Application Exit Info capture. Defaults to true.
			aei_enabled?: bool
			...
		}

		// Project's app framework, one of react_native, unity, flutter or
		// native.
		app_framework?: string
		...
	}
	unity?: struct.MinFields(1) & {
		// Custom file name for unity symbols
		symbols_archive_name?: string
		...
	}
	...
}

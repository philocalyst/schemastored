// Android-Scan2Deploy Schema
//
// Schema to validate Android JSON files given as input to
// DL-Config to generate Scan2Deploy barcodes
package mypackage

import "strings"

#Datalogic_scan2deploy_android: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/datalogic-scan2deploy-android.json")

	// Layout Schema
	layout?: {
		// Description Schema
		description?: strings.MaxRunes(350)

		// Enroll Schema
		enroll?: bool
		...
	}

	// Padlock Schema
	//
	// Section used to configure the staging locking feature
	padlock?: {
		// Valid-Until Schema
		//
		// Specifies the expiration date of the barcode sequence. Device
		// date must be synchronized/configured for expiration date to
		// work properly.
		"valid-until"?: string

		// Key Schema
		//
		// Padlock key to be used. If value doesn't match the device, the
		// barcode is rejected. Empty string means no key.
		key?: string

		// State Schema
		//
		// Configures the padlock state
		state?: "locked" | "unlocked"

		// Hide-From-Launcher Schema
		//
		// Indicates if Scan2Deploy should be disabled after staging is
		// complete. Once disabled, factory reset required to re-enable.
		"hide-from-launcher"?: bool
		...
	}

	// Global Schema
	//
	// Section used to configure application scoped settings
	global?: {
		// Target-Path Schema
		//
		// Base destination folder where any archive/fill will be
		// inflated/written. Default is device internal SD-card root
		"target-path"?: string

		// Install-Path Schema
		//
		// Folder where the application expects
		// auto-installed/auto-updated APKs to be found. Default is value
		// specified in 'target path'.
		"install-path"?: string

		// Update-Path Schema
		//
		// Folder where the application expects auto-updated OTA packages
		// to be found. Default is value specified in 'target path'.
		"update-path"?: string

		// Purge-Target-Path Schema
		//
		// Indicates if target specified in 'target-path' needs to be
		// purged (deleted) prior to inflation of the deployment archive
		"purge-target-path"?: bool

		// Auto-Scan Schema
		//
		// Enables/Disables the auto-update of APKs and OTA packages
		"auto-scan"?: bool

		// Download-Preinstalled Schema
		//
		// Used to force the downgrade of pre-installed application (even
		// System app), if required
		"download-preinstalled"?: bool

		// Script Schema
		//
		// A string specifying the absolute/relative path of a file, or a
		// JSON array of strings describing the file content
		// line-by-line. The script file will be interpreted last in
		// staging process.
		script?: string | [...string]

		// Action Schema
		//
		// Specifies the final action performed by the application at the
		// end of the staging process.
		action?: "none" | "close" | "enterprise-reset" | "factory-reset" | "reset"

		// Backup-To-Enterprise Schema
		//
		// Activates the enterprise backup persistence for the staging
		// data, resulting in both the staging script and archive being
		// copied to the enterprise partition
		"backup-to-enterprise"?: bool
		...
	}

	// Settings Schema
	//
	// Section used to control inner device settings that typically
	// need to be changed from the Android defaults
	settings?: {
		// Date-Time Schema
		//
		// String representation in RFC-1123 format of the date to be set
		"date-time"?: string

		// Auto-Time Schema
		//
		// Controls the 'Date & Time' automatic date-time adjustment
		// setting
		"auto-time"?: bool

		// Auto-Time-Zone Schema
		//
		// Controls the 'Date & Time' automatic time-zone adjustment
		// setting
		"auto-time-zone"?: bool

		// Auto-Time-Server Schema
		//
		// Address of the NTP server to be used for date-time
		// synchronization
		"auto-time-server"?: string

		// Debug-Bridge Schema
		//
		// Controls the state of 'Android Debug Bridge'
		"debug-bridge"?: bool

		// Lock-Screen Schema
		//
		// Controls the state of Android's lock-screen, requiring the user
		// to swipe the display to unlock the device
		"lock-screen"?: bool

		// Status-Bar Schema
		//
		// Controls the display of the top status-bar. Note: hiding the
		// status-bar will make notification disappear.
		"status-bar"?: bool

		// Navigation-Bar Schema
		//
		// Controls the display of the bottom navigation-bar
		"navigation-bar"?: bool

		// Charge-Threshold Schema
		//
		// Indicates the charge threshold a battery exhausted device needs
		// to reach to automatically boot when recharging
		"charge-threshold"?: int & >=0 & <=100

		// Usb-Profile Schema
		//
		// USB communication profile in use
		"usb-profile"?: "NONE" | "BOTH" | "DATA" | "CHARGE"

		// Usb-Function Schema
		//
		// USB communication function in use
		"usb-function"?: "MTP" | "PTP" | "CHARGING"
		...
	}

	// Network Schema
	//
	// Section used to configure the device Wi-Fi network
	network?: matchIf({
		mode?: "wpa-psk" | "wpa2-psk" | "wep-40" | "wep-104"
		...
	}, {
		"mode-key"!: _
		...
	}, _) & {
		// Essid Schema
		//
		// Wireless network ESSID
		essid?: string

		// Hidden Schema
		//
		// Indicates if the wireless network is using a hidden ESSID
		hidden?: bool

		// Mode Schema
		//
		// Wireless connection mode
		mode?: "open" | "wep-40" | "wep-104" | "wpa-psk" | "wpa2-psk" | "wpa-eap" | "wpa2-eap"

		// Mode-Key Schema
		//
		// Wireless network key, if needed
		"mode-key"?: string

		// Mode-Key-Encrypted Schema
		//
		// Indicates if 'mode-key' is written in plain-text or encrypted
		// with a custom encryption algorithm
		"mode-key-encrypted"?: bool

		// Eap-Method Schema
		//
		// Configures the EAP authentication method
		"eap-method"?: "none" | "peap" | "tls" | "ttls" | "pwd" | "sim" | "aka" | "aka-prime"

		// Eap-Phase2 Schema
		//
		// Configures the EAP phase 2 authentication method
		"eap-phase2"?: "none" | "pap" | "mschap" | "mschapv2" | "gtc"

		// Eap-Identity Schema
		//
		// Indicates the EAP identity
		"eap-identity"?: string

		// Eap-Anonymous-Identity Schema
		//
		// Indicates the EAP anonymous identity, used as the unencrypted
		// identity with certain EAP types
		"eap-anonymous-identity"?: string

		// Eap-Password Schema
		//
		// EAP password, if needed
		"eap-password"?: string

		// Eap-Password-Encrypted Schema
		//
		// Indicates if the 'eap-password' is encrypted with a custom
		// encryption algorithm
		"eap-password-encrypted"?: bool

		// Eap-Certificate Schema
		//
		// Base64 representation of the EAP certificate to use
		"eap-certificate"?: string

		// Proxy-Host Schema
		//
		// Server name or IP address of the proxy to be used for
		// HTTP/HTTPS communications
		"proxy-host"?: string

		// Proxy-Port Schema
		//
		// Server IP port of the proxy for HTTP/HTTPS communications
		"proxy-port"?: int & >=0 & <=65535

		// Purge Schema
		//
		// Indicates if any currently configured wireless network needs to
		// be removed. Can be useful to avoid profile roaming.
		purge?: bool

		// Reconfigure Schema
		//
		// If true, will reconfigure any existing and matching network. If
		// false, will leave existing network untouched. Setting used
		// when 'purge' is set to false.
		reconfigure?: bool

		// Sleep-Policy Schema
		//
		// Wireless sleep policy for Android's Settings.Global parameter
		// (0-WIFI_SLEEP_POLICY_DEFAULT,
		// 1-WIFI_SLEEP_POLICY_NEVER_WHILE_PLUGGED,
		// 2-WIFI_SLEEP_POLICY_NEVER)
		"sleep-policy"?: int & >=0 & <=2

		// Frequency-Band Schema
		//
		// Controls the frequency bands supported by the device
		"frequency-band"?: "auto" | "5ghz" | "2ghz"

		// Save-To-File Schema
		//
		// Absolute path to the file where the current network
		// configuration will be saved, empty string indicates network
		// configuration won't be serialized to a file
		"save-to-file"?: string

		// Ephemeral Schema
		//
		// If true, wireless connection profile will be used during
		// staging process, then deleted after staging. If false,
		// wireless connection profile will still be present after
		// staging process.
		ephemeral?: bool

		// Wait-For-Connection Schema
		//
		// Indicates whether a valid Wi-Fi connection has to be waited
		// once the network configuration is complete. Can be useful when
		// device needs to be configured but a valid Wi-Fi connection is
		// not ready yet.
		"wait-for-connection"?: bool
		...
	}

	// Deployment Schema
	//
	// Section can be used to download a ZIP archive from a server and
	// inflate it to the 'target-path' folder
	deployment?: {
		// Scheme Schema
		//
		// Deployment download scheme to use
		scheme?: "http" | "https"

		// Host Schema
		//
		// Host-name or internet-protocol address of the server from which
		// the resource is to be fetched
		host!: string

		// Port Schema
		//
		// TCP/IP port to be used to contact the server
		port?: int & >=0 & <=65535

		// Path Schema
		//
		// Path to the server resource to download, complete with query
		// string if needed
		path?: string

		// Fetch-Timeout Schema
		//
		// The timeout value used when fetching resource from host
		"fetch-timeout"?: int

		// Check-Timeout Schema
		//
		// The timeout value used when attempting to reach the host server
		"check-timeout"?: int

		// Working-Archive Schema
		//
		// String representation of the archive path-file name, once
		// downloaded
		"working-archive"?: string

		// Skip-Inflation Schema
		//
		// Instructs the application not to inflate the deployment archive
		// once downloaded, can be useful to speed the OTA update process
		// up
		"skip-inflation"?: bool
		...
	}

	// Blobs Schema
	//
	// Section used to transfer binary data to newly created file on
	// device
	blobs?: [...{
		// File Schema
		//
		// Path to the file to be created. Can be either absolute or
		// relative to the global/target-path parameter value. During
		// file de-serialization, any required (parent) path is
		// automatically created.
		file!: string

		// Content Schema
		//
		// Base64 representation of the actual file content
		content!: string
		...
	}]
	...
}

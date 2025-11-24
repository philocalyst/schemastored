// CE-Scan2Deploy Schema
//
// Schema to validate Windows CE JSON files given as input to
// DL-Config to generate Scan2Deploy barcodes
package mypackage

import "strings"

#Datalogic_scan2deploy_ce: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/datalogic-scan2deploy-ce.json")

	// Layout Schema
	layout?: {
		// Description Schema
		description?: strings.MaxRunes(350)
		...
	}

	// Global-Section Schema
	//
	// Section used to configure application scoped settings
	global?: {
		// Target-Path Schema
		//
		// Base destination folder where archive/folder will be inflated
		"target-path"?: string

		// Action Schema
		//
		// Specifies final action performed by the application at the end
		// of the staging process
		action?: "stay" | "close" | "warm-boot" | "cold-boot" | "clean-boot"

		// Ping-Timeout Schema
		//
		// The timeout value used when attempting to reach the host server
		"ping-timeout"?: int & >=1 & <=4000
		...
	}

	// Settings-Section Schema
	//
	// Section used to configure inner device settings
	settings?: {
		// USB-Function Schema
		//
		// USB communication function to use
		"usb-function"?: "active-sync-usb" | "active-sync-com" | "usblan" | "mass-storage"
		...
	}

	// Network-Section Schema
	//
	// Section used to configure device Wi-Fi network
	network?: matchIf({
		mode?: "wpa-psk" | "wpa2-psk" | "wep-40" | "wep-104"
		...
	}, {
		"mode-key"!: _
		...
	}, _) & {
		// Profile Schema
		//
		// "Friendly" name to associate with the network connection
		profile?: string

		// Essid Schema
		//
		// Wireless network ESSID
		essid?: string

		// Mode Schema
		//
		// Wireless connection mode
		mode?: "open" | "wep-40" | "wep-104" | "wpa-psk" | "wpa2-psk" | "wpa-tkip" | "wpa2-aes"

		// Mode-Key Schema
		//
		// Wireless network key for 'wep-40', 'wep-104', 'wpa-psk', and
		// 'wpa2-psk' networks
		"mode-key"?: strings.MinRunes(5) & strings.MaxRunes(63)

		// Index Schema
		//
		// Wireless network key index for 'wep-40' and 'wep-104' networks
		index?: int & >=1 & <=4

		// Eap-Method Schema
		//
		// Configures the EAP authentication method
		"eap-method"?: "none" | "peap" | "tls" | "ttls" | "fast" | "leap"

		// Eap-Username Schema
		//
		// Username for the EAP method
		"eap-username"?: string

		// Eap-Password Schema
		//
		// Password for EAP method
		"eap-password"?: string

		// Credentials-Type Schema
		//
		// Indicates the EAP credentials type
		"credentials-type"?: "password" | "token" | "certificate" | "unknown"

		// Credentials-Source Schema
		//
		// Indicates the EAP credentials source
		"credentials-source"?: "user" | "logon" | "profile" | "auto" | "unknown"

		// Validate-Server Schema
		//
		// Indicates if the server certificate should be validated
		"validate-server"?: bool

		// Connect-To-Server Schema
		//
		// Indicates if only the servers listed in the
		// 'connect-to-server-names' list should be connected to
		"connect-to-server"?: bool

		// Connect-To-Server-Names Schema
		//
		// Semi-colon separated list of servers that are valid to connect
		// to during server certificate validation
		"connect-to-server-names"?: string

		// Server-Cert-Name Schema
		//
		// "Friendly" name of the server digital certificate that should
		// be validated
		"server-cert-name"?: string

		// Outer-Identity Schema
		//
		// The outer-identity of the EAP method
		"outer-identity"?: string

		// Fast-Reconnect Schema
		//
		// Indicate if fast reconnect should be enabled
		"fast-reconnect"?: bool

		// Inner-Method Schema
		//
		// Inner EAP authentication method to use
		"inner-method"?: "eap-tls" | "eap-MsChapV2" | "eap-gtc"

		// Auto-Pac Schema
		//
		// Indicates if automatic PAC provisioning is used for an EAP-FAST
		// network
		"auto-pac"?: bool

		// Pac-File-Path Schema
		//
		// Full path to the PAC file for manual PAC provisioning
		"pac-file-path"?: string

		// Pac-Aid-Info Schema
		//
		// PAC authority identity (AID) information used to select PAC
		// from a list of PACs on the device
		"pac-aid-info"?: string
		...
	}

	// Deployment-Section Schema
	//
	// Section used to download a ZIP archive from a server and
	// inflate it to the 'target-path' folder
	deployment?: {
		// Scheme Schema
		//
		// Deployment download scheme to use
		scheme?: "http" | "https"

		// Host Schema
		//
		// Host name or internet protocol address of the server from which
		// the resource is to be fetched
		host!: string

		// Port Schema
		//
		// TCP/IP port to be used to contact the server
		port?: int & >=0 & <=65535

		// Path Schema
		//
		// Path to server resource to download, complete with query string
		// if needed
		path?: string
		...
	}

	// Shell-Section Schema
	//
	// Section for executable shell commands to be performed in the
	// final staging phase
	shell?: {
		// Cmds Schema
		//
		// Each object in 'cmds' is a shell command to execute in the
		// final phase of staging
		cmds!: [...{
			// App-Name Schema
			//
			// Full path to the application to be executed
			"app-name"!: string

			// Args Schema
			//
			// Command line arguments
			args?: string
			...
		}]
		...
	}
	...
}

// JSON schema for Catapult PSP contents.yaml files
//
// Used to validate Catapult Platform Support Pack (PSP)
// contents.yaml file, which provides an index of the files
// within the PSP
package mypackage

import "strings"

#Img_catapult_psp_1_0_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/img-catapult-psp-1.0.0.json")
	close({
		// Catapult platform support file contents
		platform!: close({
			// Platform/device vendor name
			vendor!: string

			// Name of platform - used to identify platform in IDE
			name!: strings.MaxRunes(30)

			// Full description of support pack
			description!: string

			// Value of the PLATFORM macro definition used during build
			buildConfig!: =~"^([A-Z]|[0-9]|_)+$"

			// Support pack version
			version!: string

			// License text
			license!:                           string
			documentationFile!:                 #supportPackFile
			coreDescriptionFile!:               #supportPackFile
			peripheralRegisterDescriptionFile?: #supportPackFile
			openOCDConfigurationFile?:          #supportPackFile

			// Launch configuration for platform
			launchConfig!: =~"^(Alpine Model|Catapult Model|OpenOCD|Whisper|RemoteLinux)$"

			// String with additional gdb commands to run to initiate
			// connection to target
			gdbAutoRunCommandString?: string

			// TCP/IP port number for OpenOCD connections. Set to "auto" to
			// automatically use any free port
			networkPortNumberForOCDConnections?: string

			// True only for FPGA platforms
			isPlatformFPGA?:     bool
			fpgaBitFile?:        #supportPackFile
			fpgaProgConfigFile?: #supportPackFile

			// String with processor trace encoder settings required by the
			// decoder
			traceSettingsString?: string
			libsDirectory?:       #supportPackDirectory
			headersDirectory?:    #supportPackDirectory

			// Hostname or IP address for debug connection to remote machines
			remoteHost?: string

			// Username for debug connection to remote machines
			remoteUsername?: string
		})
	})

	// Directory within support pack
	#supportPackDirectory: close({
		// directory path within zip file
		path!: string
	})

	// File within support pack
	#supportPackFile: close({
		// builtin="true" means that a file path is relative to the
		// platform directory within the SDK installation.builtin="false"
		// means the file path is relative to the top level of the
		// unzipped package
		builtin!: bool

		// file path within zip file
		path!: string
	})
}

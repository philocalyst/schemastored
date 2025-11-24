// JSON schema for the ASP.NET DebugSettings.json files.
package mypackage

import (
	"strings"
	"net"
)

#Debugsettings: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/debugsettings.json")

	// A list of debug profiles
	profiles?: [...#profile]

	#content: null | bool | number | string | [...] | {
		// The name of the debug profile
		name?: strings.MinRunes(1)

		// The arguments to pass to the command.
		commandLineArgs?: string

		// Sets the working directory of the command.
		workingDirectory?: string

		// Set to true if the browser should be launched.
		launchBrowser?: bool

		// The relative URL to launch in the browser.
		launchUrl?: net.AbsURL

		// Set the environment variables as key/value pairs.
		environmentVariables?: [string]: string

		// Sets the version of the SDK.
		sdkVersion?: string
		...
	}

	#profile: #content & {
		...
	} & matchN(>=1, [matchN(0, [null | bool | number | string | [...] | {
		commandName!: _
		...
	}]) & {
		// An absolute path to the to the executable.
		executablePath?: strings.MinRunes(1)
		...
	}, matchN(0, [null | bool | number | string | [...] | {
		executablePath!: _
		...
	}]) & {
		// The name of the command to call.
		commandName?: strings.MinRunes(1)
		...
	}]) & {
		name!: _
		...
	}
	...
}

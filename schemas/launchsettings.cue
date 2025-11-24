// JSON schema for the Visual Studio LaunchSettings.json file.
package mypackage

import (
	"net"
	"strings"
)

#Launchsettings: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/launchsettings.json")

	// A list of debug profiles
	profiles?: [string]: #profile

	// IIS and IIS Express settings
	iisSettings?: #iisSettingContent & {
		...
	}

	#iisBindingContent: null | bool | number | string | [...] | {
		// The URL of the web site.
		applicationUrl?: net.AbsURL

		// The SSL port to use for the web site.
		sslPort?: int & <=65535 & >=0
		...
	}

	#iisSetting: #iisSettingContent & {
		...
	}

	#iisSettingContent: null | bool | number | string | [...] | {
		// Set to true to enable windows authentication for your site in
		// IIS and IIS Express.
		windowsAuthentication?: bool

		// Set to true to enable anonymous authentication for your site in
		// IIS and IIS Express.
		anonymousAuthentication?: bool

		// Site settings to use with IISExpress profiles.
		iisExpress?: #iisBindingContent & {
			...
		}

		// Site settings to use with IIS profiles.
		iis?: #iisBindingContent & {
			...
		}
		...
	}

	#profile: #profileContent & {
		...
	} & {
		commandName!: _
		...
	}

	#profileContent: null | bool | number | string | [...] | {
		// Identifies the debug target to run.
		commandName?: ("Executable" | "Project" | "IIS" | "IISExpress" | "DebugRoslynComponent" | "Docker" | "DockerCompose" | "MsixPackage" | "SdkContainer" | "WSL2") & strings.MinRunes(1)

		// The arguments to pass to the target being run.
		commandLineArgs?: string

		// An absolute or relative path to the executable.
		executablePath?: string

		// Sets the working directory of the command.
		workingDirectory?: string

		// Set to true if the browser should be launched.
		launchBrowser?: bool

		// The relative URL to launch in the browser.
		launchUrl?: string

		// Set the environment variables as key/value pairs.
		environmentVariables?: [string]: string

		// A semi-colon delimited list of URL(s) to configure for the web
		// server.
		applicationUrl?: string

		// Set to true to enable native code debugging.
		nativeDebugging?: bool

		// Set to true to disable configuration of the site when running
		// the Asp.Net Core Project profile.
		externalUrlConfiguration?: bool

		// Set to true to run the 64 bit version of IIS Express, false to
		// run the x86 version.
		use64Bit?: bool

		// Specifies the hosting model to use when running ASP.NET core
		// projects in IIS and IIS Express.
		ancmHostingModel?: "InProcess" | "OutOfProcess"

		// Set to true to enable debugging of SQL scripts and stored
		// procedures.
		sqlDebugging?: bool

		// Set to true to enable the JavaScript debugger for Microsoft
		// Edge (Chromium) based WebView2.
		jsWebView2Debugging?: bool

		// Set to true to leave the IIS application pool running when the
		// project is closed.
		leaveRunningOnClose?: bool

		// Set to true to have the debugger attach to a process on a
		// remote computer.
		remoteDebugEnabled?: bool

		// The name and port number of the remote machine in name:port
		// format.
		remoteDebugMachine?: string

		// The authentication scheme to use when connecting to the remote
		// computer.
		authenticationMode?: "None" | "Windows"

		// Set to true to enable applying code changes to the running
		// application.
		hotReloadEnabled?: bool

		// Publish all exposed ports to random ports in Docker (-P).
		publishAllPorts?: bool

		// Set to true to bind the SSL port.
		useSSL?: bool

		// The SSL port to use for the web site.
		sslPort?: int & <=65535 & >=0

		// The HTTP port to use for the web site.
		httpPort?: int & <=65535 & >=0

		// Set to true to display a message when the project is building.
		dotnetRunMessages?: bool

		// The url to enable debugging on a Blazor WebAssembly
		// application.
		inspectUri?: string

		// A relative or absolute path to the .NET project file on which
		// Roslyn component should be executed. Relative to the current
		// project's folder.
		targetProject?: string
		...
	}
	...
}

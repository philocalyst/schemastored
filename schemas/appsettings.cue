// JSON schema ASP.NET Core's appsettings.json file
package mypackage

import (
	"list"
	"net"
	"strings"
)

#Appsettings: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/appsettings.json")
	Kestrel?:           #kestrel
	Logging?:           #logging
	AllowedHosts?:      #allowedHosts
	ConnectionStrings?: #connectionStrings

	{[=~"^WebOptimizer$" & !~"^(Kestrel|Logging|AllowedHosts|ConnectionStrings)$"]: #webOptimizer}

	{[=~"^webOptimizer$" & !~"^(Kestrel|Logging|AllowedHosts|ConnectionStrings)$"]: #webOptimizer}

	{[=~"^weboptimizer$" & !~"^(Kestrel|Logging|AllowedHosts|ConnectionStrings)$"]: #webOptimizer}

	{[=~"^(cdn|Cdn)$" & !~"^(Kestrel|Logging|AllowedHosts|ConnectionStrings)$"]: #cdn}

	{[=~"^(pwa|PWA|Pwa)$" & !~"^(Kestrel|Logging|AllowedHosts|ConnectionStrings)$"]: #pwa}

	{[=~"^(ElmahIo|Elmahio|elmahIo|elmahio)$" & !~"^(Kestrel|Logging|AllowedHosts|ConnectionStrings)$"]: #ElmahIo}

	{[=~"^(nlog|Nlog|NLog)$" & !~"^(Kestrel|Logging|AllowedHosts|ConnectionStrings)$"]: #NLog}

	{[=~"^(Serilog|serilog)$" & !~"^(Kestrel|Logging|AllowedHosts|ConnectionStrings)$"]: #Serilog}

	#ElmahIo: null | bool | number | string | [...] | {
		// An elmah.io API key with the Messages | Write permission.
		ApiKey!: =~"^([0-9a-f]{32})|(#\\{.*\\}#?)$"

		// The Id of the elmah.io log to store messages in.
		LogId!: =~"^([0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12})|(#\\{.*\\}#?)$"

		// An application name to put on all error messages.
		Application?: string

		// A list of HTTP status codes (besides 404) to log even though no
		// exception is thrown.
		HandledStatusCodesToLog?: [...int]

		// Include log messages from Microsoft.Extensions.Logging as
		// breadcrumbs.
		TreatLoggingAsBreadcrumbs?: bool

		// The Id of the elmah.io heartbeat to notify.
		HeartbeatId?: =~"^([0-9a-f]{32})|(#\\{.*\\}#?)$"
		...
	}

	// NLog options
	//
	// NLog configuration
	#NLog: {
		// Automatically reload the NLog configuration when notified that
		// appsettings.json file has changed.
		autoReload?: bool

		// Throws an exception when there is a config error? If not set,
		// then throwExceptions will be used for this setting.
		throwConfigExceptions?: null | bool

		// Throws an exception when there is an error. For unit testing
		// only and advanced troubleshooting.
		throwExceptions?: bool

		// The minimal log level for the internal logger.
		internalLogLevel?: "Trace" | "Debug" | "Info" | "Warn" | "Error" | "Fatal" | "Off"

		// Write internal log to the specified filepath
		internalLogFile?: string

		// Write internal log to a console
		internalLogToConsole?: bool

		// Write internal log to a console with error stream
		internalLogToConsoleError?: bool

		// Log events below this threshold are not logged.
		globalThreshold?: "Trace" | "Debug" | "Info" | "Warn" | "Error" | "Fatal" | "Off"

		// Automatically call `LogFactory.Shutdown` on AppDomain.Unload or
		// AppDomain.ProcessExit
		autoShutdown?: bool

		// Load NLog extension packages for additional targets and layouts
		extensions?: [...{
			// Assembly Name of the NLog extension package.
			assembly?: string

			// Appends prefix to all type-names loaded from the assembly
			prefix?: string

			// Absolute filepath to the Assembly-file of the NLog extension
			// package.
			assemblyFile?: string
			...
		}]

		// variables
		//
		// Key-value pair of variables
		variables?: {
			{[=~".*"]: bool | number | string}
			...
		}

		// default wrapper
		//
		// Wrap all defined targets with this custom target wrapper.
		targetDefaultWrapper?: {
			type!: string
			...
		}

		// targets
		targets?: {
			// Wrap all defined targets using AsyncWrapper with
			// OverflowAction=Discard for better performance.
			async?: bool
			...
		}
		rules?: matchN(1, [[...#NLogRulesItem], {
			{[=~".*"]: #NLogRulesItem}
			...
		}])
		...
	}

	// NLog rule item
	//
	// Redirect LogEvents from matching Logger objects to specified
	// targets
	#NLogRulesItem: {
		// Match Logger objects based on their Logger-name. Can use
		// wildcard characters ('*' or '?').
		logger!: string

		// Rule identifier to allow rule lookup with
		// Configuration.FindRuleByName and
		// Configuration.RemoveRuleByName.
		ruleName?: string
		level?: matchN(>=1, ["Trace" | "Debug" | "Info" | "Warn" | "Error" | "Fatal", string])

		// Comma separated list of levels that this rule matches.
		levels?: string
		minLevel?: matchN(>=1, ["Trace" | "Debug" | "Info" | "Warn" | "Error" | "Fatal", string])
		maxLevel?: matchN(>=1, ["Trace" | "Debug" | "Info" | "Warn" | "Error" | "Fatal", string])
		finalMinLevel?: matchN(>=1, ["Trace" | "Debug" | "Info" | "Warn" | "Error" | "Fatal", string])

		// Name or names of a target - separated by comma. Remove this
		// property for sending events to the blackhole.
		writeTo?: string

		// Ignore further rules if this one matches.
		final?:   bool
		enabled?: bool
		filters?: matchN(1, [[...{
			type!: string

			// Result action when filter matches logevent.
			action?: "Neutral" | "Log" | "Ignore" | "LogFinal" | "IgnoreFinal"
			...
		}], {
			...
		}])

		// Default action if none of the filters match.
		filterDefaultAction?: "Neutral" | "Log" | "Ignore" | "LogFinal" | "IgnoreFinal"
		...
	}

	// Serilog appSettings
	//
	// Serilog appSettings Configuration
	#Serilog: close({
		// Schema
		//
		// Pointer to the schema against which this document should be
		// validated.
		$schema?: string

		// List of Auto-discovery of configuration assemblies
		//
		// Using section contains list of assemblies in which
		// configuration methods. Can be required depending of the
		// project type: See:
		// https://github.com/serilog/serilog-settings-configuration#using-section-and-auto-discovery-of-configuration-assemblies
		Using?: list.UniqueItems() & [..._#defs."/definitions/Serilog/definitions/AssemblyReference"]
		LevelSwitches?: close({
			{[=~"^(?<SerilogLevelSwitcherName>\\${0,1}[A-Za-z]+[A-Za-z0-9]*)$"]: _#defs."/definitions/Serilog/definitions/SerilogLogEventLevel"}
		})
		FilterSwitches?: close({
			{[=~"^(?<SerilogLevelSwitcherName>\\${0,1}[A-Za-z]+[A-Za-z0-9]*)$"]: string}
		})

		// Minimum LogLevel Threshold
		//
		// Minimum LogLevel Threshold. (Support dynamic reload if the
		// underlying IConfigurationProvider supports it)
		MinimumLevel?: matchN(1, [_#defs."/definitions/Serilog/definitions/SerilogLogEventLevel" & (string | {
			...
		}), _#defs."/definitions/Serilog/definitions/DetailedMinimumLevel" & (string | {
			...
		})])

		// Log events Properties
		//
		// This section defines a static list of key-value pairs that will
		// enrich log events.
		Properties?: [string]: string

		// Log events Enriches
		//
		// This section defines Enriches that will be applied to log
		// events.
		Enrich?: _#defs."/definitions/Serilog/definitions/MethodCallReference"

		// Log events Destructure
		//
		// This section defines Destructure.
		Destructure?: _#defs."/definitions/Serilog/definitions/MethodCallReference"

		// Log events filters
		//
		// This section defines filters that will be applied to log
		// events.
		Filter?: _#defs."/definitions/Serilog/definitions/MethodCallReference"

		// Configuration for log destination
		//
		// This section configures the sinks that log events will be
		// emitted to.
		WriteTo?: _#defs."/definitions/Serilog/definitions/MethodCallReference"

		// Configuration for log destination for auditing
		//
		// This section configures sinks for auditing, instead of regular
		// (safe) logging. Obs: When auditing is used, exceptions from
		// sinks and any intermediate filters propagate back to the
		// caller.
		AuditTo?: _#defs."/definitions/Serilog/definitions/MethodCallReference"

		{[=~"^Enrich:((?<EnvironmentVariableName>[a-zA-Z_]\\w*)|(?<ArrayIndex>\\d*))$" & !~"^(\\$schema|Using|LevelSwitches|FilterSwitches|MinimumLevel|Properties|Enrich|Destructure|Filter|WriteTo|AuditTo)$"]: _#defs."/definitions/Serilog/definitions/MethodCallReferenceItem"}

		{[=~"^Destructure:((?<EnvironmentVariableName>[a-zA-Z_]\\w*)|(?<ArrayIndex>\\d*))$" & !~"^(\\$schema|Using|LevelSwitches|FilterSwitches|MinimumLevel|Properties|Enrich|Destructure|Filter|WriteTo|AuditTo)$"]: _#defs."/definitions/Serilog/definitions/MethodCallReferenceItem"}

		{[=~"^Filter:((?<EnvironmentVariableName>[a-zA-Z_]\\w*)|(?<ArrayIndex>\\d*))$" & !~"^(\\$schema|Using|LevelSwitches|FilterSwitches|MinimumLevel|Properties|Enrich|Destructure|Filter|WriteTo|AuditTo)$"]: _#defs."/definitions/Serilog/definitions/MethodCallReferenceItem"}

		{[=~"^WriteTo:((?<EnvironmentVariableName>[a-zA-Z_]\\w*)|(?<ArrayIndex>\\d*))$" & !~"^(\\$schema|Using|LevelSwitches|FilterSwitches|MinimumLevel|Properties|Enrich|Destructure|Filter|WriteTo|AuditTo)$"]: _#defs."/definitions/Serilog/definitions/MethodCallReferenceItem"}

		{[=~"^AuditTo:((?<EnvironmentVariableName>[a-zA-Z_]\\w*)|(?<ArrayIndex>\\d*))$" & !~"^(\\$schema|Using|LevelSwitches|FilterSwitches|MinimumLevel|Properties|Enrich|Destructure|Filter|WriteTo|AuditTo)$"]: _#defs."/definitions/Serilog/definitions/MethodCallReferenceItem"}
	})

	// ASP.NET Core host filtering middleware configuration. Allowed
	// hosts is a semicolon-delimited list of host names without port
	// numbers. Requests without a matching host name will be
	// refused. Host names may be prefixed with a '*.' wildcard, or
	// use '*' to allow all hosts.
	#allowedHosts: string

	// CDN
	//
	// Definitions for WebEssentials.AspNetCore.CdnTagHelpers
	#cdn: {
		// An absolute URL used as a prefix for static resources
		url?: =~"^((//|https?://).+|)$"

		// If true, injects a <link rel='dns-prefetch'> tag that speeds up
		// DNS resolution to the CDN.
		prefetch?: bool
		...
	}

	// certificate
	//
	// Certificate configuration.
	#certificate: {
		// The certificate file path. If a file path is specified then the
		// certificate will be loaded from the file system.
		Path?: string

		// The certificate key file path. Available in .NET 5 and later.
		KeyPath?: string

		// The certificate password used to access the private key.
		Password?: string

		// The certificate subject. If a subject is specified then the
		// certificate will be loaded from the certificate store.
		Subject?: string

		// The certificate store name. Defaults to 'My'.
		Store?: string

		// The certificate store location. Defaults to 'CurrentUser'.
		Location?: "LocalMachine" | "CurrentUser"

		// A value indicating whether or not to load certificates that are
		// considered invalid. Defaults to false.
		AllowInvalid?: bool
		...
	}

	// Specifies the client certificate requirements for a HTTPS
	// connection. Defaults to 'NoCertificate'. Available in .NET 5
	// and later.
	#clientCertificateMode: "NoCertificate" | "AllowCertificate" | "RequireCertificate"

	// connection string options
	//
	// Connection string configuration. Get connection strings with
	// the IConfiguration.GetConnectionString(string) extension
	// method.
	#connectionStrings: [string]: string

	// kestrel
	//
	// ASP.NET Core Kestrel server configuration.
	#kestrel: {
		// endpoints
		//
		// Endpoints that Kestrel listens to for network requests. Each
		// endpoint has a name specified by its JSON property name.
		Endpoints?: [string]: {
			// The scheme, host name, and port the endpoint will listen on. A
			// Url is required.
			Url!:                   net.AbsURL
			Protocols?:             #protocols
			SslProtocols?:          #sslProtocols
			Certificate?:           #certificate
			ClientCertificateMode?: #clientCertificateMode

			// SNI
			//
			// Server Name Indication (SNI) configuration. This enables the
			// mapping of client requested host names to certificates and
			// other TLS settings. Wildcard names prefixed with '*.', as well
			// as a top level '*' are supported. Available in .NET 5 and
			// later.
			Sni?: [string]: {
				Protocols?:             #protocols
				SslProtocols?:          #sslProtocols
				Certificate?:           #certificate
				ClientCertificateMode?: #clientCertificateMode
				...
			}
			...
		}

		// endpoint defaults
		//
		// Default configuration applied to all endpoints. Named endpoint
		// specific configuration overrides defaults.
		EndpointDefaults?: {
			Protocols?:             #protocols
			SslProtocols?:          #sslProtocols
			ClientCertificateMode?: #clientCertificateMode
			...
		}

		// certificates
		//
		// Certificates that Kestrel uses with HTTPS endpoints. Each
		// certificate has a name specified by its JSON property name.
		// The 'Default' certificate is used by HTTPS endpoints that
		// haven't specified a certificate.
		Certificates?: [string]: #certificate
		...
	}

	// logging level options
	//
	// Log level configurations used when creating logs. Only logs
	// that exceeds its matching log level will be enabled. Each log
	// level configuration has a category specified by its JSON
	// property name. For more information about configuring log
	// levels, see
	// https://docs.microsoft.com/aspnet/core/fundamentals/logging/#configure-logging.
	#logLevel: [string]: #logLevelThreshold

	// Log level threshold.
	#logLevelThreshold: "Trace" | "Debug" | "Information" | "Warning" | "Error" | "Critical" | "None"

	// logging options
	//
	// Configuration for Microsoft.Extensions.Logging.
	#logging: {
		LogLevel?: #logLevel
		Console?: null | bool | number | string | [...] | {
			LogLevel?: #logLevel

			// Name of the log message formatter to use. Defaults to 'simple'.
			FormatterName?: string

			// formatter options
			//
			// Log message formatter options. Additional properties are
			// available on the options depending on the configured
			// formatter. The formatter is specified by FormatterName.
			FormatterOptions?: {
				// Include scopes when true. Defaults to false.
				IncludeScopes?: bool

				// Format string used to format timestamp in logging messages.
				// Defaults to null.
				TimestampFormat?: string

				// Indication whether or not UTC timezone should be used to for
				// timestamps in logging messages. Defaults to false.
				UseUtcTimestamp?: bool
				...
			}
			LogToStandardErrorThreshold?: #logLevelThreshold
			...
		}
		EventSource?: null | bool | number | string | [...] | {
			LogLevel?: #logLevel
			...
		}
		Debug?: null | bool | number | string | [...] | {
			LogLevel?: #logLevel
			...
		}
		EventLog?: null | bool | number | string | [...] | {
			LogLevel?: #logLevel
			...
		}
		ElmahIo?: null | bool | number | string | [...] | {
			LogLevel?: #logLevel
			...
		}
		ElmahIoBreadcrumbs?: null | bool | number | string | [...] | {
			LogLevel?: #logLevel
			...
		}
		{[!~"^(LogLevel|Console|EventSource|Debug|EventLog|ElmahIo|ElmahIoBreadcrumbs)$"]: {
			LogLevel?: #logLevel, ...
		}}
	}

	// The protocols enabled on the endpoint.
	#protocols: "None" | "Http1" | "Http2" | "Http1AndHttp2" | "Http3" | "Http1AndHttp2AndHttp3"

	#pwa: null | bool | number | string | [...] | {
		// The cache identifier of the service worker (can be any string).
		// Change this property to force the service worker to reload in
		// browsers.
		cacheId?: string

		// The route to the page to show when offline.
		offlineRoute?: string

		// Determines if a script that registers the service worker should
		// be injected into the bottom of the HTML page.
		registerServiceWorker?: bool

		// Determines if a meta tag that points to the web manifest should
		// be inserted at the end of the head element.
		registerWebmanifest?: bool

		// A comma separated list of routes to pre-cache when service
		// worker installs in the browser.
		routesToPreCache?: string

		// Selects one of the predefined service worker types.
		strategy?: "cacheFirst" | "cacheFirstSafe" | "minimal" | "networkFirst"
		...
	}

	// Specifies allowable SSL protocols. Defaults to 'None' which
	// allows the operating system to choose the best protocol to
	// use, and to block protocols that are not secure. Unless your
	// app has a specific reason not to, you should use this default.
	// Available in .NET 5 and later.
	#sslProtocols: [..."None" | "Tls" | "Tls11" | "Tls12" | "Tls13"]

	// web optimizer
	//
	// Settings for WebOptimizer.Core
	#webOptimizer: {
		// Determines if the "cache-control" HTTP headers should be set
		// and if conditional GET (304) requests should be supported.
		// This could be helpful to disable while in development mode.
		enableCaching?: bool

		// Determines if `<script>` and `<link>` elements should point to
		// the bundled path or a reference per source file should be
		// created. This is helpful to disable when in development mode.
		enableTagHelperBundling?: bool
		...
	}

	// Assembly Name
	//
	// .NET Assembly Name, without the file extension
	_#defs: "/definitions/Serilog/definitions/AssemblyReference": strings.MinRunes(1) & =~"^(?<AssemblyName>\\S+)$"

	// Argument Name
	//
	// A name referring to a C# Class method argument
	_#defs: "/definitions/Serilog/definitions/CSharpMethodArgumentName": strings.MinRunes(1) & =~"^(?<CSharpMethodArgumentName>[a-zA-Z_]\\w*)$"

	// Method Name
	//
	// A name referring to a C# Class method
	_#defs: "/definitions/Serilog/definitions/CSharpMethodName": strings.MinRunes(1) & =~"^(?<CSharpMethodName>[a-zA-Z_]\\w*)$"

	_#defs: "/definitions/Serilog/definitions/ComplexMethodCallReference": close({
		Name!: _#defs."/definitions/Serilog/definitions/CSharpMethodName"
		Args?: close({
			{[=~"^(?<CSharpMethodArgumentName>[a-zA-Z_]\\w*)$"]: _}
		})
	})

	// Detailed Log level.
	//
	// Detailed Log level threshold object. Allowing set log levels be
	// overridden per logging source.
	_#defs: "/definitions/Serilog/definitions/DetailedMinimumLevel": close({
		Default?:      _#defs."/definitions/Serilog/definitions/SerilogLogLevelThreshold"
		ControlledBy?: _#defs."/definitions/Serilog/definitions/LoggingLevelSwitch"

		// Logging Source Log level object.
		//
		// Set the Log level threshold or LevelSwitcher reference per
		// Logging Source.
		Override?: [string]: _#defs."/definitions/Serilog/definitions/SerilogLogLevelThreshold"
	})

	// Environment Variable Name
	//
	// A name referring to a OS Environment Variable
	_#defs: "/definitions/Serilog/definitions/EnvironmentVariableName": strings.MinRunes(1) & =~"^(?<EnvironmentVariableName>[a-zA-Z_]\\w*)$"

	// LevelSwitches name
	//
	// Log Level Switch string reference.
	_#defs: "/definitions/Serilog/definitions/LoggingLevelSwitch": =~"^(?<SerilogLevelSwitcherName>\\${0,1}[A-Za-z]+[A-Za-z0-9]*)$"

	_#defs: "/definitions/Serilog/definitions/MethodCallReference": strings.MinRunes(1) & =~"^(?<CSharpMethodName>[a-zA-Z_]\\w*)$" | list.UniqueItems() & [_, ...] & [..._#defs."/definitions/Serilog/definitions/MethodCallReferenceItem"] | {
		[string]: _#defs."/definitions/Serilog/definitions/MethodCallReferenceItem"
	}

	_#defs: "/definitions/Serilog/definitions/MethodCallReferenceItem": matchN(1, [_#defs."/definitions/Serilog/definitions/CSharpMethodName" & (null | string | {
		...
	}), _#defs."/definitions/Serilog/definitions/ComplexMethodCallReference" & (null | string | {
		...
	})])

	// A Level Switcher Name
	//
	// A name referring to a Serilog Settings Configuration Level
	// Switcher
	_#defs: "/definitions/Serilog/definitions/SerilogLevelSwitcherName": strings.MinRunes(1) & =~"^(?<SerilogLevelSwitcherName>\\${0,1}[A-Za-z]+[A-Za-z0-9]*)$"

	// Log level
	//
	// Log level threshold.
	_#defs: "/definitions/Serilog/definitions/SerilogLogEventLevel": "Verbose" | "Debug" | "Information" | "Warning" | "Error" | "Fatal"

	// Log Level or LevelSwitches name
	//
	// A Serilog Log Level or a reference to a Log Level Switch name
	// on `LevelSwitches` configuration.
	_#defs: "/definitions/Serilog/definitions/SerilogLogLevelThreshold": matchN(>=1, [_#defs."/definitions/Serilog/definitions/SerilogLogEventLevel" & string, _#defs."/definitions/Serilog/definitions/LoggingLevelSwitch" & string])
	...
}

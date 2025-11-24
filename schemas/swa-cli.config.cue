package mypackage

#Swa_cli_config: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/swa-cli.config.json")
	configurations?: [string]: matchN(2, [{
		// API folder or Azure Functions emulator address
		apiLocation?: string

		// API backend port
		apiPort?:   number
		apiPrefix?: "api"

		// Location of the build output directory relative to the
		// appLocation
		appArtifactLocation?: string

		// Location for the static app source code
		appLocation?:     string
		build?:           bool
		customUrlScheme?: string

		// Time to wait(in ms) for the dev server to start
		devserverTimeout?: number

		// CLI host address
		host?: string
		overridableErrorCode?: [...number]

		// set the cli port
		port?: number

		// Run a command at startup
		run?: string

		// Serve the app and API over HTTPS
		ssl?: bool

		// SSL certificate (.crt) to use for serving HTTPS
		sslCert?: string

		// SSL key (.key) to use for serving HTTPS
		sslKey?:                  string
		swaConfigFilename?:       "staticwebapp.config.json"
		swaConfigFilenameLegacy?: "routes.json"
		swaConfigLocation?:       string
		verbose?:                 string
		...
	}, {
		context?: string
		...
	}])
	...
}

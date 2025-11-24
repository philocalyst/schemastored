package mypackage

import "net"

#Mboats_config_0_2: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	#MBOATS

	// MBOATS Framework Properties
	#MBOATS: close({
		// 5-7 letter capitalized abbreviated word representing the
		// application
		appId!: =~"^[\\w]{5,7}$"

		// Application Name
		appName!:            string
		pageLoadTimeout?:    int & >=30000 & <=120000
		elementFindTimeout?: int & >=3 & <=15
		soundfx?:            bool
		headless?:           bool
		invocationCount?:    int & >=1 & <=5

		// The mode of test execution.
		mode?:              "local" | "remote"
		runnerParallelism?: "feature" | "scenario"
		threadCount?:       int & >=1 & <=5
		clients?:           "chrome" | "firefox" | "edge"
		clientParallelism?: "stacked" | "interleaved"
		video?:             _#defs."/definitions/MBOATS/definitions/Video"
		networkLogs?:       _#defs."/definitions/MBOATS/definitions/NetworkLogs"
		email?:             _#defs."/definitions/MBOATS/definitions/Email"
		mongodb?:           _#defs."/definitions/MBOATS/definitions/MongoDB"
		awss3?:             _#defs."/definitions/MBOATS/definitions/AWSS3"
		awsec2?:            _#defs."/definitions/MBOATS/definitions/AWSEC2"
		threadbare?:        _#defs."/definitions/MBOATS/definitions/Threadbare"
	})

	// AWS EC2 Configuration
	_#defs: "/definitions/MBOATS/definitions/AWSEC2": close({
		publicName!: string
		serverPort!: int
	})

	// AWS S3 Configuration
	_#defs: "/definitions/MBOATS/definitions/AWSS3": close({
		enabled!:         bool
		accessKeyId!:     string
		secretAccessKey!: string
		region!:          string
		bucket!:          string
		identityPoolId!:  string
	})

	// CucumberOptions
	_#defs: "/definitions/MBOATS/definitions/CucumberOptions": close({
		featuresPath!:    string
		stepdefsPackage!: string
		tagExpression!:   string
	})

	// Email Configuration
	_#defs: "/definitions/MBOATS/definitions/Email": close({
		auth!:                _#defs."/definitions/MBOATS/definitions/Email/definitions/Auth"
		invitationLinkRegex!: string
		oktaTokenRegex!:      string
	})

	// Auth
	_#defs: "/definitions/MBOATS/definitions/Email/definitions/Auth": close({
		$clientId!:     string
		$clientSecret!: string
		$refreshToken!: string
		$refreshUrl!:   net.AbsURL
	})

	// MongoDB Configuration
	_#defs: "/definitions/MBOATS/definitions/MongoDB": close({
		enabled!:          bool
		username!:         string
		password!:         string
		connectionString!: string
		database!:         string
		collection!:       _#defs."/definitions/MBOATS/definitions/MongoDB/definitions/Collection"
	})

	// Collection
	_#defs: "/definitions/MBOATS/definitions/MongoDB/definitions/Collection": close({
		report!: string
	})

	// NetworkLogs
	_#defs: "/definitions/MBOATS/definitions/NetworkLogs": close({
		enabled!:  bool
		request!:  _#defs."/definitions/MBOATS/definitions/NetworkLogs/definitions/Request"
		response!: _#defs."/definitions/MBOATS/definitions/NetworkLogs/definitions/Request"
	})

	// Request
	_#defs: "/definitions/MBOATS/definitions/NetworkLogs/definitions/Request": close({
		headers!: bool
		cookies!: bool
		body!:    bool
	})

	// Threadbare Configuration
	_#defs: "/definitions/MBOATS/definitions/Threadbare": close({
		server!: null
	})

	// Video
	_#defs: "/definitions/MBOATS/definitions/Video": close({
		enabled!:  bool
		location!: string
		format!:   string
		prefix!:   string
	})
}

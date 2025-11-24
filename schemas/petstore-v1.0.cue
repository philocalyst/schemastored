package mypackage

#Petstore_v1_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	#Welcome9

	// Capture
	#Capture: close({
		as!:   string
		json!: string
	})

	// Category
	#Category: close({
		name!: string
		id!:   int
	})

	// Config
	#Config: close({
		http!:    #HTTP
		tls!:     #TLS
		plugins!: #Plugins
		target!:  string
		phases!: [...#ConfigPhase]
		environments!: #Environments
		processor!:    string
	})

	// ConfigPhase
	#ConfigPhase: close({
		duration!:    int
		arrivalRate!: int
		name!:        string
	})

	// Delete
	#Delete: close({
		url!:     string
		name!:    string
		headers!: #DeleteHeaders
		expect!: [...#ExpectElement]
	})

	// DeleteHeaders
	#DeleteHeaders: close({
		contentType!: string
		accept!:      string
		api_key!:     string
	})

	// Dev
	#Dev: close({
		target!: string
		phases!: [...#DevPhase]
	})

	// DevPhase
	#DevPhase: close({
		duration!:    int
		arrivalRate!: int
	})

	// Environments
	#Environments: close({
		dev!: #Dev
		qa!:  #Dev
	})

	// Event
	#Event: close({
		title!:    string
		send!:     bool
		status!:   string
		priority!: string
		tags!: [...string]
	})

	// ExpectElement
	#ExpectElement: close({
		statusCode!: int
	})

	// Flow
	#Flow: close({
		post?:     #Post
		get?:      #Get
		delete?:   #Delete
		function?: string
	})

	// Get
	#Get: close({
		url!:     string
		name!:    string
		headers!: #GetHeaders
		expect!: [...#ExpectElement]
		qs?: #Qs
	})

	// GetHeaders
	#GetHeaders: close({
		contentType?: string
		accept!:      string
	})

	// HTTP
	#HTTP: close({
		timeout!: int
	})

	// JSON
	#JSON: close({
		photoUrls?: [...string]
		name?:     string
		id!:       int
		category?: #Category
		tags?: [...#Category]
		status?:     string
		username?:   string
		firstName?:  string
		lastName?:   string
		email?:      string
		password?:   string
		phone?:      string
		userStatus?: int
	})

	// MetricsByEndpoint
	#MetricsByEndpoint: close({
		useOnlyRequestNames!: bool
	})

	// Plugins
	#Plugins: close({
		expect!: #PluginsExpect
		"publish-metrics"!: [...#PublishMetric]
		"metrics-by-endpoint"!: #MetricsByEndpoint
	})

	// PluginsExpect
	#PluginsExpect: close({
		outputFormat!: string
	})

	// Post
	#Post: close({
		url!:     string
		name!:    string
		headers!: #PostHeaders
		json!:    #JSON
		expect!: [...#ExpectElement]
		capture?: [...#Capture]
	})

	// PostHeaders
	#PostHeaders: close({
		accept!:         string
		"Content-Type"!: string
	})

	// PublishMetric
	#PublishMetric: close({
		type!:   string
		host!:   string
		port!:   string
		prefix!: string
		tags!: [...string]
		event!: #Event
	})

	// Qs
	#Qs: close({
		username!: string
		password!: string
	})

	// Scenario
	#Scenario: close({
		flow!: [...#Flow]
	})

	// TLS
	#TLS: close({
		rejectUnauthorized!: bool
	})

	// Welcome9
	#Welcome9: {
		config?: #Config
		scenarios?: [...#Scenario]
		...
	}
}

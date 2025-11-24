// Traefik v2 Static Configuration
package mypackage

#Traefik_v2: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/traefik-v2.json")
	accessLog?: #typesAccessLog
	api?:       #staticAPI
	certificatesResolvers?: [string]: #staticCertificateResolver
	entryPoints?: [string]:           #staticEntryPoint
	experimental?:     #staticExperimental
	global?:           #staticGlobal
	hostResolver?:     #typesHostResolverConfig
	log?:              #typesTraefikLog
	metrics?:          #typesMetrics
	pilot?:            #staticPilot
	ping?:             #pingHandler
	providers?:        #staticProviders
	serversTransport?: #staticServersTransport
	tracing?:          #staticTracing

	#acmeConfiguration: close({
		caServer?:             string
		certificatesDuration?: int
		dnsChallenge?:         #acmeDNSChallenge
		eab?:                  #acmeEAB
		email?:                string
		httpChallenge?:        #acmeHTTPChallenge
		keyType?:              string
		preferredChain?:       string
		storage?:              string
		tlsChallenge?:         #acmeTLSChallenge
	})

	#acmeDNSChallenge: close({
		delayBeforeCheck?:        string
		disablePropagationCheck?: bool
		provider?:                string
		resolvers?: null | [...string]
	})

	#acmeEAB: close({
		hmacEncoded?: string
		kid?:         string
	})

	#acmeHTTPChallenge: close({
		entryPoint?: string
	})

	#acmeTLSChallenge: close({})

	#consulProviderBuilder: close({
		endpoints?: null | [...string]
		namespace?: string
		namespaces?: null | [...string]
		rootKey?: string
		tls?:     #typesClientTLS
		token?:   string
	})

	#consulcatalogEndpointConfig: close({
		address?:          string
		datacenter?:       string
		endpointWaitTime?: string
		httpAuth?:         #consulcatalogEndpointHTTPAuthConfig
		scheme?:           string
		tls?:              #typesClientTLS
		token?:            string
	})

	#consulcatalogEndpointHTTPAuthConfig: close({
		password?: string
		username?: string
	})

	#consulcatalogProviderBuilder: close({
		cache?:            bool
		connectAware?:     bool
		connectByDefault?: bool
		constraints?:      string
		defaultRule?:      string
		endpoint?:         #consulcatalogEndpointConfig
		exposedByDefault?: bool
		namespace?:        string
		namespaces?: null | [...string]
		prefix?:            string
		refreshInterval?:   string
		requireConsistent?: bool
		serviceName?:       string
		stale?:             bool
		watch?:             bool
	})

	#crdProvider: close({
		allowCrossNamespace?:       bool
		allowEmptyServices?:        bool
		allowExternalNameServices?: bool
		certAuthFilePath?:          string
		endpoint?:                  string
		ingressClass?:              string
		labelSelector?:             string
		namespaces?: null | [...string]
		throttleDuration?: string
		token?:            string
	})

	#datadogConfig: close({
		bagagePrefixHeaderName?: string
		debug?:                  bool
		globalTag?:              string
		globalTags?: [string]: string
		localAgentHostPort?:         string
		localAgentSocket?:           string
		parentIDHeaderName?:         string
		prioritySampling?:           bool
		samplingPriorityHeaderName?: string
		traceIDHeaderName?:          string
	})

	#dockerProvider: close({
		allowEmptyServices?:      bool
		constraints?:             string
		defaultRule?:             string
		endpoint?:                string
		exposedByDefault?:        bool
		httpClientTimeout?:       string
		network?:                 string
		swarmMode?:               bool
		swarmModeRefreshSeconds?: string
		tls?:                     #typesClientTLS
		useBindPortIP?:           bool
		watch?:                   bool
	})

	#ecsProvider: close({
		accessKeyID?:          string
		autoDiscoverClusters?: bool
		clusters?: null | [...string]
		constraints?:      string
		defaultRule?:      string
		ecsAnywhere?:      bool
		exposedByDefault?: bool
		refreshSeconds?:   int
		region?:           string
		secretAccessKey?:  string
	})

	#elasticConfig: close({
		secretToken?:        string
		serverURL?:          string
		serviceEnvironment?: string
	})

	#etcdProvider: close({
		endpoints?: null | [...string]
		password?: string
		rootKey?:  string
		tls?:      #typesClientTLS
		username?: string
	})

	#fileProvider: close({
		debugLogGeneratedTemplate?: bool
		directory?:                 string
		filename?:                  string
		watch?:                     bool
	})

	#gatewayProvider: close({
		certAuthFilePath?: string
		endpoint?:         string
		labelSelector?:    string
		namespaces?: null | [...string]
		throttleDuration?: string
		token?:            string
	})

	#haystackConfig: close({
		baggagePrefixHeaderName?: string
		globalTag?:               string
		localAgentHost?:          string
		localAgentPort?:          int
		parentIDHeaderName?:      string
		spanIDHeaderName?:        string
		traceIDHeaderName?:       string
	})

	#httpProvider: close({
		endpoint!:     string
		pollInterval?: string
		pollTimeout?:  string
		tls?:          #typesClientTLS
	})

	#ingressEndpointIngress: close({
		hostname?:         string
		ip?:               string
		publishedService?: string
	})

	#ingressProvider: close({
		allowEmptyServices?:        bool
		allowExternalNameServices?: bool
		certAuthFilePath?:          string
		endpoint?:                  string
		ingressClass?:              string
		ingressEndpoint?:           #ingressEndpointIngress
		labelSelector?:             string
		namespaces?: null | [...string]
		throttleDuration?: string
		token?:            string
	})

	#instanaConfig: close({
		enableAutoProfile?: bool
		localAgentHost?:    string
		localAgentPort?:    int
		logLevel?:          string
	})

	#jaegerCollector: close({
		endpoint?: string
		password?: string
		user?:     string
	})

	#jaegerConfig: close({
		collector?:                  #jaegerCollector
		disableAttemptReconnecting?: bool
		gen128Bit?:                  bool
		localAgentHostPort?:         string
		propagation?:                string
		samplingParam?:              number
		samplingServerURL?:          string
		samplingType?:               string
		traceContextHeaderName?:     string
	})

	#marathonBasic: close({
		httpBasicAuthUser?: string
		httpBasicPassword?: string
	})

	#marathonProvider: close({
		basic?:                  #marathonBasic
		constraints?:            string
		dcosToken?:              string
		defaultRule?:            string
		dialerTimeout?:          string
		endpoint?:               string
		exposedByDefault?:       bool
		forceTaskHostname?:      bool
		keepAlive?:              string
		respectReadinessChecks?: bool
		responseHeaderTimeout?:  string
		tls?:                    #typesClientTLS
		tlsHandshakeTimeout?:    string
		trace?:                  bool
		watch?:                  bool
	})

	#nomadEndpointConfig: close({
		address?:          string
		endpointWaitTime?: string
		region?:           string
		tls?:              #typesClientTLS
		token?:            string
	})

	#nomadProviderBuilder: close({
		constraints?:      string
		defaultRule?:      string
		endpoint?:         #nomadEndpointConfig
		exposedByDefault?: bool
		namespace?:        string
		namespaces?: null | [...string]
		prefix?:          string
		refreshInterval?: string
		stale?:           bool
	})

	#pingHandler: close({
		entryPoint?:            string
		manualRouting?:         bool
		terminatingStatusCode?: int
	})

	#pluginsDescriptor: close({
		moduleName?: string
		version?:    string
	})

	#pluginsLocalDescriptor: close({
		moduleName?: string
	})

	#rancherProvider: close({
		constraints?:               string
		defaultRule?:               string
		enableServiceHealthFilter?: bool
		exposedByDefault?:          bool
		intervalPoll?:              bool
		prefix?:                    string
		refreshSeconds?:            int
		watch?:                     bool
	})

	#redisProvider: close({
		db?: int
		endpoints?: null | [...string]
		password?: string
		rootKey?:  string
		sentinel?: #redisSentinel
		tls?:      #typesClientTLS
		username?: string
	})

	#redisSentinel: close({
		latencyStrategy?:         bool
		masterName?:              string
		password?:                string
		randomStrategy?:          bool
		replicaStrategy?:         bool
		useDisconnectedReplicas?: bool
		username?:                string
	})

	#restProvider: close({
		insecure?: bool
	})

	#staticAPI: close({
		dashboard?:          bool
		debug?:              bool
		disableDashboardAd?: bool
		insecure?:           bool
	})

	#staticCertificateResolver: close({
		acme?: #acmeConfiguration
	})

	#staticEntryPoint: close({
		address?:          string
		allowACMEByPass?:  bool
		forwardedHeaders?: #staticForwardedHeaders
		http?:             #staticHTTPConfig
		http2?:            #staticHTTP2Config
		http3?:            #staticHTTP3Config
		proxyProtocol?:    #staticProxyProtocol
		transport?:        #staticEntryPointsTransport
		udp?:              #staticUDPConfig
	})

	#staticEntryPointsTransport: close({
		keepAliveMaxRequests?: int
		keepAliveMaxTime?:     string
		lifeCycle?:            #staticLifeCycle
		respondingTimeouts?:   #staticRespondingTimeouts
	})

	#staticExperimental: close({
		http3?:             bool
		kubernetesGateway?: bool
		localPlugins?: [string]: #pluginsLocalDescriptor
		plugins?: [string]:      #pluginsDescriptor
	})

	#staticForwardedHeaders: close({
		connection?: null | [...string]
		insecure?: bool
		trustedIPs?: null | [...string]
	})

	#staticForwardingTimeouts: close({
		dialTimeout?:           string
		idleConnTimeout?:       string
		responseHeaderTimeout?: string
	})

	#staticGlobal: close({
		checkNewVersion?:    bool
		sendAnonymousUsage?: bool
	})

	#staticHTTP2Config: close({
		maxConcurrentStreams?: int
	})

	#staticHTTP3Config: close({
		advertisedPort?: int
	})

	#staticHTTPConfig: close({
		encodeQuerySemicolons?: bool
		middlewares?: null | [...string]
		redirections?: #staticRedirections
		tls?:          #staticTLSConfig
	})

	#staticLifeCycle: close({
		graceTimeOut?:              string
		requestAcceptGraceTimeout?: string
	})

	#staticPilot: close({
		dashboard?: bool
		token?:     string
	})

	#staticProviders: close({
		consul?:            #consulProviderBuilder
		consulCatalog?:     #consulcatalogProviderBuilder
		docker?:            #dockerProvider
		ecs?:               #ecsProvider
		etcd?:              #etcdProvider
		file?:              #fileProvider
		http?:              #httpProvider
		kubernetesCRD?:     #crdProvider
		kubernetesGateway?: #gatewayProvider
		kubernetesIngress?: #ingressProvider
		marathon?:          #marathonProvider
		nomad?:             #nomadProviderBuilder
		plugin?: [string]: [string]: _
		providersThrottleDuration?: string
		rancher?:                   #rancherProvider
		redis?:                     #redisProvider
		rest?:                      #restProvider
		zooKeeper?:                 #zkProvider
	})

	#staticProxyProtocol: close({
		insecure?: bool
		trustedIPs?: null | [...string]
	})

	#staticRedirectEntryPoint: close({
		permanent?: bool
		priority?:  int
		scheme?:    string
		to?:        string
	})

	#staticRedirections: close({
		entryPoint?: #staticRedirectEntryPoint
	})

	#staticRespondingTimeouts: close({
		idleTimeout?:  string
		readTimeout?:  string
		writeTimeout?: string
	})

	#staticServersTransport: close({
		forwardingTimeouts?:  #staticForwardingTimeouts
		insecureSkipVerify?:  bool
		maxIdleConnsPerHost?: int
		rootCAs?: null | [...string]
	})

	#staticTLSConfig: close({
		certResolver?: string
		domains?: null | [...#typesDomain]
		options?: string
	})

	#staticTracing: close({
		datadog?:       #datadogConfig
		elastic?:       #elasticConfig
		haystack?:      #haystackConfig
		instana?:       #instanaConfig
		jaeger?:        #jaegerConfig
		serviceName?:   string
		spanNameLimit?: int
		zipkin?:        #zipkinConfig
	})

	#staticUDPConfig: close({
		timeout?: string
	})

	#typesAccessLog: close({
		bufferingSize?: int
		fields?:        #typesAccessLogFields
		filePath?:      string
		filters?:       #typesAccessLogFilters
		format?:        string
	})

	#typesAccessLogFields: close({
		defaultMode?: string
		headers?:     #typesFieldHeaders
		names?: [string]: string
	})

	#typesAccessLogFilters: close({
		minDuration?:   string
		retryAttempts?: bool
		statusCodes?: null | [...string]
	})

	#typesClientTLS: close({
		ca?:                 string
		caOptional?:         bool
		cert?:               string
		insecureSkipVerify?: bool
		key?:                string
	})

	#typesDatadog: close({
		addEntryPointsLabels?: bool
		addRoutersLabels?:     bool
		addServicesLabels?:    bool
		address?:              string
		prefix?:               string
		pushInterval?:         string
	})

	#typesDomain: close({
		main?: string
		sans?: null | [...string]
	})

	#typesFieldHeaders: close({
		defaultMode?: string
		names?: [string]: string
	})

	#typesHostResolverConfig: close({
		cnameFlattening?: bool
		resolvConfig?:    string
		resolvDepth?:     int
	})

	#typesInfluxDB: close({
		addEntryPointsLabels?: bool
		addRoutersLabels?:     bool
		addServicesLabels?:    bool
		additionalLabels?: [string]: string
		address?:         string
		database?:        string
		password?:        string
		protocol?:        string
		pushInterval?:    string
		retentionPolicy?: string
		username?:        string
	})

	#typesInfluxDB2: close({
		addEntryPointsLabels?: bool
		addRoutersLabels?:     bool
		addServicesLabels?:    bool
		additionalLabels?: [string]: string
		address?:      string
		bucket?:       string
		org?:          string
		pushInterval?: string
		token?:        string
	})

	#typesMetrics: close({
		datadog?:    #typesDatadog
		influxDB?:   #typesInfluxDB
		influxDB2?:  #typesInfluxDB2
		prometheus?: #typesPrometheus
		statsD?:     #typesStatsd
	})

	#typesPrometheus: close({
		addEntryPointsLabels?: bool
		addRoutersLabels?:     bool
		addServicesLabels?:    bool
		buckets?: null | [...number]
		entryPoint?: string
		headerLabels?: [string]: string
		manualRouting?: bool
	})

	#typesStatsd: close({
		addEntryPointsLabels?: bool
		addRoutersLabels?:     bool
		addServicesLabels?:    bool
		address?:              string
		prefix?:               string
		pushInterval?:         string
	})

	#typesTraefikLog: close({
		filePath?: string
		format?:   string
		level?:    string
	})

	#zipkinConfig: close({
		httpEndpoint?: string
		id128Bit?:     bool
		sameSpan?:     bool
		sampleRate?:   number
	})

	#zkProvider: close({
		endpoints?: null | [...string]
		password?: string
		rootKey?:  string
		username?: string
	})
	...
}

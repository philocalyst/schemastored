// Traefik v3 Static Configuration
package mypackage

#Traefik_v3: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/traefik-v3.json")
	accessLog?: #typesAccessLog
	api?:       #staticAPI
	certificatesResolvers?: [string]: #staticCertificateResolver
	core?: #staticCore
	entryPoints?: [string]: #staticEntryPoint
	experimental?:        #staticExperimental
	global?:              #staticGlobal
	hostResolver?:        #typesHostResolverConfig
	log?:                 #typesTraefikLog
	metrics?:             #typesMetrics
	ping?:                #pingHandler
	providers?:           #staticProviders
	serversTransport?:    #staticServersTransport
	spiffe?:              #staticSpiffeClientConfig
	tcpServersTransport?: #staticTCPServersTransport
	tracing?:             #staticTracing

	#CertificateResolverTailscaleStruct: close({})

	#acmeConfiguration: close({
		caCertificates?: null | [...string]
		caServer?:             string
		caServerName?:         string
		caSystemCertPool?:     bool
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
		propagation?:             #acmePropagation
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

	#acmePropagation: close({
		delayBeforeChecks?: string
		disableANSChecks?:  bool
		disableChecks?:     bool
		requireAllRNS?:     bool
	})

	#acmeTLSChallenge: close({})

	#consulProviderBuilder: close({
		endpoints?: null | [...string]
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
		namespaces?: null | [...string]
		prefix?:            string
		refreshInterval?:   string
		requireConsistent?: bool
		serviceName?:       string
		stale?:             bool
		strictChecks?: null | [...string]
		watch?: bool
	})

	#crdProvider: close({
		allowCrossNamespace?:          bool
		allowEmptyServices?:           bool
		allowExternalNameServices?:    bool
		certAuthFilePath?:             string
		disableClusterScopeResources?: bool
		endpoint?:                     string
		ingressClass?:                 string
		labelSelector?:                string
		namespaces?: null | [...string]
		nativeLBByDefault?: bool
		throttleDuration?:  string
		token?:             string
	})

	#dockerProvider: close({
		allowEmptyServices?: bool
		constraints?:        string
		defaultRule?:        string
		endpoint?:           string
		exposedByDefault?:   bool
		httpClientTimeout?:  string
		network?:            string
		password?:           string
		tls?:                #typesClientTLS
		useBindPortIP?:      bool
		username?:           string
		watch?:              bool
	})

	#dockerSwarmProvider: close({
		allowEmptyServices?: bool
		constraints?:        string
		defaultRule?:        string
		endpoint?:           string
		exposedByDefault?:   bool
		httpClientTimeout?:  string
		network?:            string
		password?:           string
		refreshSeconds?:     string
		tls?:                #typesClientTLS
		useBindPortIP?:      bool
		username?:           string
		watch?:              bool
	})

	#ecsProvider: close({
		accessKeyID?:          string
		autoDiscoverClusters?: bool
		clusters?: null | [...string]
		constraints?:      string
		defaultRule?:      string
		ecsAnywhere?:      bool
		exposedByDefault?: bool
		healthyTasksOnly?: bool
		refreshSeconds?:   int
		region?:           string
		secretAccessKey?:  string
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
		certAuthFilePath?:    string
		endpoint?:            string
		experimentalChannel?: bool
		labelSelector?:       string
		namespaces?: null | [...string]
		nativeLBByDefault?: bool
		statusAddress?:     #gatewayStatusAddress
		throttleDuration?:  string
		token?:             string
	})

	#gatewayServiceRef: close({
		name?:      string
		namespace?: string
	})

	#gatewayStatusAddress: close({
		hostname?: string
		ip?:       string
		service?:  #gatewayServiceRef
	})

	#httpProvider: close({
		endpoint!: string
		headers?: [string]: string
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
		allowEmptyServices?:           bool
		allowExternalNameServices?:    bool
		certAuthFilePath?:             string
		disableClusterScopeResources?: bool
		disableIngressClassLookup?:    bool
		endpoint?:                     string
		ingressClass?:                 string
		ingressEndpoint?:              #ingressEndpointIngress
		labelSelector?:                string
		namespaces?: null | [...string]
		nativeLBByDefault?: bool
		throttleDuration?:  string
		token?:             string
	})

	#nomadEndpointConfig: close({
		address?:          string
		endpointWaitTime?: string
		region?:           string
		tls?:              #typesClientTLS
		token?:            string
	})

	#nomadProviderBuilder: close({
		allowEmptyServices?: bool
		constraints?:        string
		defaultRule?:        string
		endpoint?:           #nomadEndpointConfig
		exposedByDefault?:   bool
		namespaces?: null | [...string]
		prefix?:           string
		refreshInterval?:  string
		stale?:            bool
		throttleDuration?: string
		watch?:            bool
	})

	#pingHandler: close({
		entryPoint?:            string
		manualRouting?:         bool
		terminatingStatusCode?: int
	})

	#pluginsDescriptor: close({
		moduleName?: string
		settings?:   #pluginsSettings
		version?:    string
	})

	#pluginsLocalDescriptor: close({
		moduleName?: string
		settings?:   #pluginsSettings
	})

	#pluginsSettings: close({
		envs?: null | [...string]
		mounts?: null | [...string]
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
		basePath?:           string
		dashboard?:          bool
		debug?:              bool
		disableDashboardAd?: bool
		insecure?:           bool
	})

	#staticCertificateResolver: close({
		acme?:      #acmeConfiguration
		tailscale?: #CertificateResolverTailscaleStruct
	})

	#staticCore: close({
		defaultRuleSyntax?: string
	})

	#staticEntryPoint: close({
		address?:          string
		allowACMEByPass?:  bool
		asDefault?:        bool
		forwardedHeaders?: #staticForwardedHeaders
		http?:             #staticHTTPConfig
		http2?:            #staticHTTP2Config
		http3?:            #staticHTTP3Config
		observability?:    #staticObservabilityConfig
		proxyProtocol?:    #staticProxyProtocol
		reusePort?:        bool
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
		abortOnPluginFailure?: bool
		fastProxy?:            #staticFastProxyConfig
		kubernetesGateway?:    bool
		localPlugins?: [string]: #pluginsLocalDescriptor
		otlplogs?: bool
		plugins?: [string]: #pluginsDescriptor
	})

	#staticFastProxyConfig: close({
		debug?: bool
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
		maxHeaderBytes?:        int
		middlewares?: null | [...string]
		redirections?: #staticRedirections
		tls?:          #staticTLSConfig
	})

	#staticLifeCycle: close({
		graceTimeOut?:              string
		requestAcceptGraceTimeout?: string
	})

	#staticObservabilityConfig: close({
		accessLogs?: bool
		metrics?:    bool
		tracing?:    bool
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
		nomad?:             #nomadProviderBuilder
		plugin?: [string]: [string]: _
		providersThrottleDuration?: string
		redis?:                     #redisProvider
		rest?:                      #restProvider
		swarm?:                     #dockerSwarmProvider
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
		spiffe?: #staticSpiffe
	})

	#staticSpiffe: close({
		ids?: null | [...string]
		trustDomain?: string
	})

	#staticSpiffeClientConfig: close({
		workloadAPIAddr?: string
	})

	#staticTCPServersTransport: close({
		dialKeepAlive?:    string
		dialTimeout?:      string
		terminationDelay?: string
		tls?:              #staticTLSClientConfig
	})

	#staticTLSClientConfig: close({
		insecureSkipVerify?: bool
		rootCAs?: null | [...string]
		spiffe?: #staticSpiffe
	})

	#staticTLSConfig: close({
		certResolver?: string
		domains?: null | [...#typesDomain]
		options?: string
	})

	#staticTracing: close({
		addInternals?: bool
		capturedRequestHeaders?: null | [...string]
		capturedResponseHeaders?: null | [...string]
		globalAttributes?: [string]: string
		otlp?: #typesOTelTracing
		resourceAttributes?: [string]: string
		safeQueryParams?: null | [...string]
		sampleRate?:  number
		serviceName?: string
	})

	#staticUDPConfig: close({
		timeout?: string
	})

	#typesAccessLog: close({
		addInternals?:  bool
		bufferingSize?: int
		fields?:        #typesAccessLogFields
		filePath?:      string
		filters?:       #typesAccessLogFilters
		format?:        string
		otlp?:          #typesOTelLog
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
		addInternals?: bool
		datadog?:      #typesDatadog
		influxDB2?:    #typesInfluxDB2
		otlp?:         #typesOTLP
		prometheus?:   #typesPrometheus
		statsD?:       #typesStatsd
	})

	#typesOTLP: close({
		addEntryPointsLabels?: bool
		addRoutersLabels?:     bool
		addServicesLabels?:    bool
		explicitBoundaries?: null | [...number]
		grpc?:         #typesOTelGRPC
		http?:         #typesOTelHTTP
		pushInterval?: string
		serviceName?:  string
	})

	#typesOTelGRPC: close({
		endpoint?: string
		headers?: [string]: string
		insecure?: bool
		tls?:      #typesClientTLS
	})

	#typesOTelHTTP: close({
		endpoint?: string
		headers?: [string]: string
		tls?: #typesClientTLS
	})

	#typesOTelLog: close({
		grpc?: #typesOTelGRPC
		http?: #typesOTelHTTP
		resourceAttributes?: [string]: string
		serviceName?: string
	})

	#typesOTelTracing: close({
		grpc?: #typesOTelGRPC
		http?: #typesOTelHTTP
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
		compress?:   bool
		filePath?:   string
		format?:     string
		level?:      string
		maxAge?:     int
		maxBackups?: int
		maxSize?:    int
		noColor?:    bool
		otlp?:       #typesOTelLog
	})

	#zkProvider: close({
		endpoints?: null | [...string]
		password?: string
		rootKey?:  string
		username?: string
	})
	...
}

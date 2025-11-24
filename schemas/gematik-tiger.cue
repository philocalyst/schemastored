// Tiger environment configuration
//
// A configuration file for the test environment of the gematik
// Tiger test platform
package mypackage

#Gematik_tiger: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/gematik-tiger.json")
	localProxyActive?: bool
	servers?:          #."Map(String,CfgServer)-nullable"
	tigerProxy?:       #."TigerProxyConfiguration-nullable"

	#: "CfgExternalJarOptions-nullable": null | {
		activateLogs?:         bool
		activateWorkflowLogs?: bool
		arguments?: null | [...string]
		options?: null | [...string]
		workingDir?: null | string
		...
	}

	#: "CfgHelmChartOptions-nullable": null | {
		context?: null | string
		debug?:   bool
		exposedPorts?: null | [...string]
		healthcheckPods?: null | [...string]
		logPods?: null | [...string]
		nameSpace?: null | string
		podName?:   null | string
		values?: null | [...string]
		workingDir?: null | string
		...
	}

	#: "DirectReverseProxyInfo-nullable": null | {
		hostname?:               null | string
		ignoreConnectionErrors?: bool
		port?:                   null | int
		...
	}

	#: "ForwardProxyInfo-nullable": null | {
		hostname?: null | string
		noProxyHosts?: null | [...string]
		password?: null | string
		port?:     null | int
		type?:     #."TigerProxyType-nullable"
		username?: null | string
		...
	}

	#: "Map(String,CfgServer)-nullable": null | {
		[string]: #CfgServer
	}

	#: "PrivateKey-nullable": null | {
		...
	}

	#: "StoreType-nullable": matchN(>=1, [null, "PKCS12" | "JKS" | "BKS" | "PKCS8" | "PKCS1"])

	#: "TigerConfigurationPkiIdentity-nullable": matchN(>=1, [null, #TigerConfigurationPkiIdentity])

	#: "TigerFileSaveInfo-nullable": null | {
		clearFileOnBoot?: bool
		filename?:        null | string
		readFilter?:      null | string
		sourceFile?:      null | string
		writeToFile?:     bool
		...
	}

	#: "TigerPkiIdentityInformation-nullable": null | {
		filenames?: null | [...string]
		password?:  null | string
		storeType?: #."StoreType-nullable"
		...
	}

	#: "TigerProxyConfiguration-nullable": null | {
		activateForwardAllLogging?: bool
		activateRbelParsing?:       bool
		activateRbelParsingFor?: null | [...string]
		activateTlsTermination?:              bool
		activateTrafficLogging?:              bool
		adminPort?:                           int
		connectionTimeoutInSeconds?:          int
		directReverseProxy?:                  #."DirectReverseProxyInfo-nullable"
		downloadInitialTrafficFromEndpoints?: bool
		failOnOfflineTrafficEndpoints?:       bool
		fileSaveInfo?:                        #."TigerFileSaveInfo-nullable"
		forwardToProxy?:                      #."ForwardProxyInfo-nullable"
		keyFolders?: null | [...string]
		localResources?:                    bool
		maximumPartialMessageAgeInSeconds?: int
		maximumTrafficDownloadPageSize?:    int
		modifications?: null | [...#RbelModificationDescription]
		name?: null | string
		notes?: null | [...#TigerProxyNoteCommand]
		parsingShouldBlockCommunication?: bool
		password?:                        null | string
		perMessageBufferSizeInMb?:        int
		proxiedServer?:                   null | string
		proxiedServerProtocol?:           null | string
		proxyLogLevel?:                   null | string
		proxyPort?:                       null | int
		proxyRoutes?: null | [...#TigerConfigurationRoute]
		rbelBufferSizeInMb?:                 int
		rewriteHostHeader?:                  bool
		rewriteLocationHeader?:              bool
		skipDisplayWhenMessageLargerThanKb?: int
		skipParsingWhenMessageLargerThanKb?: int
		skipTrafficEndpointsSubscription?:   bool
		stompClientBufferSizeInMb?:          int
		tls?:                                #."TigerTlsConfiguration-nullable"
		trafficDownloadPageSize?:            int
		trafficEndpointConfiguration?:       #."TrafficEndpointConfiguration-nullable"
		trafficEndpointFilterString?:        null | string
		trafficEndpoints?: null | [...string]
		username?: null | string
		...
	}

	#: "TigerProxyType-nullable": matchN(>=1, [null, "http" | "https"])

	#: "TigerRouteAuthenticationConfiguration-nullable": null | {
		bearerToken?: null | string
		password?:    null | string
		username?:    null | string
		...
	}

	#: "TigerTlsConfiguration-nullable": null | {
		allowGenericFallbackIdentity?: bool
		alternativeNames?: null | [...string]
		clientSslSuites?: null | [...string]
		clientSupportedGroups?: null | [...string]
		domainName?:               null | string
		forwardMutualTlsIdentity?: #."TigerConfigurationPkiIdentity-nullable"
		masterSecretsFile?:        null | string
		ocspSignerIdentity?:       #."TigerConfigurationPkiIdentity-nullable"
		serverIdentities?: null | [...#TigerConfigurationPkiIdentity]
		serverIdentity?: #."TigerConfigurationPkiIdentity-nullable"
		serverRootCa?:   #."TigerConfigurationPkiIdentity-nullable"
		serverSslSuites?: null | [...string]
		serverTlsProtocols?: null | [...string]
		...
	}

	#: "TrafficEndpointConfiguration-nullable": null | {
		name?:       null | string
		stompTopic?: null | string
		wsEndpoint?: null | string
		...
	}

	#: "X509Certificate-nullable": matchN(>=1, [null, #X509Certificate])

	#CfgServer: {
		active?:      bool
		dependsUpon?: null | string
		environment?: null | [...string]
		exports?: null | [...string]
		externalJarOptions?:    #."CfgExternalJarOptions-nullable"
		healthcheckReturnCode?: null | int
		healthcheckUrl?:        null | string
		helmChartOptions?:      #."CfgHelmChartOptions-nullable"
		hostname?:              null | string
		logFile?:               null | string
		source?: null | [...string]
		startupPollIntervalMs?:   null | int
		startupTimeoutSec?:       null | int
		tigerProxyConfiguration?: #."TigerProxyConfiguration-nullable"
		type?:                    null | string
		uiRank?:                  int
		urlMappings?: null | [...string]
		version?: null | string
		...
	}

	#RbelModificationDescription: {
		condition?:              null | string
		deleteAfterNExecutions?: null | int
		name?:                   null | string
		regexFilter?:            null | string
		replaceWith?:            null | string
		targetElement?:          null | string
		...
	}

	#TigerConfigurationPkiIdentity: {
		certificate?: #."X509Certificate-nullable"
		certificateChain?: null | [...#X509Certificate]
		fileLoadingInformation?: #."TigerPkiIdentityInformation-nullable"
		keyId?:                  null | string
		privateKey?:             #."PrivateKey-nullable"
		...
	}

	#TigerConfigurationRoute: {
		authentication?: #."TigerRouteAuthenticationConfiguration-nullable"
		criterions?: null | [...string]
		disableRbelLogging?: bool
		from?:               null | string
		hosts?: null | [...string]
		to?: null | [...string]
		...
	}

	#TigerProxyNoteCommand: {
		jexlCriterion?: null | string
		message?:       null | string
		...
	}

	#X509Certificate: {
		type?: null | string
		...
	}
	...
}

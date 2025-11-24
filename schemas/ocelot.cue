// JSON Schema for Ocelot.json
package mypackage

#Ocelot: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/ocelot.json")

	// The Routes Schema
	Routes!: [...{
		// The Downstreampathtemplate Schema
		DownstreamPathTemplate?: =~"^(.*)$"

		// The Upstreampathtemplate Schema
		UpstreamPathTemplate?: =~"^(.*)$"

		// The Upstreamhttpmethod Schema
		UpstreamHttpMethod?: [...=~"^(.*)$"]

		// The AddHeadersToRequest Schema
		AddHeadersToRequest?: {
			...
		}

		// The AddClaimsToRequest Schema
		AddClaimsToRequest?: {
			...
		}

		// The Routeclaimsrequirement Schema
		RouteClaimsRequirement?: {
			...
		}

		// The AddQueriesToRequest Schema
		AddQueriesToRequest?: {
			...
		}

		// The Requestidkey Schema
		RequestIdKey?: =~"^(.*)$"

		// The Filecacheoptions Schema
		FileCacheOptions?: {
			// The Ttlseconds Schema
			TtlSeconds?: int

			// The Region Schema
			Region?: =~"^(.*)$"
			...
		}

		// The Routeiscasesensitive Schema
		RouteIsCaseSensitive?: bool

		// The Servicename Schema
		ServiceName?: =~"^(.*)$"

		// The Downstreamscheme Schema
		DownstreamScheme?: =~"^(.*)$"

		// The Downstreamhostandports Schema
		DownstreamHostAndPorts?: [...{
			// The Host Schema
			Host?: =~"^(.*)$"

			// The Port Schema
			Port?: int
			...
		}]

		// The Qosoptions Schema
		QoSOptions?: {
			// The Exceptionsallowedbeforebreaking Schema
			ExceptionsAllowedBeforeBreaking?: int

			// The Durationofbreak Schema
			DurationOfBreak?: int

			// The Timeoutvalue Schema
			TimeoutValue?: int
			...
		}

		// The Loadbalancer Schema
		LoadBalancer?: =~"^(.*)$"

		// The Ratelimitoptions Schema
		RateLimitOptions?: {
			// The Clientwhitelist Schema
			ClientWhitelist?: [...]

			// The Enableratelimiting Schema
			EnableRateLimiting?: bool

			// The Period Schema
			Period?: =~"^(.*)$"

			// The Periodtimespan Schema
			PeriodTimespan?: int

			// The Limit Schema
			Limit?: int
			...
		}

		// The Authenticationoptions Schema
		AuthenticationOptions?: {
			// The Authenticationproviderkey Schema
			AuthenticationProviderKey?: =~"^(.*)$"

			// The Allowedscopes Schema
			AllowedScopes?: [...]
			...
		}

		// The Httphandleroptions Schema
		HttpHandlerOptions?: {
			// The Allowautoredirect Schema
			AllowAutoRedirect?: bool

			// The Usecookiecontainer Schema
			UseCookieContainer?: bool

			// The Usetracing Schema
			UseTracing?: bool
			...
		}

		// The Dangerousacceptanyservercertificatevalidator Schema
		DangerousAcceptAnyServerCertificateValidator?: bool
		...
	}]

	// The Globalconfiguration Schema
	GlobalConfiguration?: {
		// The Requestidkey Schema
		RequestIdKey?: =~"^(.*)$"
		...
	}
	...
}

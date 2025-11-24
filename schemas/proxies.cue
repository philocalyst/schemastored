// JSON schema for Azure Functions Proxies proxies.json files
package mypackage

import "list"

#Proxies: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/proxies.json")
	close({
		$schema?: string

		// The proxies object defines the proxies that will be used by the
		// function app
		proxies!: {
			"<ProxyName>"?: #."proxy-schema"
			{[!~"^(<ProxyName>)$"]: #."proxy-schema"}
		}
	})

	#: "http-method-schema": "GET" | "POST" | "HEAD" | "OPTIONS" | "PUT" | "TRACE" | "DELETE" | "PATCH" | "CONNECT"

	#: "match-condition-schema": close({
		// Required - This defines the route template, controlling to
		// which request URLs your proxy will respond. Unlike in HTTP
		// triggers, there is no default value
		route!: string

		// This is an array of the HTTP methods to which the proxy will
		// respond. If not specified, the proxy will respond to all HTTP
		// methods on the route.
		methods?: list.UniqueItems() & [_, ...] & [...#."http-method-schema"]
	})

	#: "proxy-schema": close({
		desc?: [...string]
		matchCondition!: #."match-condition-schema"

		// The URL of the backend resource to which the request should be
		// proxied. This value may be templated. If this property is not
		// included, Azure Functions will respond with an HTTP 200 OK
		backendUri?:        string
		requestOverrides?:  #."requestOverrides-schema"
		responseOverrides?: #."responseOverrides-schema"
		debug?:             bool
		disabled?:          bool
	})

	#: "request-overrides-value-expression-schema": string

	#: "requestOverrides-schema": close({
		// This is the HTTP method which will be used to call the backend.
		"backend.request.method"?: matchN(>=1, [#."http-method-schema", #."request-overrides-value-expression-schema"])
		"backend.request.querystring.<ParameterName>"?: #."request-overrides-value-expression-schema"
		"backend.request.headers.<HeaderName>"?:        #."request-overrides-value-expression-schema"

		{[=~"^backend\\.request\\.querystring\\..+$" & !~"^(backend\\.request\\.method|backend\\.request\\.querystring\\.<ParameterName>|backend\\.request\\.headers\\.<HeaderName>)$"]: #."request-overrides-value-expression-schema"}

		{[=~"^backend\\.request\\.headers\\..+$" & !~"^(backend\\.request\\.method|backend\\.request\\.querystring\\.<ParameterName>|backend\\.request\\.headers\\.<HeaderName>)$"]: #."request-overrides-value-expression-schema"}
	})

	#: "response-overrides-value-expression-schema": string

	#: "responseOverrides-schema": close({
		"response.statusCode"?:   #."response-overrides-value-expression-schema"
		"response.statusReason"?: #."response-overrides-value-expression-schema"

		// The string representation of the body to be returned to the
		// client.
		"response.body"?: matchN(>=1, [string, {
			...
		}, [_, ...] & [...{
			...
		}]])
		"response.headers.<HeaderName>"?: #."response-overrides-value-expression-schema"

		{[=~"^response\\.headers\\..+$" & !~"^(response\\.statusCode|response\\.statusReason|response\\.body|response\\.headers\\.<HeaderName>)$"]: #."response-overrides-value-expression-schema"}
	})
}

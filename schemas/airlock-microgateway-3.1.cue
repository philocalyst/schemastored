package mypackage

import "strings"

#Airlock_microgateway_3_1: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/airlock-microgateway-3.1.json")
	close({
		apps?: [...close({
			mappings?: [...close({
				access_token?: null | close({
					// If the 'sub' claim should be extracted from the JWT and be used
					// as audit token of the current session
					audittoken?: null | bool

					// All specified claims are checked and must match the claim's
					// value of the decoded token. If a claim is an array, at least
					// one entry must match the specified regex.
					claims?: [...close({
						// The name of the claim you want to restrict.
						claim?: null | string
						regex?: matchN(2, [#."PatternDto-nullable", _])
					})]

					// If the JWT standard claims expiry (exp) and not before (nbf)
					// will be checked and must be valid.
					expiry_checked?: null | bool

					// How the token should be extracted.
					extraction?: null | close({
						// From which cookie the token should be extracted.
						cookie?: null | string
						header?: matchN(2, [#."PatternWithRewriteDto-nullable", _])

						// From which part of the request the token should be extracted.
						// Possible values are 'header', 'parameter', 'cookie'.
						mode?: matchN(>=1, [null, "header" | "parameter" | "cookie"])

						// From which query parameter the token should be extracted.
						parameter?: null | string
					})

					// List of JWKS service providers referenced by their name. Can be
					// local or remote providers.
					jwks_providers?: [...string]

					// If disabled, requests without a token are accepted. However, if
					// a token is present,it is extracted and validated and the
					// configured restrictions and role extractions are applied.
					mandatory?: null | bool

					// Specifies which roles should be extracted from the claims.
					roles?: [...close({
						// Name of the claim you want to extract a role from.
						claim?: null | string
						extraction?: matchN(2, [#."PatternWithRewriteDto-nullable", _])

						// If enabled, the expiry claim (exp) of the JWT will be used as
						// the role lifetime.
						token_lifetime?: null | bool
					})]

					// Enforce a signed JWT
					signature_mandatory?: null | bool

					// The allowed skew when checking expiry / not before in seconds.
					skew?: null | int

					// The claim to extract the technical client id from.
					tech_client_id_claim?: null | string
				})
				allow_rules?: [...close({
					content_type?: matchN(2, [#."PatternDto-nullable", _])

					// Enable the allow rule.
					enabled?: bool

					// Whether to log requests not matching this allow rule instead of
					// blocking them.
					log_only?: bool
					method?: matchN(2, [#."PatternDto-nullable", _])

					// Unique name for the allow rule. If omitted, a unique name will
					// be generated. To enable/disable the default allow rule or one
					// from a mapping_template_file, use the same name.
					name?: string
					path?: matchN(2, [#."PatternDto-nullable", _])
				})]
				api_security?: null | close({
					json_content_type?: matchN(2, [#."PatternDto-nullable", _])

					// The specification to validate against.
					openapi?: null | close({
						// If enabled, potential attack requests are only logged but not
						// blocked.
						log_only?: null | bool

						// The Microgateway mapping can be configured to rewrite the
						// incoming URL to a different back-end URL (asymmetric
						// mappings). Due to this rewriting, the incoming URL path
						// (client_view) will be different from the back-end URL path
						// (backend_view).
						path_matching?: matchN(>=1, [null, "client_view" | "backend_view"])

						// Check responses against API specification.
						response_validation?: null | bool

						// The OpenAPI specification.
						spec?: null | string

						// The OpenAPI file path.
						spec_file?: null | string
					})

					// If enabled, Microgateway parses JSON objects in requests and
					// filters JSON attributes with allow rules and deny rules.
					treat_json_objects_as_parameters?: null | bool

					// If enabled, each path segment is interpreted as a separate
					// parameter value and the deny rules for parameter values are
					// applied to it.
					treat_path_segments_as_parameters?: null | bool
				})
				auth?: null | close({
					// A list of access restrictions can be created. Each request
					// matching the combination of HTTP method and path of a access
					// restriction must have at least one of the specified roles to
					// access the service. All matching restrictions must be
					// satisfied to gain access.
					access?: [...close({
						method?: matchN(2, [#."PatternDto-nullable", _])
						path?: matchN(2, [#."PatternDto-nullable", _])

						// Can contain a list of roles for this service. Only sessions
						// that have at least one of these roles will be able to access
						// the service.
						roles?: [...string]
					})]
					client_certificate?: null | close({
						// The client certificate verification mode to use on this
						// mapping. This can be used to override the setting from the
						// virtual host with a stronger verification level (e.g. off ->
						// optional or optional -> required). Possible values are
						// 'inherit', 'optional' or 'required'.
						verification?: "inherit" | "optional" | "required"
					})

					// Defines the location of the authentication service. In case the
					// required role for the mapping is missing on the current
					// session, Airlock Gateway will redirect the client to this
					// location. If this value is missing (default), the Global
					// Denied Access URL will be used.
					denied_access_url?: null | string

					// The authentication flow, allowed values are: redirect,
					// deny_access, one_shot, one_shot_with_body, ntlm
					flow?: matchN(>=1, [null, "redirect" | "deny_access" | "one_shot" | "one_shot_with_body" | "ntlm"])

					// In order to allow clean session termination on back-end systems
					// when an Airlock Gateway session terminates, the administrator
					// can configure one logout path per mapping.
					logout_propagation_path?: null | string
				})
				backend?: null | close({
					expert_settings?: null | close({
						// Expert settings for the Security Gate.
						security_gate?: null | string
					})
					hosts?: [...close({
						// The hostname of the back-end host. Only characters a-Z,
						// numbers, and the special characters '.', ':', '-' and '_' are
						// allowed.
						name?: =~"^[A-Za-z0-9.\\-_:]+$"

						// Configuring a back-end port.
						port?: int & >=1 & <=65535

						// Allowed values are: http, https
						protocol?: "https" | "http"
					})]

					// The unique name of the back-end. Only characters a-Z, numbers,
					// and the special characters '.', ':', '-' and '_' are allowed.
					name?: =~"^[A-Za-z0-9.\\-_:]+$"
				})

				// The back-end path specifies the internal back-end path, i.e.
				// the path of the request sent to the application server.
				backend_path?: null | string

				// Specifies whether Airlock Microgateway should compress the
				// output on-the-fly for the client browser if supported and
				// requested by the browser.
				compress_response_traffic?: null | bool

				// Specifies whether the connected back-end service is allowed to
				// use the Airlock Microgateway Control API via the control
				// cookie mechanism. The Control API is normally used by
				// authentication applications to communicate with the
				// Microgateway.
				control_api?: null | bool
				cookies?: null | close({
					encrypted?: matchN(2, [#."SimplePatternDto-nullable", _])
					passthrough?: matchN(2, [#."SimplePatternDto-nullable", _])
				})
				csrf_token?: null | close({
					// Whether to enable automatic CSRF token injection and validation
					// on this mapping.
					enabled?: null | bool

					// All incoming URLs that match one of these patterns are accepted
					// by Airlock Microgateway without a valid CSRF token.
					exceptions?: null | [...close({
						path?: #."PatternWithoutInvertDto-nullable"
					})]

					// Specifies the location (e.g. /index.html) to which the client
					// is redirected if a missing or invalid CSRF token is detected.
					invalid_token_redirect_location?: null | string
				})
				deny_rule_groups?: [...close({
					// Enable deny rule group
					enabled?: null | bool
					exceptions?: [...close({
						content_type?:    #."PatternDto-nullable"
						header_name?:     #."PatternDto-nullable"
						header_value?:    #."PatternDto-nullable"
						method?:          #."PatternDto-nullable"
						parameter_name?:  #."PatternDto-nullable"
						parameter_value?: #."PatternDto-nullable"
						path?:            #."PatternDto-nullable"
					})]

					// Allowed values are: basic, standard, strict.
					level?: matchN(>=1, [null, "basic" | "standard" | "strict"])

					// If enabled, offending requests are not blocked but only logged
					log_only?: null | bool

					// If deny rule group key is defined, the settings will only
					// affect the specific deny rule group.
					rule_group_keys?: [...string]
				})]

				// The entry path specifies the external URL path the mapping
				// should be available under.
				entry_path?: null | close({
					// Whether a trailing slash is mandatory at the end of the entry
					// path or not.
					enforce_trailing_slashes?: null | bool

					// Whether to ignore case.
					ignore_case?: null | bool

					// Allowed values are: directory, regex.
					type?: matchN(>=1, [null, "directory" | "regex"])

					// This specifies the external URL path.
					value?: null | string
				})

				// Specifies whether Airlock environment cookies containing useful
				// request information are sent to the connected back-end.
				env_cookies?:     null | bool
				expert_settings?: #."ExpertSettingsDto-nullable"
				limits?: null | close({
					// The limits for HTTP parameters.
					http_limits?: null | close({
						// Defines the maximum length of a parameter name in bytes.
						max_parameter_name_length?: null | int

						// Defines the maximum length for a parameter value in bytes.
						max_parameter_value_length?: null | int

						// Defines the maximum number of parameters inside the request.
						max_parameters?: null | int
						parameter_length_exception?: matchN(2, [#."PatternDto-nullable", _])
					})

					// The limits for JSON structures.
					json_limits?: null | close({
						// Defines the maximum number of items in a single JSON array
						// (non-recursive).
						max_array_items?: null | int

						// Defines the maximum length for a JSON key, also known as 'JSON
						// property' or 'JSON object member' in bytes.
						max_key_length?: null | int

						// Defines the maximum number of keys of a single JSON object
						// (non-recursive).
						max_keys?: null | int
						max_length_exception?: matchN(2, [#."PatternDto-nullable", _])

						// Defines the maximum depth of nesting for JSON objects and JSON
						// arrays.
						max_nesting_depth?: null | int

						// Defines the maximum number of keys and array items in the whole
						// JSON document (recursive).
						max_total_entries?: null | int

						// Defines the maximum length for a JSON value (string or numbers)
						// in bytes.
						max_value_length?: null | int
					})

					// Defines the maximum path length for requests to the current
					// mapping in bytes.
					max_path_length?: null | int

					// The maximum allowed total size of the request body in bytes. It
					// specifies the number of bytes from 0 (meaning unlimited) to
					// 2147483647 (2GB) that are allowed in the request body. To
					// restrict the size of file uploads, set this limit to the
					// maximum combined size of all files uploaded at once.
					max_request_body_size?: null | int
				})

				// The Airlock Gateway mapping template file path.
				mapping_template_file?: null | string

				// The unique name of the mapping.
				name?: null | string

				// Allowed values are: production, integration.
				operational_mode?: matchN(>=1, [null, "production" | "integration"])
				parameter_pollution?: null | close({
					mixed_type?: null | close({
						// If enabled, requests are blocked if they contain the same
						// parameter names with different parameter types (e.g. "id" is
						// present as a POST parameter and as a query parameter
						// simultaneously).
						block_duplicates?: null | bool

						// If enabled, offending requests are not blocked but only logged.
						log_only?: null | bool
						parameter_name_exception?: matchN(2, [#."PatternDto-nullable", _])
					})
					same_type?: null | close({
						// If enabled, all the different values of a repeated parameter
						// are joined by comma (in order of appearance). The aggregate
						// value is then checked against deny rules (instead of the
						// individual values).
						join_duplicates?: null | bool
					})
				})

				// Specifies the priority of this mapping (highest: -999, lowest:
				// 999) when a request matches the entry path of multiple
				// mappings.
				// All mappings with entry_path.type regex must have a unique
				// priority.
				priority?: null | int & >=-999 & <=999
				request?: null | close({
					// A list of request custom actions executed in order of
					// appearance. Only one action type (e.g. add_header or
					// header_redirect) can be specified in each entry. Create
					// multiple list positions if needed.
					custom_actions?: null | [...close({
						add_header?: matchN(2, [#."SimpleHeaderActionDto-nullable", _])
						add_missing_header?: matchN(2, [#."SimpleHeaderActionDto-nullable", _])
						add_or_replace_header?: matchN(2, [#."SimpleHeaderActionDto-nullable", _])

						// An action to redirect to a URL based on the geographic location
						// of the request source IP.
						geolocation_redirect?: null | close({
							// A list of alpha-2 continent codes to redirect clients from. See
							// here:
							// https://en.wikipedia.org/wiki/List_of_sovereign_states_and_dependent_territories_by_continent_(data_file)
							continent_codes?: null | [...string]

							// A list of country codes to redirect clients from. See here for
							// alpha-2 codes to use:
							// https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2
							country_codes?: null | [...string]

							// The http status code to use on redirect
							status_code?: null | int

							// The url to redirect to.
							target_url?: null | string
						})

						// An action to redirect to a URL based on a header name or value
						// either matching the given name or value pattern on requests.
						header_redirect?: null | close({
							name?: matchN(2, [#."PatternDto-nullable", _])

							// The http status code to use on redirect
							status_code?: null | int

							// The url to redirect to.
							target_url?: null | string
							value?: matchN(2, [#."PatternDto-nullable", _])
						})

						// A unique name for this action; if not specified, a unique name
						// will be generated.
						name?: string
						remove_header?: matchN(2, [#."RemoveHeaderActionDto-nullable", _])
						rewrite_header_value?: matchN(2, [#."RewriteHeaderValueDto-nullable", _])
					})]
					default_actions?: null | [...#DefaultActionDto]
				})
				response?: null | close({
					// A list of request custom actions executed in order of
					// appearance. Only one action type (e.g. add_header or
					// header_redirect) can be specified in each entry. Create
					// multiple list positions if needed.
					custom_actions?: null | [...close({
						add_header?: matchN(2, [#."SimpleHeaderActionDto-nullable", _])
						add_missing_header?: matchN(2, [#."SimpleHeaderActionDto-nullable", _])
						add_or_replace_header?: matchN(2, [#."SimpleHeaderActionDto-nullable", _])

						// A unique name for this action; if not specified, a unique name
						// will be generated.
						name?: string
						remove_header?: matchN(2, [#."RemoveHeaderActionDto-nullable", _])

						// An action to rewrite a cookie based on patterns for cookie
						// name, domain etc.
						rewrite_cookie?: null | close({
							cookie?: matchN(2, [#."PatternDto-nullable", _])
							domain?: matchN(2, [#."PatternWithoutInvertDto-nullable", _])

							// What to replace the domain with; Can make back references to
							// the pattern used to match.
							domain_replace?: null | string

							// Whether to `add`, `keep` or `remove` the `HttpOnly` (see:
							// https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Set-Cookie#HttpOnly)
							// flag on cookies. AUTO will set the flag for encrypted cookies
							// and KEEP it for others.
							http_only_mode?: "auto" | "keep" | "remove" | "add"
							path?: matchN(2, [#."PatternWithoutInvertDto-nullable", _])

							// What to replace the path with; Can make back references to the
							// pattern used to match.
							path_replace?: null | string

							// Whether to `add`, `keep` or `remove` the `Secure` (see:
							// https://developer.mozilla.org/en-US/docs/Web/HTTP/Headers/Set-Cookie#Secure)
							// flag on cookies. AUTO will set the flag on all connections
							// that use HTTPS and remove it on others.
							secure_mode?: "auto" | "keep" | "remove" | "add"
						})
						rewrite_header_value?: matchN(2, [#."RewriteHeaderValueDto-nullable", _])

						// An action to rewrite the raw value of a cookie matching the
						// given pattern.
						rewrite_raw_cookie?: null | close({
							// A string to rewrite value pattern matches in the cookie value.
							// Can make back references to the pattern used for matching.
							replace?: null | string
							value?: matchN(2, [#."PatternWithoutInvertDto-nullable", _])
						})
					})]
					default_actions?: null | [...#DefaultActionDto]

					// Replacement rules for error responses returned by backend
					// systems.
					error_page_replacements?: null | [...close({
						// Error page file name that will be delivered to the client. (eg.
						// 400.html)
						page?: null | string
						status_code?: matchN(2, [#."SimplePatternDto-nullable", _])
					})]
					rewrites?: null | close({
						// Rewrite the body of HTTP response.
						any?: [...close({
							content?: matchN(2, [#."PatternWithoutInvertDto-nullable", _])

							// A response from the back-end server is rewritten only if the
							// response header «Content-Type» matches this regular
							// expression.
							content_type?: string

							// This is the target string which will replace the string matched
							// by Content Pattern
							to?: null | string
						})]

						// Rewriting HTML content may be necessary to modify URLs in the
						// HTML content if the application creates absolute or incorrect
						// links because it is not reverse proxy compatible
						html?: [...close({
							// This list defines the content to rewrite. Possible values are
							// 'url', event', 'embedded'.
							options?: [..."url" | "event" | "embedded"]

							// This is the target string which will replace the string matched
							// by URL Pattern
							to?: null | string
							url?: matchN(2, [#."PatternWithoutInvertDto-nullable", _])
						})]

						// Rewrite the json body of http responses.
						json?: [...close({
							content?: matchN(2, [#."PatternWithoutInvertDto-nullable", _])

							// The json path of the the property to rewrite.
							path?: string

							// This is the target content to replace the matched part with.
							replace?: string
						})]

						// Rewrite option to modify the HTTP redirect location header sent
						// from the back-end server before it is sent to the client.
						location_header?: [...close({
							// This is the target string which will replace the string matched
							// by URL Pattern
							to?: null | string
							url?: matchN(2, [#."PatternWithoutInvertDto-nullable", _])
						})]
					})
				})

				// Allowed values are: enforce_session, optional_session,
				// optional_session_no_refresh, ignore_session
				session_handling?: matchN(>=1, [null, "enforce_session" | "optional_session" | "optional_session_no_refresh" | "ignore_session"])

				// Allowed values are: block, terminate_session, notify.
				threat_handling?: matchN(>=1, [null, "terminate_session" | "block" | "notify"])
				timeouts?: null | close({
					// Defines the time in seconds Airlock Microgateway will wait for
					// the back-end HTTP response. In case the request runs into the
					// timeout, Airlock Microgateway will deliver an error page with
					// the corresponding HTTP 503 status code.
					backend_http_response?: null | int

					// Defines the minimum session idle time in seconds for this
					// mapping. The value will be ignored if minimum session idle
					// timeout is smaller or equal to the global session idle timeout
					// setting.
					idle_session?: null | int
				})
			})]
			virtual_host?: null | close({
				// Additional hostnames which refer to this virtual host.
				aliases?: [...string]
				auth?: null | close({
					client_certificate?: null | close({
						// The concatenated certificates of the CAs which are sent to the
						// client during the SSL handshake, in PEM format.
						ca_selection?: null | string

						// The file containing the selection CA certificates.
						ca_selection_file?: null | string

						// The concatenated certificates of the CAs which are used as
						// trust anchor during chain validation, in PEM format.
						ca_validation?: null | string

						// The file containing the validation CA certificates.
						ca_validation_file?: null | string

						// PEM representation of certificate revocation lists. If a client
						// certificate is on such a list it will not be accepted.
						// Although Airlock provides this functionality, it is
						// recommended to check certificates against CRLs and other types
						// of blacklists within the authentication service and not in
						// Airlock.
						crl?: null | string

						// The file containing the crl.
						crl_file?: null | string

						// Defines the default verification mode for client certificates
						// on this virtual host. Possible values are 'off', 'optional' or
						// 'required'.
						verification?: "off" | "optional" | "required"

						// Maximum number of intermediate certificate issuers.
						verification_depth?: int
					})
				})
				certificate?: null | close({
					// List of certificates of the CA chain for the certificate.
					ca_chain?: null | string

					// The CA chain file path.
					ca_chain_file?: null | string

					// The certificate in PEM format.
					certificate?: null | string

					// The certificate file path.
					certificate_file?: null | string

					// The private key for the certificate in PEM format.
					privatekey?: null | string

					// The private key file path
					privatekey_file?: null | string
				})

				// Specifies whether encoded slashes (%2F) are allowed in URL
				// path. Attention: combinations of client certificates per
				// mapping and enabled encoded slashes in the same virtual host
				// might result in configurations where client certificate
				// evaluation might be evaded.
				encoded_slashes?: bool
				expert_settings?: #."ExpertSettingsDto-nullable"

				// The hostname of the virtual host.
				hostname?: string

				// Specifies whether HTTP/2 connections are enabled for this host.
				http2_enabled?: bool

				// Specifies whether HTTP connections are enabled for this host.
				http_enabled?: bool

				// Specifies the port on which this host listens for HTTP
				// connections.
				http_port?: int & >=1 & <=65535

				// Specifies whether HTTPS connections are enabled for this host.
				https_enabled?: bool

				// Specifies the port on which this host listens for HTTPS
				// connections.
				https_port?: int & >=1 & <=65535

				// The logical name of the virtual host.
				name?: string
				redirects?: null | [...close({
					// The destination can be relative to the current virtual host or
					// an absolute URL including protocol and host. Relative redirect
					// paths are extended with the incoming scheme and host header.
					dest!: strings.MinRunes(1) & =~"^(http://|https://|ftp://|/)\\S*?$"
					path!: matchN(2, [#PatternWithoutInvertDto, _])

					// The returned status code. Must be one of: [301, 302, 303, 307,
					// 308]
					status_code?: int & >=301 & <=308
				})]

				// Specifies the domain for Airlock's session cookie if the cookie
				// is created inside this virtual host.
				session_cookie_domain?: null | string

				// Specifies the cookie path for Airlock's session cookie if the
				// cookie is created inside this virtual host.
				session_cookie_path?: string

				// Specifies whether a virtual host should reply only to requests
				// that match the hostname or any of its server alias names.
				strict_fqdn?: bool
			})
		})]

		// Custom deny rule groups that can be referenced in mappings on
		// top of the built in Airlock deny rules.
		deny_rule_groups?: [...close({
			// Filter rule that blocks requests based on the evaluation of
			// different request attributes.
			deny_rules?: [...close({
				content_type?: #."PatternDto-nullable"
				header_name?:  #."PatternDto-nullable"
				header_value?: #."PatternDto-nullable"
				method?:       #."PatternDto-nullable"

				// Unique name. In order to prevent overriding built-in deny
				// rules, the name may not start with '(default)'.
				name?:            string
				parameter_name?:  #."PatternDto-nullable"
				parameter_value?: #."PatternDto-nullable"
				path?:            #."PatternDto-nullable"

				// Unique short name. In order to prevent overriding built-in deny
				// rules, the name may not start with '(default)'.
				rule_key?: string
			})]

			// Unique name. In order to prevent overriding built-in deny rule
			// group, the name may not start with '(default)'.
			name?: string

			// Unique short name. In order to prevent overriding built-in deny
			// rule group, the name may not start with '(default)'.
			rule_group_key?: string
		})]
		expert_settings?: #."ExpertSettingsDto-nullable"

		// JWKS Providers which can be referenced in
		// apps[].mappings[].access_token.
		jwks_providers?: null | close({
			// JWKS providers that are configured statically.
			local?: [...close({
				// Name of JWKS issuer. Corresponds to the 'Issuer' field in JWT.
				issuer?: null | string

				// JSON Object that represents the set of JWKS.
				jwks?: null | string

				// JSON file with the definitions of JWKS.
				jwks_file?: null | string

				// Name by which provider is referenced. Must be unique.
				name!: string
			})]

			// Refresh interval for fetching from remote JWKS providers in
			// seconds.
			refresh_interval?: int

			// Remote JWKS providers which are fetched according to the
			// jwks_providers.refresh_interval.
			remote?: [...close({
				// Name of JWKS issuer. This value is used to restrict the usage
				// of the JWKS to JWTs with a matching issuer (claim 'iss').
				issuer?: null | string

				// Name by which provider is referenced. Must be unique.
				name!: string

				// URL of JWKS service provider.
				service_url!: string

				// tls
				tls?: close({
					// The TLS cipher suite to use. For documentation visit
					// www.openssl.org and search for 'ciphers'.
					cipher_suite?: string
					client?: null | close({
						// List of certificates of the CA chain for the certificate.
						ca_chain?: null | string

						// The CA chain file path.
						ca_chain_file?: null | string

						// The certificate in PEM format.
						certificate?: null | string

						// The certificate file path.
						certificate_file?: null | string

						// The private key for the certificate in PEM format.
						privatekey?: null | string

						// The private key file path
						privatekey_file?: null | string
					})

					// Force new session for each request.
					force_new_session?: bool

					// The TLS protocol to use. For the description of the default
					// values see the Gateway documentation for 'Supported SSL/TLS
					// versions'.
					protocol?: "DEFAULT" | "TLSv1_0" | "TLSv1_1" | "TLSv1_2" | "TLSv1_3"
					server?: null | close({
						// The concatenated certificates of the CAs which are used as
						// trust anchor during chain validation, in PEM format.
						ca_validation?: null | string

						// The file containing the validation CA certificates.
						ca_validation_file?: null | string

						// Verification which involves a server identity check to mitigate
						// man in the middle attacks.
						host_name_verification?: bool
					})
				})
			})]
		})

		// The encoded license.
		license?: null | string

		// The license file path.
		license_file?: null | string
		log?: null | close({
			// Allowed values are: info, trace
			level?: "info" | "trace"
		})

		// metrics
		//
		// Configuration for metrics sending.
		metrics?: close({
			// statsd
			//
			// Use this to enable sending metrics using the statsd protocol.
			statsd?: close({
				// Enable sending of statsd metrics. Default is 'true'
				enabled?: bool
			})
		})
		remote_ip?: null | close({
			// If set, Airlock Microgateway will treat the value of this
			// header field as the useragent IP address.<br />Common values
			// are 'X-Forwarded-For' or 'X-Client-IP'.<br
			// /><strong>Warning</strong>: Make sure that internal_proxies is
			// correctly configured for your setup.
			header!: string

			// List of hostnames, IP addresses or IP address ranges (e.g.
			// 10.0.0.0/8) to trust as presenting a valid Remote-IP header.
			internal_proxies!: [...string]
		})
		session?: null | close({
			// Specifies the passphrase for the passphrase based encryption
			// mechanism (PBE).
			encryption_passphrase?: null | string

			// The path of the passphrase file.
			encryption_passphrase_file?: null | string

			// Specifies the amount of idle time in seconds, after which an
			// Airlock Microgateway session is terminated. This timeout
			// should be smaller than all other session timeouts of your
			// back-end applications. Even if the timeout can be configured
			// in seconds, per default the resolution of the idle session
			// timeout check is 5 seconds only.
			idle_timeout?: int

			// Specifies the absolute lifetime of an Airlock Microgateway
			// session in seconds. After this time a session will be
			// terminated.
			lifetime?: int

			// Name of the hosts running the Redis Server.
			redis_hosts?: [...string]

			// Defines the redis session store connection mode. By default,
			// the Microgateway tries to determine the connection mode
			// depending on the number of redis hosts configured:<br />-
			// server mode if only one host is configured<br />- cluster mode
			// if several hosts are configured<br /><br />Allowed values are:
			// server, cluster and disabled.
			store_mode?: "server" | "cluster" | "disabled"
		})
	})

	#: "ExpertSettingsDto-nullable": null | close({
		// Expert settings for the Apache httpd.
		apache?: null | string

		// Expert settings for the Security Gate.
		security_gate?: null | string
	})

	#: "PatternDto-nullable": null | close({
		// Whether to ignore case.
		ignore_case?: bool

		// Whether to invert the match.
		inverted?: bool

		// A regex pattern used to match, cannot be empty. If you need a
		// pattern that matches every string use ".*"
		pattern!: string
	})

	#: "PatternWithRewriteDto-nullable": null | close({
		regex?: matchN(2, [#."PatternDto-nullable", _])

		// The rewrite expression.
		substitution?: null | string
	})

	#: "PatternWithoutInvertDto-nullable": matchN(>=1, [null, #PatternWithoutInvertDto])

	#: "RemoveHeaderActionDto-nullable": null | close({
		name?: matchN(2, [#."PatternDto-nullable", _])
		value?: matchN(2, [#."PatternDto-nullable", _])
	})

	#: "RewriteHeaderValueDto-nullable": null | close({
		name?: matchN(2, [#."PatternDto-nullable", _])

		// A string to rewrite the header value with. Can make
		// back-references to the header value pattern.
		replace?: null | string
		value?: matchN(2, [#."PatternDto-nullable", _])
	})

	#: "SimpleHeaderActionDto-nullable": null | close({
		// The name of the header to add.
		name?: null | string

		// The value of the header to add.
		value?: null | string
	})

	#: "SimplePatternDto-nullable": null | close({
		// The actual pattern.
		pattern?: null | string
	})

	// dto action
	#DefaultActionDto: close({
		// Enable this default header action
		enabled?: null | bool

		// Name of the default header action
		name?: null | string
	})

	// pattern
	#PatternWithoutInvertDto: close({
		// Whether to ignore case.
		ignore_case?: bool

		// A regex pattern used to match, cannot be empty. If you need a
		// pattern that matches every string use ".*"
		pattern!: string
	})
}

// Monika monitoring configuration schema
package mypackage

#Monika_config_schema: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://github.com/hyperjumptech/monika/main/monika-config-schema.json")
	close({
		// Probes
		//
		// Probe is a description of the target, methods, timing and
		// payloads to begin monitoring/probing a target.
		probes?: [...close({
			// Id
			//
			// Unique string identification of the probe
			id!: string

			// Name
			//
			// A human-readible probe name
			name?: string

			// Description
			//
			// Description of the probe
			description?:       string
			interval?:          #interval
			postgres?:          #postgres
			redis?:             #redis
			mongo?:             #mongo
			mariadb?:           #mariadb
			mysql?:             #mariadb
			requests?:          #requests
			socket?:            #socket
			incidentThreshold?: #incidentThreshold
			recoveryThreshold?: #recoveryThreshold
			alerts?:            #alerts
			ping?:              #ping
		})]

		// Notifications
		//
		// Alerts of incidents and recoveries will be sent via these
		// notification channels
		notifications?: [...matchN(>=1, [close({
			// Unique notification id
			id!:   string
			type!: "desktop"
		}), close({
			// Unique notification id
			id!:   string
			type!: "discord"

			// Data for your payload
			data!: close({
				url!: #urlFormat
			})
		}), close({
			// Unique notification id
			id!:   string
			type!: "workplace"

			// Data for your payload
			data!: close({
				// Thread id is the set of numbers at the end of the url
				thread_id!: string

				// Workplace access token for custom integration
				access_token!: string
			})
		}), close({
			// Unique notification id
			id!:   string
			type!: "google-chat"

			// Data for your payload
			data!: close({
				url!: #urlFormat
			})
		}), close({
			// Unique notification id
			id!:   string
			type!: "lark"

			// Data for your payload
			data!: close({
				url!: #urlFormat
			})
		}), close({
			id!:   string
			type!: "mailgun"

			// Data for your payload
			data!: close({
				// An array of email addresses that will receive the e-mail from
				// Monika
				recipients!: [...string]

				// Mailgun account API key, mailgun registered key to identify
				// your account
				apiKey!: string

				// The domain to set in Mailgun
				domain!: string
			})
		}), close({
			// Unique notification id
			id!:   string
			type!: "teams"

			// Data for your payload
			data!: close({
				url!: #urlFormat
			})
		}), close({
			// Unique notification id
			id!:   string
			type!: "monika-notif"

			// Data for your payload
			data!: close({
				url!: #urlFormat
			})
		}), close({
			// Unique pagerduty notif id
			id!:   string
			type!: "pagerduty"

			// An array of email addresses that will receive the e-mail from
			// Monika
			data!: [...close({
				// Pagerduty integration key
				key!: string

				// Monika Probe ID
				probeID!: string
			})]
		}), close({
			// Unique sendgrid notification id
			id!:   string
			type!: "sendgrid"

			// Data for your payload
			data!: close({
				// A string of email addresses that has been verified in your
				// sendgrid account
				sender!: string

				// An array of email addresses that will receive the e-mail from
				// Monika
				recipients!: [...string]

				// Sendgrid account api key, sendgrid registered key to identify
				// your account
				apiKey!: string
			})
		}), close({
			// Unique slack notification id
			id!:   string
			type!: "slack"

			// Data for your payload
			data!: close({
				url!: #urlFormat
			})
		}), close({
			// Unique smtp notification id
			id!:   string
			type!: "smtp"

			// Data for your payload
			data!: {
				// An array of email address that will receive the email from
				// Monika
				recipients!: [...string]

				// The smtp host that you will be using for sending the email
				hostname!: string

				// The port allowed to be used for sending mail in your host
				port!: int

				// Registered username on your smtp server
				username?: string

				// The password set for your username
				password?: string
				...
			}
		}), close({
			// Notification identity number
			id!:   string
			type!: "statuspage"

			// Data for your payload
			data!: close({
				// Statuspage API key
				apiKey!: string

				// Statuspage page ID
				pageID!: string
			})
		}), close({
			// Unique telegram notification id
			id!:   string
			type!: "telegram"

			// Data for your payload
			data!: close({
				// The ID of the group where the bot should send the messages
				group_id!: string

				// Token for your telegram bot
				bot_token!: string
			})
		}), close({
			// Unique webhook notification id
			id!:   string
			type!: "webhook"

			// Data for your payload
			data!: close({
				url!: #urlFormat
			})
		}), close({
			// Unique whatsapp notification id
			id!:   string
			type!: "whatsapp"

			// Data for your payload
			data!: close({
				// An array of phone numbers registered for WhatsApp, should start
				// with your controu code number
				recipients!: [...string]
				url!: #urlFormat

				// Your WhatsApp API username
				username!: string

				// Your Whatsapp API user password
				password!: string
			})
		}), close({
			// Unique Dingtalk notification id
			id!:   string
			type!: "dingtalk"

			// Data for your payload
			data!: close({
				// the token of your Dingtalk account
				access_token!: string
			})
		}), close({
			// Unique Pushover notification id
			id!:   string
			type!: "pushover"

			// Data for your payload
			data!: close({
				// Pushover application token
				token!: string

				// Pushover user key
				user!: string
			})
		}), close({
			// Unique Gotify notification id
			id!:   string
			type!: "gotify"

			// Data for your payload
			data!: close({
				// Gotify application token
				token!: string

				// Gotify base url
				url!: string
			})
		}), close({
			// Unique opsgenie notification id
			id!:   string
			type!: "opsgenie"

			// Data for your payload
			data!: close({
				// Opsgenie application token
				geniekey!: string
			})
		}), close({
			// Unique notification id
			id!:   string
			type!: "pushbullet"

			// Data for your payload
			data!: close({
				// Pushbullet application token.
				token!: string

				// Pushbullet device identifier (optional)
				deviceID?: string
			})
		}), close({
			// The type of notification
			id!:   string
			type!: "instatus"

			// Data for your payload
			data!: close({
				// Instatus API key
				apiKey!: string

				// Instatus Page ID
				pageID!: string
			})
		})])]

		// Database internal configuration
		db_limit?: close({
			// Maximum Monika database size
			max_db_size!: number

			// Delete strategy when limit reached
			deleted_data!: int

			// Schedule to trim the db in crontab
			cron_schedule!: string
		})

		// Status notification
		//
		// Sends status notification periodically according to a cron
		// schedule. Set to false to disable.
		"status-notification"?: string

		// Certificate
		//
		// Check validity of your TLS certificate(s).
		certificate?: close({
			// The list of domains to check
			domains!: [...matchN(>=1, [string, close({
				// Hostname to check
				domain!: string

				// Custom HTTPs Options
				options?: {
					path?: string
					...
				}
			})])]

			// The number of days to send notification to user before the
			// domain expires
			reminder?: int
		})

		// Monika configuration version
		//
		// Monika configuration version
		version?: string
	})

	// Alerts
	//
	// The condition which will trigger an alert and the subsequent
	// notification
	#alerts: [...matchN(>=1, [close({
		// Id
		//
		// Unique string identification of the alert
		id?: string

		// Assertion
		//
		// An expression that will trigger an alert when its is logically
		// true. See the assertions here:
		// https://monika.hyperjump.tech/guides/alerts#alert-query
		assertion!: string

		// Message
		//
		// Message that will be sent to the notification channel
		message!: string
	}), close({
		// Id
		//
		// Unique string identification of the alert
		id?: string

		// Query
		//
		// Note: Query is deprecated, please use assertion
		query!: string

		// Message
		//
		// Message that will be sent to the notification channel
		message!: string
	})])]

	// Body
	//
	// The data bytes transmitted in an HTTP transaction message
	// immediately following the headers if there are any
	#body: _

	// Headers
	//
	// A list of strings sent and received by both the client program
	// and server on every HTTP request and response
	#headers: {
		// Media type(s) that is/are acceptable for the response
		Accept?: string

		// Character sets that are acceptable
		"Accept-Charset"?: string

		// List of acceptable encodings
		"Accept-Encoding"?: string

		// Authentication credentials for HTTP authentication
		Authorization?: string

		// Used to specify directives that must be obeyed by all caching
		// mechanisms along the request-response chain
		"Cache-Control"?: string

		// An HTTP cookie previously sent by the server with Set-Cookie
		Cookie?: string

		// General header that allows the sender or client to specify
		// options that are desired for that particular connection
		Connection?: string

		// The Media type of the body of the request (used with POST and
		// PUT requests
		"Content-Type"?: string

		// General header used to inform how long a persistent connection
		// should stay open
		"Keep-Alive"?: string

		// Initiates a request for cross-origin resource sharing (asks
		// server for Access-Control-* response fields)
		Origin?: string

		// This is the address of the previous web page (referrer) from
		// which a link to the currently requested page was followed
		Referer?: string

		// The user agent string of the user agent
		"User-Agent"?: string
		...
	}

	// Number of times an alert should return true before Monika sends
	// incident notifications
	#incidentThreshold: int

	// Interval
	//
	// The number of seconds to repeat the probe
	#interval: int

	// MariaDB/Mysql
	//
	// Monitor MariaDB/Mysql health
	#mariadb: [...close({
		// Database host
		//
		// The hostname or IP address of the database server
		host!: string

		// Port number
		//
		// Port number used by your database server
		port!: int

		// Username
		//
		// User with access to the database
		username!: string

		// Password
		//
		// User password for authentication
		password!: string

		// Database
		database!: _
	})]

	// MongoDB
	//
	// Monitor MongoDB health
	#mongo: [...{
		// MongoDB URI
		//
		// The hostname or IP address of the MongoDB server
		uri?: string

		// MongoDB host
		//
		// The hostname or IP address of the MongoDB server
		host?: string

		// Port number
		//
		// Port number used for the MongoDB
		port?: int

		// Password
		//
		// Password used for the MongoDB AUTH, if set.
		password?: string

		// Username
		//
		// Username used for the MongoDB AUTH, if set.
		username?: string
		...
	}]

	// Ping
	//
	// The ICMP ping probe
	#ping: [...close({
		// Uri
		//
		// The uri address to probe
		uri!: string
	})]

	// Postgres
	//
	// Monitor postgres readiness
	#postgres: [...matchN(>=1, [close({
		// URI connection
		//
		// Postgres uri connection configuration
		uri!: string
	}), {
		// Postgres host address to connect to
		host!: string

		// Port
		//
		// Postgres port to connect to
		port!: int

		// Database
		//
		// Name of the database
		database!: string

		// Username
		//
		// Username with access to the database
		username?: string

		// Password
		//
		// User's database password
		password?: string
		...
	}])]

	// Number of times an alert should return false before Monika
	// sends recovery notifications
	#recoveryThreshold: int

	// Redis
	//
	// Monitor redis health
	#redis: [...matchN(>=1, [{
		// URI connection
		//
		// redis uri connection configuration
		uri!: string
		...
	}, {
		// Redis host
		//
		// The hostname or IP address of the redis server
		host!: string

		// Port number
		//
		// Port number used for the redis
		port!: int

		// Password
		//
		// Password used for the redis AUTH, if set.
		password?: string

		// Username
		//
		// Username used for the redis AUTH, if set.
		username?: string
		...
	}])]

	// Requests
	//
	// The http or ping request to probe for
	#requests: [...close({
		// Id
		//
		// Unique string identification of the request
		id?: string

		// HTTP Method
		//
		// The http method
		method?: "CONNECT" | "DELETE" | "GET" | "HEAD" | "LINK" | "OPTIONS" | "PATCH" | "POST" | "PURGE" | "PUT" | "TRACE" | "UNLINK"

		// Url
		//
		// The remote URL address to probe
		url!: string

		// Timeout
		//
		// Set the timeout for the request in milliseconds, default is 10
		// seconds
		timeout?: int

		// SaveBody
		//
		// Should response body be saved in the database
		saveBody?: bool
		alerts?:   #alerts

		// AllowUnauthorized
		//
		// If defined and to true, the request will ignore SSL certificate
		// validity
		allowUnauthorized?: bool
		body?:              #body

		// Follow Redirects
		//
		// The request follows redirects as many times as specified here
		followRedirects?: int
		headers?:         #headers

		{[=~"ping" & !~"^(id|method|url|timeout|saveBody|alerts|allowUnauthorized|body|followRedirects|headers)$"]: bool}
	})]

	// Socket
	//
	// Socket is a TCP type request
	#socket: close({
		// Address to your host
		host!: string

		// Port
		//
		// Host port to connect to
		port!: int

		// Data
		//
		// Data payload for the request
		data!: string
	})

	#urlFormat: =~"^https?://"
}

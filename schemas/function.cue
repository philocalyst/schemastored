// JSON schema for Azure Functions function.json files
package mypackage

#Function: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/function.json")

	// If set to true, marks the function as disabled (it cannot be
	// triggered).
	disabled?: bool

	// If set to true, the function will not be loaded, compiled, or
	// triggered.
	excluded?: bool

	// Optional path to function script file.
	scriptFile?: string

	// Optional named entry point.
	entryPoint?: string

	// For C# precompiled functions only. If set to 'attributes', use
	// WebJobs attributes to specify bindings. Otherwise, use the
	// 'bindings' property of this function.json.
	configurationSource?: "attributes" | "config"

	// Retry policy of function execution failures.
	retry?: {
		// Retry strategy to use for retrying function executions
		strategy?: "exponentialBackoff" | "fixedDelay"

		// The maximum number of retries allowed per function execution.
		// -1 means to retry indefinitely.
		maxRetryCount?: int

		// Value indicating the delayInterval for function execution
		// retries when using FixedDelay strategy.
		delayInterval?: matchN(1, [=~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$", null])

		// Value indicating the minimumInterval for function execution
		// retries when using ExponentialBackoff strategy.
		minimumInterval?: matchN(1, [=~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$", null])

		// Value indicating the maximumInterval for function execution
		// retries when using ExponentialBackoff strategy.
		maximumInterval?: matchN(1, [=~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$", null])
		...
	}

	// A list of function bindings.
	bindings?: [...matchN(1, [#dynamicBinding, matchN(1, [#serviceBusBinding, #blobBinding, #manualTriggerBinding, #eventHubBinding, #timerTriggerBinding, #queueBinding, #httpBinding, #mobileBinding, #documentDBBinding, #tableBinding, #notificationHubBinding, #twilioSmsBinding, #sendGridBinding, #sqlBinding, #kustoBinding, #mySqlBinding])]) & #bindingBase]

	#bindingBase: null | bool | number | string | [...] | {
		name!:      string
		type!:      string
		direction!: "in" | "out" | "inout"

		// The data type hint for the binding parameter (string, binary,
		// or stream).
		dataType?: "string" | "binary" | "stream"
		...
	}

	#blobBinding: matchN(1, [null | bool | number | string | [...] | {
		type?:      "blobTrigger"
		direction?: "in"
		...
	}, null | bool | number | string | [...] | {
		type?: "blob"
		...
	}]) & (null | bool | number | string | [...] | {
		// The path to the blob container
		path?: string

		// An app setting (or environment variable) with the storage
		// connection string to be used by this binding.
		connection?: string
		...
	})

	#documentDBBinding: matchN(1, [null | bool | number | string | [...] | {
		direction?: "in"

		// This is the id for the record to retrieve.
		id?: string

		// This is the query to run against the collection.
		sqlQuery?: string
		...
	}, null | bool | number | string | [...] | {
		direction?: "out"

		// When true, your database and collection will be created
		// automatically.
		createIfNotExists?: bool
		...
	}]) & (null | bool | number | string | [...] | {
		type?: "documentDB"

		// This is the connection string for your DocumentDB account.
		connection?: string

		// This is the name of the database within your DocumentDB account
		// to which data will be written.
		databaseName?: string

		// This is the name of the collection within your database to
		// which data will be written.
		collectionName?: string
		...
	})

	#dynamicBinding: null | bool | number | string | [...] | {
		type?: matchN(0, ["serviceBusTrigger" | "serviceBus" | "blobTrigger" | "blob" | "manualTrigger" | "eventHubTrigger" | "eventHub" | "timerTrigger" | "queueTrigger" | "queue" | "httpTrigger" | "http" | "mobileTable" | "documentDB" | "table" | "notificationHub" | "twilioSms" | "sendGrid" | "sql" | "sqlTrigger" | "kusto" | "mysql" | "mysqlTrigger"])
		direction?: "in" | "out" | "inout"
		...
	}

	#eventHubBinding: matchN(1, [null | bool | number | string | [...] | {
		type?:      "eventHubTrigger"
		direction?: "in"

		// The event hub consumer group.
		consumerGroup?: string

		// The cardinality hint for the input binding parameter (single
		// message or array of messages).
		cardinality?: "one" | "many"
		...
	}, null | bool | number | string | [...] | {
		type?:      "eventHub"
		direction?: "out"
		...
	}]) & (null | bool | number | string | [...] | {
		// The event hub path.
		path?: string

		// The event hub connection string setting.
		connection?: string
		...
	})

	#httpBinding: matchN(1, [null | bool | number | string | [...] | {
		type?:      "httpTrigger"
		direction?: "in"

		// The function HTTP route template.
		route?: string

		// The type of WebHook handled by the trigger (if handling a
		// pre-defined WebHook).
		webHookType?: string

		// The function HTTP authorization level.
		authLevel?: "anonymous" | "function" | "admin"
		methods?: ["get" | "post" | "delete" | "head" | "patch" | "put" | "options" | "trace", ...]
		...
	}, null | bool | number | string | [...] | {
		type?:      "http"
		direction?: "out"
		...
	}])

	#httpTrigger: _

	#kustoBinding: matchN(1, [null | bool | number | string | [...] | {
		direction?: "in"

		// The Kusto command to execute.Can be a KQL query or a KQL
		// function with optional parameters.
		kqlCommand?: string

		// The parameters to the query or function. Named parameters are
		// of the form @paramName=paramValue.
		kqlParameters?: string
		...
	}, null | bool | number | string | [...] | {
		direction?: "out"

		// The table to ingest the data into.
		tableName?: string

		// An ingestion mapping ref that points to the mapping created in
		// kusto and referenced in ingestion (optional).
		mappingRef?: string

		// Dataformat to use in ingestion.The default dataformat is
		// `multijson/json`. This has been tested for text formats
		dataFormat?: string
		...
	}]) & (null | bool | number | string | [...] | {
		// Name of the app setting that contains the kusto connection
		// string used to connect to kusto.
		connection?: string

		// Name of the database within your kusto account to which data
		// will be read/written.
		database?: string

		// A managed service identity that has to be attached to use the
		// bindings.
		managedServiceIdentity?: string
		type?:                   "kusto"
		...
	})

	#manualTriggerBinding: null | bool | number | string | [...] | {
		type?:      "manualTrigger"
		direction?: "in"
		...
	}

	#mobileBinding: matchN(1, [null | bool | number | string | [...] | {
		direction?: "in"

		// This is the id for the record to retrieve.
		id?: string
		...
	}, null | bool | number | string | [...] | {
		direction?: "out"
		...
	}]) & (null | bool | number | string | [...] | {
		type?: "mobileTable"

		// This is the name of the table within your Mobile App to which
		// data will be written.
		tableName?: string

		// This is the app setting name that specifies the URL of your
		// Mobile App.
		connection?: string

		// This is app setting name that specifies the API Key for your
		// Mobile App.
		apiKey?: string
		...
	})

	#mySqlBinding: matchN(1, [null | bool | number | string | [...] | {
		type?:      "mysql"
		direction?: "in"

		// Either a query string or the name of a stored procedure to
		// execute.
		commandText?: string

		// Whether the commandText is a query or a stored procedure.
		commandType?: "text" | "storedProcedure"

		// The parameters to the query or stored procedure.
		parameters?: string
		...
	}, null | bool | number | string | [...] | {
		type?:      _
		direction?: "out"

		// The name of the table into which rows will be upserted.
		commandText?: string
		...
	}, null | bool | number | string | [...] | {
		type?: "mysqlTrigger"

		// The name of the table to be monitored for changes.
		tableName?: string
		...
	}]) & (null | bool | number | string | [...] | {
		// The name of the app setting that contains the MySql connection
		// string used to connect to the database.
		connectionStringSetting?: string
		...
	})

	#notificationHubBinding: null | bool | number | string | [...] | {
		type?:      "notificationHub"
		direction?: "out"

		// The tag to send the notification to.
		tagExpression?: string

		// The name of the notification hub.
		hubName?: string

		// The name of the app setting which contains the notification hub
		// connection string.
		connection?: string

		// The notification platform to target. Sends template
		// notification if platform is omitted.
		platform?: "apns" | "adm" | "gcm" | "wns" | "mpns"
		...
	}

	#queueBinding: matchN(1, [null | bool | number | string | [...] | {
		type?:      "queueTrigger"
		direction?: "in"
		...
	}, null | bool | number | string | [...] | {
		type?:      "queue"
		direction?: "out"
		...
	}]) & (null | bool | number | string | [...] | {
		// The queue name.
		queueName?: string

		// An app setting (or environment variable) with the storage
		// connection string to be used by this binding.
		connection?: string
		...
	})

	#sendGridBinding: null | bool | number | string | [...] | {
		type?:      "sendGrid"
		direction?: "out"

		// The name of the app setting which contains your SendGrid api
		// key.
		apiKey?: string

		// The email address to send to.
		to?: string

		// The email address to send from.
		from?: string

		// The subject of the email.
		subject?: string

		// The text of the email.
		text?: string
		...
	}

	#serviceBusBinding: matchN(1, [null | bool | number | string | [...] | {
		type?:      "serviceBusTrigger"
		direction?: "in"
		...
	}, null | bool | number | string | [...] | {
		type?:      "serviceBus"
		direction?: "out"
		...
	}]) & (null | bool | number | string | [...] | {
		// The service bus queue to monitor (if using a queue)
		queueName?: string

		// The service bus topic to monitor (if using a queue)
		topicName?: string

		// The topic subscription name
		subscriptionName?: string

		// An app setting (or environment variable) with the service bus
		// connection string to be used by this binding.
		connection?: string

		// The permission level of the service bus connection string used
		// by this binding.
		accessRights?: "manage" | "listen" | "send"
		...
	})

	#sqlBinding: matchN(1, [null | bool | number | string | [...] | {
		type?: "sqlTrigger"

		// The name of the table to be monitored for changes.
		tableName?: string
		...
	}, null | bool | number | string | [...] | {
		type?:      "sql"
		direction?: "in"

		// Either a query string or the name of a stored procedure to
		// execute.
		commandText?: string

		// Whether the commandText is a query (text) or a stored procedure
		// (storedProcedure).
		commandType?: "text" | "storedProcedure"

		// The parameters to the query or stored procedure.
		parameters?: string
		...
	}, null | bool | number | string | [...] | {
		type?:      _
		direction?: _

		// The name of the table into which rows will be upserted.
		commandText?: string
		...
	}]) & (null | bool | number | string | [...] | {
		// The name of the app setting that contains the SQL connection
		// string used to connect to the database.
		connectionStringSetting?: string
		...
	})

	#tableBinding: matchN(1, [null | bool | number | string | [...] | {
		direction?: "in"

		// The number or records to retrieve.
		take?: string

		// A filter expression to be applied when retrieving rows.
		filter?: string
		...
	}, null | bool | number | string | [...] | {
		direction?: "out"
		...
	}]) & (null | bool | number | string | [...] | {
		type?: "table"

		// The name of the storage table.
		tableName?: string

		// The partition key.
		partitionKey?: string

		// The table row key.
		rowKey?: string

		// An app setting (or environment variable) with the storage
		// connection string to be used by this binding.
		connection?: string
		...
	})

	#timerTriggerBinding: null | bool | number | string | [...] | {
		type?:      "timerTrigger"
		direction?: "in"

		// A cron expression of the format '{second} {minute} {hour} {day}
		// {month} {day of week}' to specify the schedule.
		schedule?: string

		// When true, your timer function will be invoked immediately
		// after a runtime restart and on-schedule thereafter.
		runOnStartup?: bool

		// When true, schedule will be persisted to aid in maintaining the
		// correct schedule even through restarts. Defaults to true for
		// schedules with interval >= 1 minute.
		useMonitor?: bool
		...
	}

	#twilioSmsBinding: null | bool | number | string | [...] | {
		type?:      "twilioSms"
		direction?: "out"

		// The name of the app setting which contains your Twilio Account
		// Sid.
		accountSid?: string

		// The name of the app setting which contains your Twilio
		// authentication token.
		authToken?: string

		// The phone number the SMS text is sent to.
		to?: string

		// The phone number the SMS text is sent from.
		from?: string

		// Optional body of SMS text message.
		body?: string
		...
	}
	...
}

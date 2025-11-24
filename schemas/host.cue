// JSON schema for Azure Functions host.json files
package mypackage

import (
	"list"
	"strings"
)

#Host: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/host.json")
	matchN(1, [#."version-1" & {
		...
	}, #."version-2" & {
		...
	}])

	// Configuration settings for Azure Cosmos DB bindings and
	// triggers.
	#: "cosmosDB-extension": close({
		// ConnectionMode to be used on the DocumentClients.
		connectionMode?: "Gateway" | "Direct"

		// Protocol to be used on the DocumentClients.
		protocol?: "Https" | "Tcp"
	})

	// Configuration settings for Azure Cosmos DB bindings and
	// triggers.
	#: "cosmosDB-extension-v2": close({
		// ConnectionMode to be used on the DocumentClients.
		connectionMode?: "Gateway" | "Direct"

		// Protocol to be used on the DocumentClients.
		protocol?: "Https" | "Tcp"
		leaseOptions?: close({
			// Lease prefix to use across all functions in an app.
			leasePrefix?: string
		})
	})

	// Configuration settings for 'orchestration'/'activity' triggers.
	#: "durableTask-extension": close({
		// Alternate task hub names can be used to isolate multiple
		// Durable Functions applications from each other, even if
		// they're using the same storage backend.
		hubName?: string
		storageProvider?: close({
			connectionStringName?: string

			// The number of messages to pull from the control queue at a
			// time.
			controlQueueBatchSize?: int

			// The number of control queue messages that can be buffered in
			// memory at a time, at which point the dispatcher will wait
			// before dequeuing any additional messages.
			controlQueueBufferThreshold?: int

			// The visibility timeout of dequeued control queue messages.
			controlQueueVisibilityTimeout?: string

			// The maximum control and work-item queue polling interval in the
			// hh:mm:ss format. Higher values can result in higher message
			// processing latencies. Lower values can result in higher
			// storage costs because of increased storage transactions.
			maxQueuePollingInterval?: string

			// The partition count for the control queue. May be a positive
			// integer between 1 and 16.
			partitionCount?: int

			// The name of a connection string to use for the History and
			// Instances tables. If not specified, the
			// azureStorageConnectionStringName connection is used.
			trackingStoreConnectionStringName?: string

			// The prefix to use for the History and Instances tables when
			// trackingStoreConnectionStringName is specified. If not set,
			// the default prefix value will be DurableTask. If
			// trackingStoreConnectionStringName is not specified, then the
			// History and Instances tables will use the hubName value as
			// their prefix, and any setting for trackingStoreNamePrefix will
			// be ignored.
			trackingStoreNamePrefix?: string

			// When set to false, uses a partition management algorithm that
			// reduces the possibility of duplicate function execution when
			// scaling out.
			useLegacyPartitionManagement?: bool

			// The visibility timeout of dequeued work item queue messages.
			workItemQueueVisibilityTimeout?: string
		})
		tracing?: close({
			// A value indicating whether to trace the inputs and outputs of
			// function calls. The default behavior when tracing function
			// execution events is to include the number of bytes in the
			// serialized inputs and outputs for function calls. This
			// behavior provides minimal information about what the inputs
			// and outputs look like without bloating the logs or
			// inadvertently exposing sensitive information. Setting this
			// property to true causes the default function logging to log
			// the entire contents of function inputs and outputs.
			traceInputsAndOutputs?: bool

			// A value indicating whether to write orchestration replay events
			// to Application Insights.
			traceReplayEvents?: bool
		})
		notifications?: close({
			eventGrid?: close({
				// The URL of an Azure Event Grid custom topic endpoint. When this
				// property is set, orchestration life-cycle notification events
				// are published to this endpoint. This property supports App
				// Settings resolution.
				topicEndpoint?: string

				// The name of the app setting containing the key used for
				// authenticating with the Azure Event Grid custom topic at
				// EventGridTopicEndpoint.
				keySettingName?: string

				// The number of times to retry if publishing to the Event Grid
				// Topic fails.
				publishRetryCount?: int

				// The Event Grid publishes retry interval in the hh:mm:ss format.
				publishRetryInterval?: string

				// A list of event types to publish to Event Grid. If not
				// specified, all event types will be published.
				publishEventTypes?: list.UniqueItems() & [..."Started" | "Pending" | "Completed" | "Failed" | "Terminated"]
			})
		})

		// The maximum number of activity functions that can be processed
		// concurrently on a single host instance.
		maxConcurrentActivityFunctions?: int

		// The maximum number of orchestrator functions that can be
		// processed concurrently on a single host instance.
		maxConcurrentOrchestratorFunctions?:  int
		extendedSessionsEnabled?:             bool
		extendedSessionIdleTimeoutInSeconds?: int

		// When set to true, apps will require acquiring an app-level blob
		// lease before processing task hub messages.
		useAppLease?: bool

		// Enable gracefully shutting down to reduce the chance of host
		// shutdowns failing in-process function executions.
		useGracefulShutdown?: bool

		// The maximum number of entity operations that are processed as a
		// batch. If set to 1, batching is disabled, and each operation
		// message is processed by a separate function invocation.
		maxEntityOperationBatchSize?: int
		useTablePartitionManagement?: bool
	})

	// Configuration settings for 'http' triggers.
	#: "http-extension": close({
		// Defines the default route prefix that applies to all routes.
		// Use an empty string to remove the prefix.
		routePrefix!: string

		// Defines the the maximum number of http functions that will
		// execute in parallel.
		maxConcurrentRequests?: int

		// Defines the maximum number of outstanding requests that will be
		// held at any given time.
		maxOutstandingRequests?: int

		// Indicates whether dynamic host counter checks should be
		// enabled.
		dynamicThrottlesEnabled?: bool

		// Configuration settings for Strict-Transport-Security
		hsts?: close({
			// Indicates whether the hsts configuration should be applied
			isEnabled?: bool

			// Defines the list of host names that will not add the HSTS
			// header.
			excludedHosts?: list.UniqueItems() & [...string]

			// Indicates whether the includeSubDomain parameter of the
			// Strict-Transport-Security header should be enabled.
			includeSubDomains?: bool

			// Defines the max-age parameter of the Strict-Transport-Security
			// header.
			maxAge?: string

			// Indicates whether the preload parameter of the
			// Strict-Transport-Security header should be enabled.
			preload?: bool
		})

		// Allows you to set custom headers in the HTTP response, ex.
		// X-Content-Type-Options.
		customHeaders?: {
			...
		}
	})

	// Configuration settings for 'queue' triggers.
	#: "queues-extension": close({
		// The maximum interval in milliseconds between queue polls.
		maxPollingInterval?: int

		// The number of queue messages to retrieve and process in
		// parallel (per job function).
		batchSize?: int & <=32 & >=1

		// The number of times to try processing a message before moving
		// it to the poison queue
		maxDequeueCount?: int

		// The threshold at which a new batch of messages will be fetched.
		// The default is batchSize/2.
		newBatchThreshold?: int

		// The visibility timeout that will be applied to messages that
		// fail processing.
		visibilityTimeout?: null | bool | number | =~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$" | [...] | {
			...
		}
	})

	// Configuration settings for 'queue' triggers.
	#: "queues-extension-v2": close({
		// The maximum interval between queue polls. Minimum is
		// 00:00:00.100 (100 ms).
		maxPollingInterval?: =~"^[0-9][0-9]:[0-9][0-9]:[0-9][0-9](?:\\.[0-9]+)?$"

		// The time interval between retries when processing of a message
		// fails.
		visibilityTimeout?: =~"^[0-9][0-9]:[0-9][0-9]:[0-9][0-9](?:\\.[0-9]+)?$"

		// The number of queue messages that the Functions runtime
		// retrieves simultaneously and processes in parallel. When the
		// number being processed gets down to the `newBatchThreshold`,
		// the runtime gets another batch and starts processing those
		// messages. So the maximum number of concurrent messages being
		// processed per function is `batchSize` plus
		// `newBatchThreshold`. This limit applies separately to each
		// queue-triggered function.
		batchSize?: int & <=32 & >=1

		// The number of times to try processing a message before moving
		// it to the poison queue
		maxDequeueCount?: int

		// The threshold at which a new batch of messages will be fetched.
		// The default is batchSize/2.
		newBatchThreshold?: int

		// This setting is only available in extension version 5.0.0 and
		// higher. It represents the encoding format for messages.
		messageEncoding?: "base64" | "none"
	})

	#: "version-1": close({
		aggregator?: #aggregator

		// Configuration settings for Application Insights logging.
		applicationInsights?: close({
			// Configuration settings for Application Insights client-side
			// adaptive sampling.
			sampling?: {
				// If true, client-side adaptive sampling is enabled.
				isEnabled?: bool

				// The target rate that the adaptive algorithm aims for on each
				// instance
				maxTelemetryItemsPerSecond?: int
				...
			}
		})
		functions?:       #functions
		functionTimeout?: #functionTimeout
		healthMonitor?:   #healthMonitor

		// The unique ID for this job host. Can be a lower case GUID with
		// dashes removed
		id?: strings.MinRunes(1)

		// Configuration settings for logging.
		logger?: {
			// The default level for logging. If a category level is not
			// specified, this value is used.
			defaultLevel?: "Critical" | "Debug" | "Error" | "Information" | "None" | "Trace" | "Warning"

			// Log levels for specific categories.
			categoryLevels?: [string]: "Critical" | "Debug" | "Error" | "Information" | "None" | "Trace" | "Warning"
			...
		}
		singleton?:        #singleton
		watchDirectories?: #watchDirectories

		// Configuration settings for logging/tracing behavior.
		tracing?: close({
			// The tracing level used for console logging.
			consoleLevel?: "off" | "error" | "warning" | "info" | "verbose"

			// Value determining what level of file logging is enabled.
			fileLoggingMode?: "never" | "always" | "debugOnly"
		})
		http?:   #."http-extension"
		queues?: #."queues-extension"

		// Configuration settings for 'serviceBus' triggers.
		serviceBus?: close({
			// The maximum number of concurrent calls to the callback the
			// message pump should initiate.
			maxConcurrentCalls?: int

			// The default PrefetchCount that will be used by the underlying
			// MessageReceiver.
			prefetchCount?: int

			// The maximum duration within which the Service Bus message lock
			// will be renewed automatically.
			autoRenewTimeout?: =~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$"

			// Specifies whether messages should be automatically completed
			// after successful processing.
			autoComplete?: bool
		})

		// Configuration settings for 'eventHub' triggers.
		eventHub?: close({
			// The maximum event count received per receive loop.
			maxBatchSize?: int

			// The default PrefetchCount that will be used by the underlying
			// EventProcessorHost.
			prefetchCount?: int

			// The number of batches to process before creating an EventHub
			// cursor checkpoint
			batchCheckpointFrequency?: int
		})
		durableTask?: #."durableTask-extension"
		documentDB?:  #."cosmosDB-extension"
	})

	#: "version-2": close({
		// Configuration settings for extension bundle - a predefined set
		// of compatible binding extensions to a function app
		extensionBundle?: close({
			// The id of the extension bundle
			id?: string

			// The version of the extension bundle.
			version?: string
		})
		aggregator?:      #aggregator
		functions?:       #functions
		functionTimeout?: #functionTimeout
		healthMonitor?:   #healthMonitor

		// Configuration settings for Language Workers.
		languageWorker?: close({
			// Specifies full path of the directory for language workers
			workersDirectory?: string
		})

		// Configuration settings for logging.
		logging?: {
			// Log levels for specific categories.
			logLevel?: {
				// The default level for logging. If a category level is not
				// specified, this value is used.
				default?: "Critical" | "Debug" | "Error" | "Information" | "None" | "Trace" | "Warning"
				{[!~"^(default)$"]: "Critical" | "Debug" | "Error" | "Information" | "None" | "Trace" | "Warning"}
			}

			// Configuration settings for Application Insights logging.
			applicationInsights?: close({
				// Configuration settings for Application Insights client-side
				// adaptive sampling.
				samplingSettings?: {
					// If true, client-side adaptive sampling is enabled.
					isEnabled?: bool

					// The target rate that the adaptive algorithm aims for on each
					// instance
					maxTelemetryItemsPerSecond?: int

					// The interval at which the current rate of telemetry is
					// reevaluated.
					evaluationInterval?: null | bool | number | =~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$" | [...] | {
						...
					}

					// The initial sampling percentage applied at the start of the
					// sampling process to dynamically vary the percentage.
					initialSamplingPercentage?: number

					// When the sampling percentage value changes, this property
					// determines how soon afterwards Application Insights is allowed
					// to raise sampling percentage again to capture more data.
					samplingPercentageIncreaseTimeout?: null | bool | number | =~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$" | [...] | {
						...
					}

					// When the sampling percentage value changes, this property
					// determines how soon afterwards Application Insights is allowed
					// to lower sampling percentage again to capture less data.
					samplingPercentageDecreaseTimeout?: null | bool | number | =~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$" | [...] | {
						...
					}

					// As sampling percentage varies, this property determines the
					// minimum allowed sampling percentage.
					minSamplingPercentage?: number

					// As sampling percentage varies, this property determines the
					// maximum allowed sampling percentage.
					maxSamplingPercentage?: number

					// In the calculation of the moving average, the weight assigned
					// to the most recent value. Use a value equal to or less than 1.
					// Smaller values make the algorithm less reactive to sudden
					// changes.
					movingAverageRatio?: number

					// A semi-colon delimited list of types excluded from sampling.
					// Recognized: Dependency, Event, Exception, PageView, Request,
					// Trace.
					excludedTypes?: string

					// A semi-colon delimited list of types that you want to be
					// sampled. Recognized: Dependency, Event, Exception, PageView,
					// Request, and Trace.
					includedTypes?: string
					...
				}

				// Enables live metrics collection.
				enableLiveMetrics?: bool

				// Enables live metrics filters.
				enableLiveMetricsFilters?: bool

				// Enables dependency tracking
				enableDependencyTracking?: bool

				// Enables Kudu performance counters collection.
				enablePerformanceCountersCollection?: bool

				// Enables optimization that bypasses custom dimensions in Metrics
				// telemetry.
				enableMetricsCustomDimensionOptimization?: bool
				httpAutoCollectionOptions?: close({
					// Enables or disables extended HTTP request information for HTTP
					// triggers.
					enableHttpTriggerExtendedInfoCollection?: bool

					// Enables or disables support of W3C distributed tracing protocol
					// (and turns on legacy correlation schema). Enabled by default
					// if enableHttpTriggerExtendedInfoCollection is true. If
					// enableHttpTriggerExtendedInfoCollection is false, this flag
					// applies to outgoing requests only, not incoming requests
					enableW3CDistributedTracing?: bool

					// Enables or disables injection of multi-component correlation
					// headers into responses. Enabling injection allows Application
					// Insights to construct an Application Map to when several
					// instrumentation keys are used.
					enableResponseHeaderInjection?: bool
				})
				snapshotConfiguration?: close({
					// The endpoint used to connect to the Application Insights
					// Snapshot Debugger service.
					agentEndpoint?: matchN(1, [string, null])

					// The weight given to the current process memory size when
					// checking if there's enough memory to take a snapshot.
					captureSnapshotMemoryWeight?: number

					// The limit on the number of failed requests to request snapshots
					// before the telemetry processor is disabled.
					failedRequestLimit?: int

					// Enables or disables tracking of exceptions that aren't tracked
					// by Application Insights telemetry.
					handleUntrackedExceptions?: bool

					// Enables or disables snapshot collection.
					isEnabled?: bool

					// Enables or disables snapshot collection is enabled in developer
					// mode.
					isEnabledInDeveloperMode?: bool

					// Enables or disables snapshot creation even if the Application
					// Insights Profiler is collecting a detailed profiling session.
					isEnabledWhenProfiling?: bool

					// Enables or disables filtering of exceptions.
					isExceptionSnappointsEnabled?: bool

					// Determines whether to run the SnapshotUploader process at below
					// normal priority.
					isLowPrioritySnapshotUploader?: bool

					// The maximum number of problems that we can track at any time.
					maximumCollectionPlanSize?: int & >=1 & <=9999

					// The maximum number of snapshots collected for a single problem.
					maximumSnapshotsRequired?: int & >=1 & <=999

					// How often to reset the problem counters in a range from one
					// minute to seven days.
					problemCounterResetInterval?: =~"^(?:[01]\\d|2[0-4]):[0-5]\\d:[0-5]\\d$"

					// Determines whether to send anonymous usage and error telemetry
					// to Microsoft. This telemetry may be used if you contact
					// Microsoft to help troubleshoot problems with the Snapshot
					// Debugger
					provideAnonymousTelemetry?: bool

					// How often we reconnect to the Snapshot Debugger endpoint.
					// Allowable range is one minute to one day.
					reconnectInterval?: null | bool | number | =~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$" | [...] | {
						...
					}

					// Specifies the folder to use for shadow copying binaries. If not
					// set, the folders specified by the following environment
					// variables are tried in order: Fabric_Folder_App_Temp,
					// LOCALAPPDATA, APPDATA, TEMP.
					shadowCopyFolder?: matchN(1, [string, null])

					// If true, only one instance of SnapshotUploader will collect and
					// upload snapshots for multiple apps that share the
					// InstrumentationKey. If set to false, the SnapshotUploader will
					// be unique for each (ProcessName, InstrumentationKey) tuple.
					shareUploaderProcess?: bool

					// Determines whether or not to process snapshots in a low IO
					// priority thread.
					snapshotInLowPriorityThread?: bool

					// The maximum number of snapshots allowed in one day (24 hours).
					// This limit is also enforced on the Application Insights
					// service side.
					snapshotsPerDayLimit?: int

					// The maximum number of snapshots allowed in 10 minutes. Although
					// there is no upper bound on this value, exercise caution
					// increasing it on production workloads because it could impact
					// the performance of your application.
					snapshotsPerTenMinutesLimit?: int

					// Specifies the folder to write minidumps and uploader log files.
					// If not set, then %TEMP%\Dumps is used.
					tempFolder?: matchN(1, [string, null])

					// How many times Application Insights needs to see an exception
					// before it asks for snapshots.
					thresholdForSnapshotting?: int

					// Overrides the proxy server used in the Snapshot Uploader
					// process. You may need to use this setting if your application
					// connects to the internet via a proxy server. The Snapshot
					// Collector runs within your application's process and will use
					// the same proxy settings.
					uploaderProxy?: matchN(1, [string, null])
				})
			})

			// Value determining what level of file logging is enabled.
			fileLoggingMode?: "never" | "always" | "debugOnly"
			...
		}

		// Managed dependency is a feature that is currently only
		// supported with PowerShell based functions. It enables
		// dependencies to be automatically managed by the service.
		managedDependency?: close({
			// If true, the requirements.psd1 file is processed
			enabled?: bool
		})

		// Retry policy of function execution failures at the app level.
		// Retry policy applies to all the functions in the function app.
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

		// Configuration settings for Custom Handler.
		customHandler?: close({
			// Configuration settings for Custom Handler process
			description?: {
				// Name or path to the Custom Handler process
				defaultExecutablePath?: string

				// WorkingDirectory to be used by the Custom Handler process. If
				// not set, defaults to function app root folder.
				workingDirectory?: string

				// Arguments to be passed to the Custom Handler process. Can use
				// environment variables following pattern %envVarName%
				arguments?: [...string]
				...
			}

			// Forward HttpTrigger request to the custom handler
			enableForwardingHttpRequest?: bool

			// Proxy HttpTrigger request to the custom handler
			enableProxyingHttpRequest?: bool
		})
		singleton?:        #singleton
		watchDirectories?: #watchDirectories

		// An array of one or more names of files that are monitored for
		// changes that require your app to restart. This guarantees that
		// when code in these files are changed, the updates are picked
		// up by your functions
		watchFiles?: list.UniqueItems() & [...strings.MinRunes(1)]

		// The version of the Azure Functions host.json schema. This is
		// NOT the version of the Azure Functions host.
		version!: "2.0"
		extensions?: close({
			http?:   #."http-extension"
			queues?: #."queues-extension-v2"
			sendGrid?: close({
				// The sender's email address across all functions.
				from?: string
			})

			// Configuration settings for 'serviceBus' triggers.
			serviceBus?: matchN(1, [close({
				// The default PrefetchCount that will be used by the underlying
				// MessageReceiver.
				prefetchCount?: int

				// The options that will be used for the message handler
				// registered with the MessageReceiver.
				messageHandlerOptions?: close({
					// The maximum number of concurrent calls to the callback the
					// message pump should initiate.
					maxConcurrentCalls?: int

					// The maximum duration within which the Service Bus message lock
					// will be renewed automatically.
					maxAutoRenewDuration?: =~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$"

					// Value determining whether messages will be completed
					// automatically, or whether the function will take
					// responsibility message completion.
					autoComplete?: bool
				})
				sessionHandlerOptions?: close({
					// The maximum duration within which the Service Bus message lock
					// will be renewed automatically.
					maxAutoRenewDuration?: =~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$"

					// Value determining whether messages will be completed
					// automatically, or whether the function will take
					// responsibility message completion.
					autoComplete?: bool

					// The maximum number of sessions that can be handled concurrently
					// per scaled instance.
					maxConcurrentSessions?: int
					messageWaitTimeout?:    string
				})
				batchOptions?: close({
					// The maximum number of messages sent to the function when
					// triggered.
					maxMessageCount?: int

					// A time span value expressed in hh:mm:ss.
					operationTimeout?: null | bool | number | =~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$" | [...] | {
						...
					}

					// Whether the trigger should automatically call complete after
					// processing, or if the function code will manually call
					// complete.
					autoComplete?: bool
				})
			}), close({
				// The clientRetryOptions settings only apply to interactions with
				// the Service Bus service. They don't affect retries of function
				// executions.
				clientRetryOptions?: {
					// The approach to use for calculating retry delays. The default
					// exponential mode retries attempts with a delay based on a
					// back-off strategy where each attempt increases the wait
					// duration before retrying. The Fixed mode retries attempts at
					// fixed intervals with each delay having a consistent duration.
					mode?: "exponential" | "fixed"

					// The maximum duration to wait for an operation per attempt.
					tryTimeout?: =~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$"

					// The delay or back-off factor to apply between retry attempts.
					delay?: =~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d\\.\\d\\d$"

					// The maximum delay to allow between retry attempts.
					maxDelay?: =~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$"

					// The maximum number of retry attempts before considering the
					// associated operation to have failed.
					maxRetries?: int
					...
				}

				// Gets or sets the number of messages that the message receiver
				// can simultaneously request.
				prefetchCount?: int

				// The protocol and transport that is used for communicating with
				// Service Bus.
				transportType?: "amqpTcp" | "amqpWebSockets"

				// The proxy to use for communicating with Event Hubs over web
				// sockets. A proxy cannot be used with the amqpTcp transport.
				webProxy?: string

				// Determines whether or not to automatically complete messages
				// after successful execution of the function and should be used
				// in place of the autoComplete configuration setting.
				autoCompleteMessages?: bool

				// The maximum duration within which the message lock will be
				// renewed automatically. This setting only applies for functions
				// that receive a single message at a time.
				maxAutoLockRenewalDuration?: =~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$"

				// The maximum number of concurrent calls to the callback that
				// should be initiated per scaled instance. By default, the
				// Functions runtime processes multiple messages concurrently.
				// This setting is used only when the isSessionsEnabled property
				// or attribute on the trigger is set to false. This setting only
				// applies for functions that receive a single message at a time.
				maxConcurrentCalls?: int

				// The maximum number of sessions that can be handled concurrently
				// per scaled instance. This setting is used only when the
				// isSessionsEnabled property or attribute on the trigger is set
				// to true. This setting only applies for functions that receive
				// a single message at a time.
				maxConcurrentSessions?: int

				// The maximum number of messages that will be passed to each
				// function call. This setting only applies for functions that
				// receive a batch of messages.
				maxMessageBatchSize?: int

				// The maximum interval that the trigger should wait to fill a
				// batch before invoking the function. The wait time is only
				// considered when minMessageBatchSize is larger than 1 and is
				// ignored otherwise. If less than minMessageBatchSize messages
				// were available before the wait time elapses, the function is
				// invoked with a partial batch. The longest allowed wait time is
				// 50% of the entity message lock duration, meaning the maximum
				// allowed is 2 minutes and 30 seconds. Otherwise, you may get
				// lock exceptions. NOTE: This interval is not a strict guarantee
				// for the exact timing on which the function is invoked. There
				// is a small margin of error due to timer precision.
				maxBatchWaitTime?: =~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$"

				// The maximum amount of time to wait for a message to be received
				// for the currently active session. After this time has elapsed,
				// the session will be closed and the function will attempt to
				// process another session.
				sessionIdleTimeout?: =~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$"

				// Whether or not to enable transactions that span multiple
				// entities on a Service Bus namespace.
				enableCrossEntityTransactions?: bool
			})])

			// Configuration settings for 'eventHub' triggers.
			eventHubs?: matchN(1, [close({
				// The target number of unprocessed events per worker for Event
				// Hub-triggered functions. This is used in target-based scaling
				// to override the default scaling threshold inferred from
				// maxEventBatchSize.
				targetUnprocessedEventThreshold?: int & >=1

				// The maximum number of events that will be included in a batch
				// for a single invocation.
				maxEventBatchSize?: int & >=1

				// The number of batches to process before creating a checkpoint
				// for the Event Hub.
				batchCheckpointFrequency?: int

				// The number of events that will be eagerly requested from Event
				// Hubs and held in a local cache to allow reads to avoid waiting
				// on a network operation.
				prefetchCount?: int

				// The protocol and transport that is used for communicating with
				// Event Hubs.
				transportType?: "amqpTcp" | "amqpWebSockets"

				// The proxy to use for communicating with Event Hubs over web
				// sockets. A proxy cannot be used with the amqpTcp transport.
				webProxy?: string

				// The address to use when establishing a connection to Event
				// Hubs, allowing network requests to be routed through an
				// application gateway or other path needed for the host
				// environment.
				customEndpointAddress?: string
				initialOffsetOptions?: close({
					// The location in the event stream to start processing when a
					// checkpoint does not exist in storage. Applies to all
					// partitions.
					type?: "fromStart" | "fromEnd" | "fromEnqueuedTime"

					// Specifies the enqueued time of the event in the stream from
					// which to start processing. When initialOffsetOptions/type is
					// configured as fromEnqueuedTime, this setting is mandatory.
					// Supports time in any format supported by DateTime.Parse(),
					// such as 2020-10-26T20:31Z.
					enqueuedTimeUtc?: string
				})
				clientRetryOptions?: close({
					// The approach to use for calculating retry delays. Exponential
					// mode will retry attempts with a delay based on a back-off
					// strategy where each attempt will increase the duration that it
					// waits before retrying.
					mode?: "exponential" | "fixed"

					// The maximum duration to wait for an Event Hubs operation to
					// complete, per attempt.
					tryTimeout?: =~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$"

					// The maximum duration to wait for an Event Hubs operation to
					// complete, per attempt.
					delay?: =~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d\\.\\d\\d$"

					// The maximum delay to allow between retry attempts.
					maxDelay?: =~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$"

					// The maximum number of retry attempts before considering the
					// associated operation to have failed.
					maxRetries?: int
				})
			}), close({
				// The number of batches to process before creating an EventHub
				// cursor checkpoint.
				batchCheckpointFrequency?: int

				// Configuration on processing event hub events.
				eventProcessorOptions?: close({
					// The maximum event count received per receive loop.
					maxBatchSize?: int

					// The default PrefetchCount that will be used by the underlying
					// EventProcessorHost.
					prefetchCount?: int
				})
				initialOffsetOptions?: close({
					// The location in the event stream from which to start processing
					// when a checkpoint doesn't exist in storage.
					type?: "fromStart" | "fromEnd" | "fromEnqueuedTime"
				})
			}), close({
				// The maximum event count received per receive loop.
				maxBatchSize?: int

				// The default prefetch that will be used by the underlying
				// EventProcessorHost.
				prefetchCount?: int

				// The number of event batches to process before creating an
				// EventHub cursor checkpoint.
				batchCheckpointFrequency?: int
			})])
			durableTask?: #."durableTask-extension"
			cosmosDB?:    #."cosmosDB-extension-v2"
			blobs?: close({
				// The number of concurrent invocations allowed for each
				// blob-triggered function.
				maxDegreeOfParallelism?: int & >=1

				// The number of times to try processing a message before moving
				// it to the poison queue.
				poisonBlobThreshold?: int & >=1
			})
		})

		// Configuration settings for dynamic concurrency
		concurrency?: close({
			// Enables or disables dynamic concurrency for function apps.
			dynamicConcurrencyEnabled?: bool

			// Enables or disables the learned concurrency values persisting
			// in storage.
			snapshotPersistenceEnabled?: bool
		})

		// Where the language worker supports 'Cancellation', send
		// canceled invocations to the worker. If not set, defaults to
		// true.
		sendCanceledInvocationsToWorker?: bool

		// Used to enable output of logs and traces in an OpenTelemetry
		// output format to one or more endpoints that support
		// OpenTelemetry.
		telemetryMode?: "OpenTelemetry"

		// Configuration profile to use for the Function App. Settings
		// defined by the configuration profile will be implicitly
		// applied to the Function App.
		configurationProfile?: string
	})

	// Configuration settings for the function result aggregator.
	#aggregator: close({
		// The maximum batch size for aggregations. If this value is
		// reached before the 'flushTimeout', all values will be flushed.
		batchSize?: int

		// The aggregation duration. The aggregator will flush
		// periodically based on this value.
		flushTimeout?: null | bool | number | =~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$" | [...] | {
			...
		}
	})

	// Value indicating the timeout duration for all functions.
	#functionTimeout: matchN(1, [=~"^(-1|(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d)$", null])

	// The list of functions the host should load.
	#functions: list.UniqueItems() & [...string]

	// Configuration settings for the Functions host health monitor
	#healthMonitor: close({
		// Specifies whether the feature is enabled.
		enabled?: bool

		// The time interval between the periodic background health checks
		healthCheckInterval?: null | bool | number | =~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$" | [...] | {
			...
		}

		// A sliding time window used in conjunction with the
		// healthCheckThreshold setting.
		healthCheckWindow?: null | bool | number | =~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$" | [...] | {
			...
		}

		// Maximum number of times the health check can fail before a host
		// recycle is initiated.
		healthCheckThreshold?: int

		// The threshold at which a performance counter will be considered
		// unhealthy.
		counterThreshold?: number
	})

	// Configuration settings for Singleton lock behavior.
	#singleton: close({
		// The period that function level locks are taken for (they will
		// auto renew).
		lockPeriod?: null | bool | number | =~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$" | [...] | {
			...
		}

		// The period that listener locks are taken for.
		listenerLockPeriod?: null | bool | number | =~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$" | [...] | {
			...
		}

		// The time interval used for listener lock recovery if a listener
		// lock couldn't be acquired on startup.
		listenerLockRecoveryPollingInterval?: null | bool | number | =~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$" | [...] | {
			...
		}

		// The maximum amount of time the runtime will try to acquire a
		// lock.
		lockAcquisitionTimeout?: null | bool | number | =~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$" | [...] | {
			...
		}

		// The interval between lock acquisition attempts.
		lockAcquisitionPollingInterval?: null | bool | number | =~"^(?:[01]\\d|2[0-3]):[0-5]\\d:[0-5]\\d$" | [...] | {
			...
		}
	})

	// Set of shared code directories that should be monitored for
	// changes to ensure that when code in these directories is
	// changed, it is picked up by your functions
	#watchDirectories: list.UniqueItems() & [...strings.MinRunes(1)]
}

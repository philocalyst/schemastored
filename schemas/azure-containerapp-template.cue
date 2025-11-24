// Container App versioned application definition.
// Defines the desired state of an immutable revision.
// Any changes to this section Will result in a new revision being
// created
package mypackage

#Azure_containerapp_template: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/azure-containerapp-template.json")

	// List of container definitions for the Container App.
	containers?: matchN(1, [[...close({
		// Container start command arguments.
		args?: matchN(1, [[...string], =~"^\\[([^\\[].*)?\\]$"])

		// Container start command.
		command?: matchN(1, [[...string], =~"^\\[([^\\[].*)?\\]$"])

		// Container environment variables.
		env?: matchN(1, [[...close({
			// Environment variable name.
			name?: string

			// Name of the Container App secret from which to pull the
			// environment variable value.
			secretRef?: string

			// Non-secret environment variable value.
			value?: string
		})], =~"^\\[([^\\[].*)?\\]$"])

		// Container image tag.
		image?: string

		// Custom container name.
		name?: string

		// List of probes for the container.
		probes?: matchN(1, [[...close({
			// Minimum consecutive failures for the probe to be considered
			// failed after having succeeded. Defaults to 3. Minimum value is
			// 1. Maximum value is 10.
			failureThreshold?: matchN(1, [int, =~"^\\[([^\\[].*)?\\]$"])

			// HTTPGet specifies the http request to perform.
			httpGet?: matchN(1, [close({
				// Host name to connect to, defaults to the pod IP. You probably
				// want to set "Host" in httpHeaders instead.
				host?: string

				// Custom headers to set in the request. HTTP allows repeated
				// headers.
				httpHeaders?: matchN(1, [[...close({
					// The header field name
					name?: string

					// The header field value
					value?: string
				})], =~"^\\[([^\\[].*)?\\]$"])

				// Path to access on the HTTP server.
				path?: string

				// Name or number of the port to access on the container. Number
				// must be in the range 1 to 65535. Name must be an
				// IANA_SVC_NAME.
				port?: matchN(1, [int, =~"^\\[([^\\[].*)?\\]$"])

				// Scheme to use for connecting to the host. Defaults to HTTP.
				scheme?: matchN(1, ["HTTP" | "HTTPS", =~"^\\[([^\\[].*)?\\]$"])
			}), =~"^\\[([^\\[].*)?\\]$"])

			// Number of seconds after the container has started before
			// liveness probes are initiated. Minimum value is 1. Maximum
			// value is 60.
			initialDelaySeconds?: matchN(1, [int, =~"^\\[([^\\[].*)?\\]$"])

			// How often (in seconds) to perform the probe. Default to 10
			// seconds. Minimum value is 1. Maximum value is 240.
			periodSeconds?: matchN(1, [int, =~"^\\[([^\\[].*)?\\]$"])

			// Minimum consecutive successes for the probe to be considered
			// successful after having failed. Defaults to 1. Must be 1 for
			// liveness and startup. Minimum value is 1. Maximum value is 10.
			successThreshold?: matchN(1, [int, =~"^\\[([^\\[].*)?\\]$"])

			// TCPSocket specifies an action involving a TCP port. TCP hooks
			// not yet supported.
			tcpSocket?: matchN(1, [close({
				// Optional: Host name to connect to, defaults to the pod IP.
				host?: string

				// Number or name of the port to access on the container. Number
				// must be in the range 1 to 65535. Name must be an
				// IANA_SVC_NAME.
				port?: matchN(1, [int, =~"^\\[([^\\[].*)?\\]$"])
			}), =~"^\\[([^\\[].*)?\\]$"])

			// Optional duration in seconds the pod needs to terminate
			// gracefully upon probe failure. The grace period is the
			// duration in seconds after the processes running in the pod are
			// sent a termination signal and the time when the processes are
			// forcibly halted with a kill signal. Set this value longer than
			// the expected cleanup time for your process. If this value is
			// nil, the pod's terminationGracePeriodSeconds will be used.
			// Otherwise, this value overrides the value provided by the pod
			// spec. Value must be non-negative integer. The value zero
			// indicates stop immediately via the kill signal (no opportunity
			// to shut down). This is an alpha field and requires enabling
			// ProbeTerminationGracePeriod feature gate. Maximum value is
			// 3600 seconds (1 hour)
			terminationGracePeriodSeconds?: matchN(1, [int, null, =~"^\\[([^\\[].*)?\\]$"])

			// Number of seconds after which the probe times out. Defaults to
			// 1 second. Minimum value is 1. Maximum value is 240.
			timeoutSeconds?: matchN(1, [int, =~"^\\[([^\\[].*)?\\]$"])

			// The type of probe.
			type?: matchN(1, ["Liveness" | "Readiness" | "Startup", =~"^\\[([^\\[].*)?\\]$"])
		})], =~"^\\[([^\\[].*)?\\]$"])

		// Container App container resource requirements.
		resources?: matchN(1, [close({
			// Required CPU in cores, e.g. 0.5
			cpu?: matchN(1, [number, =~"^\\[([^\\[].*)?\\]$"])

			// Required memory, e.g. "250Mb"
			memory?: string

			// UNDOCUMENTED. The total amount of storage available to each
			// replica.
			ephemeralStorage?: string
		}), =~"^\\[([^\\[].*)?\\]$"])

		// Container volume mounts.
		volumeMounts?: matchN(1, [[...close({
			// Path within the container at which the volume should be
			// mounted.Must not contain ':'.
			mountPath?: string

			// Path within the volume from which the container's volume should
			// be mounted. Defaults to "" (volume's root).
			subPath?: string

			// This must match the Name of a Volume.
			volumeName?: string
		})], =~"^\\[([^\\[].*)?\\]$"])
	})], =~"^\\[([^\\[].*)?\\]$"])

	// List of specialized containers that run before app containers.
	initContainers?: matchN(1, [null, [...close({
		// Container start command arguments.
		args?: matchN(1, [[...string], =~"^\\[([^\\[].*)?\\]$"])

		// Container start command.
		command?: matchN(1, [[...string], =~"^\\[([^\\[].*)?\\]$"])

		// Container environment variables.
		env?: matchN(1, [[...close({
			// Environment variable name.
			name?: string

			// Name of the Container App secret from which to pull the
			// environment variable value.
			secretRef?: string

			// Non-secret environment variable value.
			value?: string
		})], =~"^\\[([^\\[].*)?\\]$"])

		// Container image tag.
		image?: string

		// Custom container name.
		name?: string

		// Container App container resource requirements.
		resources?: matchN(1, [close({
			// Required CPU in cores, e.g. 0.5
			cpu?: matchN(1, [number, =~"^\\[([^\\[].*)?\\]$"])

			// Required memory, e.g. "250Mb"
			memory?: string
		}), =~"^\\[([^\\[].*)?\\]$"])

		// Container volume mounts.
		volumeMounts?: matchN(1, [[...close({
			// Path within the container at which the volume should be
			// mounted.Must not contain ':'.
			mountPath?: string

			// Path within the volume from which the container's volume should
			// be mounted. Defaults to "" (volume's root).
			subPath?: string

			// This must match the Name of a Volume.
			volumeName?: string
		})], =~"^\\[([^\\[].*)?\\]$"])
	})], =~"^\\[([^\\[].*)?\\]$"])

	// User friendly suffix that is appended to the revision name
	revisionSuffix?: string

	// Container App scaling configurations.
	scale?: matchN(1, [close({
		// Optional. Maximum number of container replicas. Defaults to 10
		// if not set.
		maxReplicas?: matchN(1, [int, =~"^\\[([^\\[].*)?\\]$"])

		// Optional. Minimum number of container replicas.
		minReplicas?: matchN(1, [int, null, =~"^\\[([^\\[].*)?\\]$"])

		// Scaling rules.
		rules?: matchN(1, [[...close({
			// Container App container Azure Queue based scaling rule.
			azureQueue?: matchN(1, [close({
				// Authentication secrets for the queue scale rule.
				auth?: matchN(1, [[...close({
					// Name of the secret from which to pull the auth params.
					secretRef?: string

					// Trigger Parameter that uses the secret
					triggerParameter?: string
				})], =~"^\\[([^\\[].*)?\\]$"])

				// Queue length.
				queueLength?: matchN(1, [int, =~"^\\[([^\\[].*)?\\]$"])

				// Queue name.
				queueName?: string
			}), =~"^\\[([^\\[].*)?\\]$"])

			// Container App container Custom scaling rule.
			custom?: matchN(1, [close({
				// Authentication secrets for the custom scale rule.
				auth?: matchN(1, [[...close({
					// Name of the secret from which to pull the auth params.
					secretRef?: string

					// Trigger Parameter that uses the secret
					triggerParameter?: string
				})], =~"^\\[([^\\[].*)?\\]$"])

				// Metadata properties to describe custom scale rule.
				metadata?: matchN(1, [{
					[string]: string
				}, =~"^\\[([^\\[].*)?\\]$"])

				// Type of the custom scale rule
				// eg: azure-servicebus, redis etc.
				type?: string
			}), =~"^\\[([^\\[].*)?\\]$"])

			// Container App container Http scaling rule.
			http?: matchN(1, [close({
				// Authentication secrets for the custom scale rule.
				auth?: matchN(1, [[...close({
					// Name of the secret from which to pull the auth params.
					secretRef?: string

					// Trigger Parameter that uses the secret
					triggerParameter?: string
				})], =~"^\\[([^\\[].*)?\\]$"])

				// Metadata properties to describe http scale rule.
				metadata?: matchN(1, [{
					[string]: string
				}, =~"^\\[([^\\[].*)?\\]$"])
			}), =~"^\\[([^\\[].*)?\\]$"])

			// Scale Rule Name
			name?: string

			// Container App container Tcp scaling rule.
			tcp?: matchN(1, [close({
				// Authentication secrets for the tcp scale rule.
				auth?: matchN(1, [[...close({
					// Name of the secret from which to pull the auth params.
					secretRef?: string

					// Trigger Parameter that uses the secret
					triggerParameter?: string
				})], =~"^\\[([^\\[].*)?\\]$"])

				// Metadata properties to describe tcp scale rule.
				metadata?: matchN(1, [{
					[string]: string
				}, =~"^\\[([^\\[].*)?\\]$"])
			}), =~"^\\[([^\\[].*)?\\]$"])
		})], null, =~"^\\[([^\\[].*)?\\]$"])
	}), =~"^\\[([^\\[].*)?\\]$"])

	// List of container app services bound to the app
	serviceBinds?: matchN(1, [[...close({
		// Name of the service bind
		name?: string

		// Resource id of the target service
		serviceId?: string
	})], null, =~"^\\[([^\\[].*)?\\]$"])

	// Optional duration in seconds the Container App Instance needs
	// to terminate gracefully. Value must be non-negative integer.
	// The value zero indicates stop immediately via the kill signal
	// (no opportunity to shut down). If this value is nil, the
	// default grace period will be used instead. Set this value
	// longer than the expected cleanup time for your process.
	// Defaults to 30 seconds.
	terminationGracePeriodSeconds?: matchN(1, [int, null, =~"^\\[([^\\[].*)?\\]$"])

	// List of volume definitions for the Container App.
	volumes?: matchN(1, [[...close({
		// Mount options used while mounting the AzureFile. Must be a
		// comma-separated string.
		mountOptions?: string

		// Volume name.
		name?: string

		// List of secrets to be added in volume. If no secrets are
		// provided, all secrets in collection will be added to volume.
		secrets?: matchN(1, [[...close({
			// Path to project secret to. If no path is provided, path
			// defaults to name of secret listed in secretRef.
			path?: string

			// Name of the Container App secret from which to pull the secret
			// value.
			secretRef?: string
		})], =~"^\\[([^\\[].*)?\\]$"])

		// Name of storage resource. No need to provide for EmptyDir and
		// Secret.
		storageName?: string

		// Storage type for the volume. If not provided, use EmptyDir.
		storageType?: matchN(1, ["AzureFile" | "EmptyDir" | "Secret", =~"^\\[([^\\[].*)?\\]$"])
	})], null, =~"^\\[([^\\[].*)?\\]$"])
	...
}

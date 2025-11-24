// Environment Definition
//
// Definition of an application environment
package mypackage

#Ti8m_cdk_environment_definition: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/ti8m-cdk-environment-definition.json")

	// the name of the application-(component) defined by this
	// environment
	app!: string

	// configuration sets, which can be referenced from the service
	// definitions
	"config-set"?: [string]: #serviceConfiguration

	// list of services which are part of this environment
	services?: [...matchN(2, [#serviceConfiguration & {
		...
	}, {
		// a convenient name, unique within the environment.
		alias!: string

		// the name of the service, usually prefixed by the environment
		// name to continue the historic way of supporting plain
		// docker/docker-compose environments
		name!: string

		// the hostname of the docker-container, to override the automatic
		// created hostnames for docker-compose environments
		hostname?: string

		// the external name of the service, this is usually a DNS name
		// for an external service, e.g. api.google.com
		"external-name"?: string

		// URL of the docker registry containing the services image
		image?: string

		// list of configuration sets to be applied to this service
		"config-sets"?: [...string]

		// Additional properties for routes
		"exposed-route"?: {
			// the timeout in minutes or seconds (e.g. 10m, 10s)
			timeout?: string

			// the target path for url rewrites (replaces the entry path of
			// the route)
			"rewrite-target"?: string
			...
		}
		...
	}])]

	// list of configuration files to be mapped into the
	// service-container
	#: "config-files": [...{
		// name of the source file
		source?: string

		// name & path of the file inside the container
		target?: string

		// Whether the file is binary. Needed for kubernetes environments
		// so that binaryData is used in the ConfigMap.
		isBinaryFile?: bool
		...
	}]

	#: "host-aliases": [...{
		// IP of the hostalias
		ip?: string
		hostnames?: [...{
			// Hostname
			hostname?: string
			...
		}]
		...
	}]

	#: "port-override": [...matchN(1, [number, {
		// port number exposed by the container
		port?: number

		// port number exposed to clients (service port). If omitted
		// implicitly equal to the port
		externalPort?: number

		// port number exposed on the Kubernetes cluster nodes. This
		// generates a separate Service of type NodePort, if set.
		nodePort?: matchN(1, [number, #templateParameterReference])

		// name of the port
		portLabel?: string
		...
	}])]

	// list of secret files to be mounted in the service-container
	#: "secret-files": [...{
		// Name of the secret to be mounted. If no key and target
		// specified, all the items of the secret will be mounted in the
		// mount path.
		secret!: string

		// Mount path in the target service-container where the secret
		// files will be available.
		mountPath!: string

		// (Optional) Specifies the use of a single item of the secret
		// identified by its key.
		key?: string

		// (Optional) When using a specific secret item, then target file
		// name needs to be specified.
		target?: string
		...
	}]

	#expose: matchN(>=1, [#exposure, [...#exposure]])

	// defines, which endpoints, if any, to expose to the outside of
	// the cluster
	#exposure: {
		// The host to be used for this exposure, the global cluster host
		// is the default.
		hostname?: string

		// list of paths (path-beginnings) to be routed to this service
		path!: [...string]

		// the internal port of the service that exposes the path
		port?: int

		// TLS termination on OpenShift
		"tls-termination"?: "edge" | "passthrough" | "reencrypt"
		...
	}

	// List of labels
	#labels: close({
		{[=~"^.*$"]: string}
	})

	#nodeSelector: {
		// nodeSelector key
		key?: string

		// nodeSelector value
		value?: string
		...
	}

	#podAntiAffinity: {
		// podAntiAffinity key
		key?: string

		// podAntiAffinity operator
		operator?: string

		// podAntiAffinity values
		values?: [...string]

		// podAntiAffinity topologyKey
		topologyKey?: string
		...
	}

	#probe: matchN(1, [{
		// the url-path to http-GET for the check.
		path!: string

		// the port on which to http-GET the path for checking this
		// service
		port!: string

		// (optional) the scheme used for the probe HTTP or HTTPS defaults
		// to HTTP
		scheme?: =~"(HTTP|HTTPS)"
		...
	}, {
		// the port on which to tcp checking this service
		tcpSocket!: string
		...
	}, {
		// list of probe commands
		commands!: [...{
			// argument
			arg?: string
			...
		}]
		...
	}]) & {
		// (optional) the initial delay to wait before starting to probe
		// in seconds
		initialDelay?: number

		// (optional) the time in seconds to wait for an http response for
		// each call to the probe endpoint
		timeout?: number

		// (optional) the number of times the probe is allowed to fail the
		// health check before performing its duty (e.g., recreating a
		// pod or marking a pod as unavailable)
		failureThreshold?: int & >=1

		// (optional) the number of times the probe has to pass the health
		// check before performing its duty (e.g., marking a pod as
		// available)
		successThreshold?: int & >=1
		...
	}

	#resourceSpec: {
		limits?:   #resources
		requests?: #resources
		...
	}

	#resources: {
		// The number of cores, can be specified as integer cores, or in
		// milli-cores (eg: '100m')
		cpu!: matchN(1, [#templateParameterReference, =~"\\d+m?"])

		// The amount of main memory in either of M,G (base 10) or Mi, Gi
		// (base 2). (eg: '3Gi')
		memory!: matchN(1, [=~"\\d+(M|G|Mi|Gi)", #templateParameterReference])
		...
	}

	#serviceConfiguration: {
		// List of environment variables set in the Container/Pod
		environment?: close({
			{[=~"^.*$"]: matchN(>=1, [close({
				// the name of the secret to reference
				keyRefName?: string

				// the (entry) key of the referenced secret
				key?: string
			}), string, number, bool])
			}
		})

		// The entrypoint that is used to start the image (Only works with
		// docker-compose and OpenShift
		entrypoint?: string
		additionalLabels?: close({
			deployment?: #labels
			service?:    #labels
		})
		liveness?:  #probe
		startup?:   #probe
		readiness?: #probe

		// How to roll out changed versions of the service (Recreate or
		// Rolling)
		deploymentStrategy?: {
			type?: "Rolling" | "Recreate"
			params?: {
				// Number of seconds to wait between pod updates
				updatePeriodSeconds?: number

				// Number of seconds to wait between evaluations of the deployment
				// status
				intervalSeconds?: number

				// Time to wait for a successful scale-up before rolling back to
				// the previous deployment
				timeoutSeconds?: matchN(1, [number, #templateParameterReference])

				// Maximum temporary excess number of pods above the desired
				// number of replicas
				maxSurge?: matchN(1, [number, #templateParameterReference])

				// Maximum temporarily lacking pods compared to the desired number
				// of replicas
				maxUnavailable?: matchN(1, [number, #templateParameterReference])
				...
			}
			...
		}

		// true, if this service needs a database schema to persist
		// information.
		needsDbSchema?: bool

		// Image pull policy for openshift. Default: IfNotPresent
		"pull-policy"?: "IfNotPresent" | "Always"

		// The service account to use for Openshift.
		"service-account"?: string

		// The name of the service account to use for Openshift.
		"service-account-name"?: string
		"host-aliases"?:         #."host-aliases"

		// Number of desired instances.
		replicas?: matchN(>=1, [number, string, #templateParameterReference])
		resources?:           #resourceSpec
		deploymentResources?: #resourceSpec
		nodeSelector?:        #nodeSelector

		// Tolerations section for Openshift
		tolerations?: [...#toleration]
		podAntiAffinity?: #podAntiAffinity
		"port-override"?: #."port-override"

		// marks this service as 'network load-balanced'. On AWS this is a
		// simple alternative to setting up a router and ingresses, which
		// is the preferred method.
		nlb?:            bool
		"config-files"?: #."config-files"
		"secret-files"?: #."secret-files"
		volumes?: matchN(1, [#volumes, {
			...
		}])

		// Custom data object which will be passed as is into the render
		// context
		customData?: {
			...
		}
		expose?: #expose
		"template-parameters"?: [...#templateParameter]
		"external-port"?: number
		"external-ip"?:   string

		// (K8s/OpenShift only) Indicates whether a service account token
		// should be mounted
		disableAutomountServiceAccountToken?: bool

		// (K8s/OpenShift only) Indicates whether information about
		// services should be injected into pod's environment variables,
		// matching the syntax of Docker links
		disableServiceLinks?: bool

		// (K8s/OpenShift only) The number of old ReplicationControllers
		// to retain to allow for rollbacks
		revisionHistoryLimit?: number
		...
	}

	#templateParameter: {
		name!:        string
		value!:       string
		description!: string
		...
	}

	#templateParameterReference: =~"\\$\\{\\{?.+\\}?\\}"

	#toleration: {
		// Toleration key. The key is any string, up to 253 characters.
		// The key must begin with a letter or number, and may contain
		// letters, numbers, hyphens, dots, and underscores.
		key?: string

		// Toleration operator. The operator is one of the following:
		// Equal or Exists
		operator?: string

		// Toleration value. The value is any string, up to 63 characters.
		// The value must begin with a letter or number, and may contain
		// letters, numbers, hyphens, dots, and underscores.
		value?: string

		// Toleration effect. The effect is one of the following:
		// NoSchedule, PreferNoSchedule or NoExecute
		effect?: string
		...
	}

	// list of volumes needed by this service, may result in
	// persistent volume-claims or transient volumes
	#volumes: [...{
		// existing pvc Name that is already existing on openshift
		persistentVolumeClaimName?: string

		// path onto which the volume will be mounted
		path!: string

		// the requested size of the volume in Mega- or Giga-Byte. If this
		// is specified, it will generate a volume-claim, if not an
		// anonymous volume of type emptyDir will be created
		size?: =~"\\d+(M|G|Mi|Gi)"

		// whether or not the volume can be mounted by multiple nodes,
		// generates a global volume for docker-compose environments
		shared?: bool
		...
	}]
	...
}

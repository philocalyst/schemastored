// JSON schema for Apex Up configuration files
package mypackage

#Up: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/up.json")

	// Name of the project.
	//
	// A machine-friendly project name.
	name!: string

	// Description of the project.
	//
	// An optional project description.
	description?: string

	// Type of project.
	//
	// The type of project.
	type?: "static" | "server"

	// AWS profile.
	//
	// AWS credentials profile name, these are stored in
	// ~/.aws/credentials.
	profile?: string

	// List of target AWS regions for deployment.
	regions?: [_, ...] & [..."us-east-2" | "us-east-1" | "us-west-1" | "us-west-2" | "ap-south-1" | "ap-northeast-2" | "ap-southeast-1" | "ap-southeast-2" | "ap-northeast-1" | "ca-central-1" | "eu-central-1" | "eu-west-1" | "eu-west-2" | "eu-west-3" | "sa-east-1"]
	lambda?: {
		// Enables S3 acceleration.
		//
		// Enable S3 acceleration for faster uploads via the CloudFront
		// CDN.
		accelerate?: bool

		// Enables active warming.
		//
		// Active warming mitigates cold starts when enabled.
		warm?: bool

		// Active warming rate.
		//
		// Active warming sends requests to your application at this
		// interval.
		warm_rate?: string

		// Active warming container count.
		//
		// Number of concurrent containers to warm.
		warm_count?: int

		// Memory.
		//
		// Lambda memory size.
		memory?: (128 | 192 | 256 | 320 | 384 | 448 | 512 | 576 | 640 | 704 | 768 | 832 | 896 | 960 | 1024 | 1088 | 1152 | 1216 | 1280 | 1344 | 1408 | 1472 | 1536 | 1600 | 1664 | 1728 | 1792 | 1856 | 1920 | 1984 | 2048 | 2112 | 2176 | 2240 | 2304 | 2368 | 2432 | 2496 | 2560 | 2624 | 2688 | 2752 | 2816 | 2880 | 2944 | 3008) & int
		...
	}
	stages?: {
		production?: {
			// Domain name.
			//
			// Domain hostname for the stage.
			domain?: string
			...
		}
		staging?: {
			// Domain name.
			//
			// Domain hostname for the stage.
			domain?: string
			...
		}
		development?: {
			// Domain name.
			//
			// Domain hostname for the stage.
			domain?: string
			...
		}
		...
	}
	hooks?: {
		// Build hook.
		//
		// Hook command(s) to run.
		build?: string

		// Clean hook.
		//
		// Hook command(s) to run.
		clean?: string

		// Prebuild hook.
		//
		// Hook command(s) to run.
		prebuild?: string

		// Postbuild hook.
		//
		// Hook command(s) to run.
		postbuild?: string

		// Predeploy hook.
		//
		// Hook command(s) to run.
		predeploy?: string

		// Postdeploy hook.
		//
		// Hook command(s) to run.
		postdeploy?: string
		...
	}
	static?: {
		// Directory path.
		//
		// Path to directory from which assets are served.
		dir?: string

		// URL prefix.
		//
		// Optional URL path prefix.
		prefix?: string
		...
	}
	proxy?: {
		// Command.
		//
		// Command run to start your application.
		command?: string

		// Request timeout.
		//
		// Timeout in seconds per request.
		timeout?: int

		// Listen timeout.
		//
		// Timeout in seconds Up will wait for your app to boot and listen
		// on `PORT`.
		listen_timeout?: int

		// Shutdown timeout.
		//
		// Timeout in seconds Up will wait after sending a SIGINT to your
		// server, before sending a SIGKILL.
		shutdown_timeout?: int
		backoff?: {
			// Minimum delay.
			//
			// Minimum time in milliseconds before retrying.
			min?: int

			// Max delay.
			//
			// Maximum time in milliseconds before retrying.
			max?: int

			// Factor.
			//
			// Factor applied to each attempt.
			factor?: number

			// Retry attempts.
			//
			// Attempts made before failing.
			attempts?: int

			// Jitter.
			//
			// Apply jitter.
			jitter?: bool
			...
		}
		...
	}
	dns?: {
		...
	}
	environment?: {
		...
	}
	headers?: {
		...
	}
	error_pages?: {
		// Disable error pages.
		//
		// Disable default error pages.
		disable?: bool

		// Directory path.
		//
		// Path to directory from which error pages are served.
		dir?: string
		variables?: {
			// Support email.
			//
			// Support email for contact link.
			support_email?: string

			// Color.
			//
			// Theme color.
			color?: string
			...
		}
		...
	}
	cors?: {
		// Enable CORS.
		//
		// Enable Cross-Origin Resource Sharing.
		enable?: bool
		allowed_origins?: [...string]
		allowed_methods?: [...string]
		allowed_headers?: [...string]
		exposed_headers?: [...string]

		// Max Age.
		//
		// A number indicating how long (in seconds) the results of a
		// preflight request can be cached.
		max_age?: int

		// Allow Credentials.
		//
		// A boolean indicating whether the request can include user
		// credentials such as cookies, HTTP authentication or client
		// side SSL certificates. Defaults to true.
		allowed_credentials?: bool
		...
	}
	inject?: {
		...
	}
	redirects?: {
		...
	}
	actions?: [...{
		// Action Name.
		//
		// Name of the action for reference from alert definitions.
		name!: string

		// Action Type.
		//
		// Type of action to perform.
		type!: string
		emails?: [...string]
		numbers?: [...string]
		...
	}]
	alerts?: [...{
		// Metric name.
		//
		// Name of the metric.
		metric!: string

		// Statistics name.
		//
		// Name of statistic to perform.
		statistic!: "min" | "max" | "avg" | "sum" | "count"

		// Value Threshold.
		//
		// Threshold which is compared to the operator.
		threshold!: int

		// Action Name.
		//
		// Name of the action to perform.
		action!: string

		// Period.
		//
		// Period is the alert query time-span.
		period?: matchN(>=1, [int, string])

		// Evaluation Periods.
		//
		// Number of periods to evaluate over.
		evaluation_periods?: int

		// Operator.
		//
		// Operator is the comparison operator.
		operator?: ">" | "<" | ">=" | "<="

		// Namespace.
		//
		// Metric namespace.
		namespace?: string

		// Description.
		//
		// Informative alert description, displayed in the email, sms, or
		// slack.
		description?: string

		// Disable.
		//
		// Disable the alert.
		disable?: bool
		...
	}]
	...
}

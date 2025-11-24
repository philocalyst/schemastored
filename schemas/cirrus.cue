// JSON schema for Cirrus CI configuration files
package mypackage

#Cirrus: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://cirrus-ci.org/")

	// Boolean expression that can use environment variables.
	allow_failures?: string

	// Boolean expression that can use environment variables.
	auto_cancellation?: string
	aws_credentials?:   =~"^ENCRYPTED\\[!?[0-9a-z]*!?\\]$"

	// Azure Container Instance definition.
	azure_container_instance?: {
		cpu?: number

		// Docker Image.
		image?:  string
		memory?: =~"\\d+(G|Mb)?"

		// Container Platform.
		platform?: "linux" | "windows"

		// Azure zone.
		region?:         "westus" | "eastus"
		resource_group?: string
		...
	}
	azure_credentials?: =~"^ENCRYPTED\\[!?[0-9a-z]*!?\\]$"

	// Compute Engine instance definition.
	compute_engine_instance?: {
		cpu?:  number
		disk?: number

		// Image name or family.
		image?: string

		// Google Cloud project of an image.
		image_project?:         string
		memory?:                =~"\\d+(G|Mb)?"
		nested_virtualization?: bool

		// VM platform.
		platform?: "freebsd" | "linux" | "windows" | "solaris"
		...
	}

	// Container definition for Community Cluster.
	container?: {
		additional_containers?: [{
			// Container CMD to override.
			command?: matchN(>=1, [string, [string, ...]])
			cpu?: number

			// Map represented as an object.
			env?: {
				{[=~".*"]: string}
				...
			}

			// Map represented as an object.
			environment?: {
				{[=~".*"]: string}
				...
			}

			// Docker Image.
			image!:  string
			memory?: =~"\\d+(G|Mb)?"
			name?:   string

			// Port exposed by the container.
			port!: matchN(>=1, [number, string])

			// Boolean expression that can use environment variables.
			privileged?: string

			// Container readiness probe command.
			readiness_command?: matchN(>=1, [string, [string, ...]])
			...
		}, ...]
		cpu?: number

		// Arguments for Docker build
		docker_arguments?: {
			{[=~".*"]: string}
			...
		}

		// Relative path to Dockerfile to build container from.
		dockerfile?: string

		// Docker Image to use.
		image?: string

		// Boolean expression that can use environment variables.
		kvm?:             string
		memory?:          =~"\\d+(G|Mb)?"
		registry_config?: string

		// Boolean expression that can use environment variables.
		use_in_memory_disk?: string

		// Boolean expression that can use environment variables.
		use_static_ip?: string
		...
	}

	// AWS EC2 definition.
	ec2_instance?: {
		// AMI Image.
		image?: string

		// Image Platform.
		platform?: "freebsd" | "linux" | "windows" | "solaris"

		// AWS region.
		region?: "eu-north-1" | "eu-west-3" | "eu-west-2" | "eu-west-1" | "eu-central-1" | "us-east-1" | "us-east-2" | "us-west-1" | "us-west-2"
		type?:   string
		...
	}

	// EKS Container definition.
	eks_container?: {
		additional_containers?: [{
			// Container CMD to override.
			command?: matchN(>=1, [string, [string, ...]])
			cpu?: number

			// Map represented as an object.
			env?: {
				{[=~".*"]: string}
				...
			}

			// Map represented as an object.
			environment?: {
				{[=~".*"]: string}
				...
			}

			// Docker Image.
			image!:  string
			memory?: =~"\\d+(G|Mb)?"
			name?:   string

			// Port exposed by the container.
			port!: matchN(>=1, [number, string])

			// Boolean expression that can use environment variables.
			privileged?: string

			// Container readiness probe command.
			readiness_command?: matchN(>=1, [string, [string, ...]])
			...
		}, ...]

		// EKS cluster name.
		cluster_name?: string
		cpu?:          number

		// Docker Image.
		image?:  string
		memory?: =~"\\d+(G|Mb)?"

		// Kubernetes namespace to schedule CI jobs in.
		namespace?:  string
		privileged?: bool

		// AWS region.
		region?:             "eu-north-1" | "eu-west-3" | "eu-west-2" | "eu-west-1" | "eu-central-1" | "us-east-1" | "us-east-2" | "us-west-1" | "us-west-2"
		registry_config?:    string
		use_in_memory_disk?: bool
		...
	}

	// Map represented as an object.
	env?: {
		{[=~".*"]: string}
		...
	}

	// Map represented as an object.
	environment?: {
		{[=~".*"]: string}
		...
	}

	// Boolean expression that can use environment variables.
	experimental?: string

	// macOS Virtual Machine definition for Community Cluster.
	freebsd_instance?: {
		cpu?: number

		// FreeBSD VM image.
		image?: string

		// Image family.
		image_family?: string
		memory?:       =~"\\d+(G|Mb)?"

		// Boolean expression that can use environment variables.
		use_static_ip?: string
		...
	}

	// Google Compute Engine Virtual Machine definition.
	gce_container?: {
		additional_containers?: [{
			// Container CMD to override.
			command?: matchN(>=1, [string, [string, ...]])
			cpu?: number

			// Map represented as an object.
			env?: {
				{[=~".*"]: string}
				...
			}

			// Map represented as an object.
			environment?: {
				{[=~".*"]: string}
				...
			}

			// Docker Image.
			image!:  string
			memory?: =~"\\d+(G|Mb)?"
			name?:   string

			// Port exposed by the container.
			port!: matchN(>=1, [number, string])

			// Boolean expression that can use environment variables.
			privileged?: string

			// Container readiness probe command.
			readiness_command?: matchN(>=1, [string, [string, ...]])
			...
		}, ...]

		// Container image.
		container?: string
		cpu?:       number
		disk?:      number

		// Boolean expression that can use environment variables.
		enable_nested_virtualization?: string

		// Image family.
		image_family?: string

		// Image name.
		image_name?: string

		// Google Cloud project of an image.
		image_project?: string
		memory?:        =~"\\d+(G|Mb)?"

		// Boolean expression that can use environment variables.
		preemptible?: string

		// Google Cloud Scopes of the VM.
		scopes?: matchN(>=1, [string, [string, ...]])

		// Boolean expression that can use environment variables.
		use_ssd?: string

		// Google Cloud zone where to start a VM.
		zone?: "us-west1-b" | "us-west2-a" | "us-west1-c" | "us-west2-b" | "us-west2-c" | "europe-west1-d" | "europe-west2-c" | "europe-west3-b" | "europe-west4-a" | "europe-west3-c" | "europe-west4-b" | "europe-west1-b" | "europe-west2-a" | "europe-west1-c" | "europe-west2-b" | "europe-west3-a" | "us-west1-a" | "us-central1-a" | "europe-west4-c" | "us-central1-f" | "us-central1-b" | "us-central1-c" | "us-east1-b" | "us-east1-c" | "us-east1-d" | "us-east4-a" | "us-east4-b" | "us-east4-c"
		...
	}

	// Google Compute Engine Virtual Machine definition.
	gce_instance?: {
		cpu?:  number
		disk?: number

		// Boolean expression that can use environment variables.
		enable_nested_virtualization?: string

		// Image family.
		image_family?: string

		// Image name.
		image_name?: string

		// Google Cloud project of an image.
		image_project?: string
		memory?:        =~"\\d+(G|Mb)?"

		// VM platform.
		platform?: "freebsd" | "linux" | "windows" | "solaris"

		// Boolean expression that can use environment variables.
		preemptible?: string

		// Google Cloud Scopes of the VM.
		scopes?: matchN(>=1, [string, [string, ...]])

		// Machine Type.
		type?: string

		// Boolean expression that can use environment variables.
		use_ssd?: string

		// Google Cloud zone where to start a VM.
		zone?: "us-west1-b" | "us-west2-a" | "us-west1-c" | "us-west2-b" | "us-west2-c" | "europe-west1-d" | "europe-west2-c" | "europe-west3-b" | "europe-west4-a" | "europe-west3-c" | "europe-west4-b" | "europe-west1-b" | "europe-west2-a" | "europe-west1-c" | "europe-west2-b" | "europe-west3-a" | "us-west1-a" | "us-central1-a" | "europe-west4-c" | "us-central1-f" | "us-central1-b" | "us-central1-c" | "us-east1-b" | "us-east1-c" | "us-east1-d" | "us-east4-a" | "us-east4-b" | "us-east4-c"
		...
	}
	gcp_credentials?: =~"^ENCRYPTED\\[!?[0-9a-z]*!?\\]$"

	// Google Kubernetes Engine Container definition.
	gke_container?: {
		additional_containers?: [{
			// Container CMD to override.
			command?: matchN(>=1, [string, [string, ...]])
			cpu?: number

			// Map represented as an object.
			env?: {
				{[=~".*"]: string}
				...
			}

			// Map represented as an object.
			environment?: {
				{[=~".*"]: string}
				...
			}

			// Docker Image.
			image!:  string
			memory?: =~"\\d+(G|Mb)?"
			name?:   string

			// Port exposed by the container.
			port!: matchN(>=1, [number, string])

			// Boolean expression that can use environment variables.
			privileged?: string

			// Container readiness probe command.
			readiness_command?: matchN(>=1, [string, [string, ...]])
			...
		}, ...]

		// Image name.
		builder_image_name?: string

		// Google Cloud project of an image used to build Docker container
		// from Dockerfile.
		builder_image_project?: string

		// GKE cluster name.
		cluster_name?: string
		cpu?:          number

		// Arguments for Docker build
		docker_arguments?: {
			{[=~".*"]: string}
			...
		}

		// Relative path to Dockerfile.
		dockerfile?: string

		// Docker Image.
		image?:  string
		memory?: =~"\\d+(G|Mb)?"

		// Kubernetes namespace to schedule CI jobs in.
		namespace?: string

		// Container Platform.
		platform?:           "linux" | "windows"
		privileged?:         bool
		registry_config?:    string
		use_in_memory_disk?: bool

		// Google Cloud zone of the cluster.
		zone?: "us-west1-b" | "us-west2-a" | "us-west1-c" | "us-west2-b" | "us-west2-c" | "europe-west1-d" | "europe-west2-c" | "europe-west3-b" | "europe-west4-a" | "europe-west3-c" | "europe-west4-b" | "europe-west1-b" | "europe-west2-a" | "europe-west1-c" | "europe-west2-b" | "europe-west3-a" | "us-west1-a" | "us-central1-a" | "europe-west4-c" | "us-central1-f" | "us-central1-b" | "us-central1-c" | "us-east1-b" | "us-east1-c" | "us-east1-d" | "us-east4-a" | "us-east4-b" | "us-east4-c"
		...
	}

	// macOS Virtual Machine definition for Community Cluster.
	macos_instance?: {
		// macOS VM image.
		image?: string
		...
	}

	// Boolean expression that can use environment variables.
	only_if?: string

	// macOS Virtual Machine definition for Community Cluster.
	osx_instance?: {
		// macOS VM image.
		image?: string
		...
	}

	// Persistent Worker definition.
	persistent_worker?: {
		// Persistent Worker isolation.
		isolation?: {
			// Parallels VM isolation.
			parallels?: {
				// Image name.
				image?: string

				// SSH password
				password?: string

				// Image Platform.
				platform?: "darwin" | "linux" | "windows"

				// SSH username
				user?: string
				...
			}
			...
		}

		// Labels for selection.
		labels?: string
		...
	}

	// Boolean expression that can use environment variables.
	skip?: string

	// Boolean expression that can use environment variables.
	skip_notifications?: string

	// Boolean expression that can use environment variables.
	stateful?: string

	// Task timeout in minutes
	timeout_in?: string

	// Trigger type
	trigger_type?: "automatic" | "manual"

	// Boolean expression that can use environment variables.
	use_compute_credits?: string

	// Windows Container definition for Community Cluster.
	windows_container?: {
		cpu?: number

		// Arguments for Docker build
		docker_arguments?: {
			{[=~".*"]: string}
			...
		}

		// Relative path to Dockerfile to build container from.
		dockerfile?: string

		// Docker Image to use.
		image?:  string
		memory?: =~"\\d+(G|Mb)?"

		// Windows version of container.
		os_version?: "2019" | "1709" | "1803"

		// Boolean expression that can use environment variables.
		use_static_ip?: string
		...
	}

	{[=~"^(.*)docker_builder$" & !~"^(allow_failures|auto_cancellation|aws_credentials|azure_container_instance|azure_credentials|compute_engine_instance|container|ec2_instance|eks_container|env|environment|experimental|freebsd_instance|gce_container|gce_instance|gcp_credentials|gke_container|macos_instance|only_if|osx_instance|persistent_worker|skip|skip_notifications|stateful|timeout_in|trigger_type|use_compute_credits|windows_container)$"]: {
		alias?: string

		// Boolean expression that can use environment variables.
		allow_failures?: string

		// ALWAYS commands.
		always?: {
			{[=~"^(.*)artifacts$"]: {
				// Content Format.
				format?: string, name?: string

				// Path or pattern of artifacts.
				path?: string, paths?: [string, ...]

				// Content Type.
				type?: string, ...
			}}

			{[=~"^(.*)background_script$"]: matchN(>=1, [string, [string, ...]])}

			{[=~"^(.*)cache$"]: {
				// Script that is used to calculate cache key.
				fingerprint_script?: matchN(>=1, [string, [string, ...]])

				// Path of a folder to cache.
				folder!: string, name?: string

				// In case of a cache miss this script will be executed.
				populate_script?: matchN(>=1, [string, [string, ...]])

				// Boolean expression. A flag to check if contents of folder has
				// changed after a cache hit.
				reupload_on_changes?: string, ...
			}}

			{[=~"^(.*)file$"]: {
				name?: string

				// Destination path.
				path!: string

				// Environment variable name.
				variable_name!: string, ...
			}}

			{[=~"^(.*)script$"]: matchN(>=1, [string, [string, ...]])}
			...
		}

		// Boolean expression that can use environment variables.
		auto_cancellation?: string

		// List of task names this task depends on.
		depends_on?: matchN(>=1, [string, [string, ...]])

		// Map represented as an object.
		env?: {
			{[=~".*"]: string}
			...
		}

		// Map represented as an object.
		environment?: {
			{[=~".*"]: string}
			...
		}

		// Lock name for triggering and execution
		execution_lock?: string

		// Boolean expression that can use environment variables.
		experimental?: string, name?: string

		// ON_FAILURE commands.
		on_failure?: {
			{[=~"^(.*)artifacts$"]: {
				// Content Format.
				format?: string, name?: string

				// Path or pattern of artifacts.
				path?: string, paths?: [string, ...]

				// Content Type.
				type?: string, ...
			}}

			{[=~"^(.*)background_script$"]: matchN(>=1, [string, [string, ...]])}

			{[=~"^(.*)cache$"]: {
				// Script that is used to calculate cache key.
				fingerprint_script?: matchN(>=1, [string, [string, ...]])

				// Path of a folder to cache.
				folder!: string, name?: string

				// In case of a cache miss this script will be executed.
				populate_script?: matchN(>=1, [string, [string, ...]])

				// Boolean expression. A flag to check if contents of folder has
				// changed after a cache hit.
				reupload_on_changes?: string, ...
			}}

			{[=~"^(.*)file$"]: {
				name?: string

				// Destination path.
				path!: string

				// Environment variable name.
				variable_name!: string, ...
			}}

			{[=~"^(.*)script$"]: matchN(>=1, [string, [string, ...]])}
			...
		}

		// ON_SUCCESS commands.
		on_success?: {
			{[=~"^(.*)artifacts$"]: {
				// Content Format.
				format?: string, name?: string

				// Path or pattern of artifacts.
				path?: string, paths?: [string, ...]

				// Content Type.
				type?: string, ...
			}}

			{[=~"^(.*)background_script$"]: matchN(>=1, [string, [string, ...]])}

			{[=~"^(.*)cache$"]: {
				// Script that is used to calculate cache key.
				fingerprint_script?: matchN(>=1, [string, [string, ...]])

				// Path of a folder to cache.
				folder!: string, name?: string

				// In case of a cache miss this script will be executed.
				populate_script?: matchN(>=1, [string, [string, ...]])

				// Boolean expression. A flag to check if contents of folder has
				// changed after a cache hit.
				reupload_on_changes?: string, ...
			}}

			{[=~"^(.*)file$"]: {
				name?: string

				// Destination path.
				path!: string

				// Environment variable name.
				variable_name!: string, ...
			}}

			{[=~"^(.*)script$"]: matchN(>=1, [string, [string, ...]])}
			...
		}

		// Boolean expression that can use environment variables.
		only_if?: string

		// Windows version of container.
		os_version?: "2019" | "1709" | "1803"

		// Container Platform.
		platform?: "linux" | "windows"

		// List of required labels on a PR.
		required_pr_labels?: matchN(>=1, [string, [string, ...]])

		// Boolean expression that can use environment variables.
		skip?: string

		// Boolean expression that can use environment variables.
		skip_notifications?: string

		// Boolean expression that can use environment variables.
		stateful?: string

		// Task timeout in minutes
		timeout_in?: string

		// Trigger type
		trigger_type?: "automatic" | "manual"

		// Boolean expression that can use environment variables.
		use_compute_credits?: string

		// Boolean expression that can use environment variables.
		use_static_ip?: string

		{[=~"^(.*)artifacts$" & !~"^(alias|allow_failures|always|auto_cancellation|depends_on|env|environment|execution_lock|experimental|name|on_failure|on_success|only_if|os_version|platform|required_pr_labels|skip|skip_notifications|stateful|timeout_in|trigger_type|use_compute_credits|use_static_ip)$"]: {
			// Content Format.
			format?: string, name?: string

			// Path or pattern of artifacts.
			path?: string, paths?: [string, ...]

			// Content Type.
			type?: string, ...
		}}

		{[=~"^(.*)background_script$" & !~"^(alias|allow_failures|always|auto_cancellation|depends_on|env|environment|execution_lock|experimental|name|on_failure|on_success|only_if|os_version|platform|required_pr_labels|skip|skip_notifications|stateful|timeout_in|trigger_type|use_compute_credits|use_static_ip)$"]: matchN(>=1, [string, [string, ...]])}

		{[=~"^(.*)cache$" & !~"^(alias|allow_failures|always|auto_cancellation|depends_on|env|environment|execution_lock|experimental|name|on_failure|on_success|only_if|os_version|platform|required_pr_labels|skip|skip_notifications|stateful|timeout_in|trigger_type|use_compute_credits|use_static_ip)$"]: {
			// Script that is used to calculate cache key.
			fingerprint_script?: matchN(>=1, [string, [string, ...]])

			// Path of a folder to cache.
			folder!: string, name?: string

			// In case of a cache miss this script will be executed.
			populate_script?: matchN(>=1, [string, [string, ...]])

			// Boolean expression. A flag to check if contents of folder has
			// changed after a cache hit.
			reupload_on_changes?: string, ...
		}}

		{[=~"^(.*)file$" & !~"^(alias|allow_failures|always|auto_cancellation|depends_on|env|environment|execution_lock|experimental|name|on_failure|on_success|only_if|os_version|platform|required_pr_labels|skip|skip_notifications|stateful|timeout_in|trigger_type|use_compute_credits|use_static_ip)$"]: {
			name?: string

			// Destination path.
			path!: string

			// Environment variable name.
			variable_name!: string, ...
		}}

		{[=~"^(.*)script$" & !~"^(alias|allow_failures|always|auto_cancellation|depends_on|env|environment|execution_lock|experimental|name|on_failure|on_success|only_if|os_version|platform|required_pr_labels|skip|skip_notifications|stateful|timeout_in|trigger_type|use_compute_credits|use_static_ip)$"]: matchN(>=1, [string, [string, ...]])}
		...
	}}

	{[=~"^(.*)gke_pipe$" & !~"^(allow_failures|auto_cancellation|aws_credentials|azure_container_instance|azure_credentials|compute_engine_instance|container|ec2_instance|eks_container|env|environment|experimental|freebsd_instance|gce_container|gce_instance|gcp_credentials|gke_container|macos_instance|only_if|osx_instance|persistent_worker|skip|skip_notifications|stateful|timeout_in|trigger_type|use_compute_credits|windows_container)$"]: {
		alias?: string

		// Boolean expression that can use environment variables.
		allow_failures?: string

		// Boolean expression that can use environment variables.
		auto_cancellation?: string

		// GKE cluster name.
		cluster_name?: string

		// List of task names this task depends on.
		depends_on?: matchN(>=1, [string, [string, ...]])

		// Map represented as an object.
		env?: {
			{[=~".*"]: string}
			...
		}

		// Map represented as an object.
		environment?: {
			{[=~".*"]: string}
			...
		}

		// Lock name for triggering and execution
		execution_lock?: string

		// Boolean expression that can use environment variables.
		experimental?: string, gcp_credentials?: =~"^ENCRYPTED\\[!?[0-9a-z]*!?\\]$", name?: string

		// Kubernetes namespace to schedule CI jobs in.
		namespace?: string

		// Boolean expression that can use environment variables.
		only_if?: string

		// List of required labels on a PR.
		required_pr_labels?: matchN(>=1, [string, [string, ...]])

		// Pipe resources
		resources?: {
			cpu?: number, memory?: =~"\\d+(G|Mb)?", ...
		}

		// Boolean expression that can use environment variables.
		skip_notifications?: string

		// Boolean expression that can use environment variables.
		stateful?: string, steps?: [{
				// ALWAYS commands.
				always?: {
				{[=~"^(.*)artifacts$"]: {
					// Content Format.
					format?: string, name?: string

					// Path or pattern of artifacts.
					path?: string, paths?: [string, ...]

					// Content Type.
					type?: string, ...
				}}

				{[=~"^(.*)background_script$"]: matchN(>=1, [string, [string, ...]])}

				{[=~"^(.*)cache$"]: {
					// Script that is used to calculate cache key.
					fingerprint_script?: matchN(>=1, [string, [string, ...]])

					// Path of a folder to cache.
					folder!: string, name?: string

					// In case of a cache miss this script will be executed.
					populate_script?: matchN(>=1, [string, [string, ...]])

					// Boolean expression. A flag to check if contents of folder has
					// changed after a cache hit.
					reupload_on_changes?: string, ...
				}}

				{[=~"^(.*)file$"]: {
					name?: string

					// Destination path.
					path!: string

					// Environment variable name.
					variable_name!: string, ...
				}}

				{[=~"^(.*)script$"]: matchN(>=1, [string, [string, ...]])}
				...
			}

			// Docker Image to use.
			image!: string

			// ON_FAILURE commands.
			on_failure?: {
				{[=~"^(.*)artifacts$"]: {
					// Content Format.
					format?: string, name?: string

					// Path or pattern of artifacts.
					path?: string, paths?: [string, ...]

					// Content Type.
					type?: string, ...
				}}

				{[=~"^(.*)background_script$"]: matchN(>=1, [string, [string, ...]])}

				{[=~"^(.*)cache$"]: {
					// Script that is used to calculate cache key.
					fingerprint_script?: matchN(>=1, [string, [string, ...]])

					// Path of a folder to cache.
					folder!: string, name?: string

					// In case of a cache miss this script will be executed.
					populate_script?: matchN(>=1, [string, [string, ...]])

					// Boolean expression. A flag to check if contents of folder has
					// changed after a cache hit.
					reupload_on_changes?: string, ...
				}}

				{[=~"^(.*)file$"]: {
					name?: string

					// Destination path.
					path!: string

					// Environment variable name.
					variable_name!: string, ...
				}}

				{[=~"^(.*)script$"]: matchN(>=1, [string, [string, ...]])}
				...
			}

			// ON_SUCCESS commands.
			on_success?: {
				{[=~"^(.*)artifacts$"]: {
					// Content Format.
					format?: string, name?: string

					// Path or pattern of artifacts.
					path?: string, paths?: [string, ...]

					// Content Type.
					type?: string, ...
				}}

				{[=~"^(.*)background_script$"]: matchN(>=1, [string, [string, ...]])}

				{[=~"^(.*)cache$"]: {
					// Script that is used to calculate cache key.
					fingerprint_script?: matchN(>=1, [string, [string, ...]])

					// Path of a folder to cache.
					folder!: string, name?: string

					// In case of a cache miss this script will be executed.
					populate_script?: matchN(>=1, [string, [string, ...]])

					// Boolean expression. A flag to check if contents of folder has
					// changed after a cache hit.
					reupload_on_changes?: string, ...
				}}

				{[=~"^(.*)file$"]: {
					name?: string

					// Destination path.
					path!: string

					// Environment variable name.
					variable_name!: string, ...
				}}

				{[=~"^(.*)script$"]: matchN(>=1, [string, [string, ...]])}
				...
			}

			{[=~"^(.*)artifacts$" & !~"^(always|image|on_failure|on_success)$"]: {
				// Content Format.
				format?: string, name?: string

				// Path or pattern of artifacts.
				path?: string, paths?: [string, ...]

				// Content Type.
				type?: string, ...
			}}

			{[=~"^(.*)cache$" & !~"^(always|image|on_failure|on_success)$"]: {
				// Script that is used to calculate cache key.
				fingerprint_script?: matchN(>=1, [string, [string, ...]])

				// Path of a folder to cache.
				folder!: string, name?: string

				// In case of a cache miss this script will be executed.
				populate_script?: matchN(>=1, [string, [string, ...]])

				// Boolean expression. A flag to check if contents of folder has
				// changed after a cache hit.
				reupload_on_changes?: string, ...
			}}

			{[=~"^(.*)file$" & !~"^(always|image|on_failure|on_success)$"]: {
				name?: string

				// Destination path.
				path!: string

				// Environment variable name.
				variable_name!: string, ...
			}}

			{[=~"^(.*)script$" & !~"^(always|image|on_failure|on_success)$"]: matchN(>=1, [string, [string, ...]])}
			...
		}, ...]

		// Task timeout in minutes
		timeout_in?: string

		// Trigger type
		trigger_type?: "automatic" | "manual"

		// Boolean expression that can use environment variables.
		use_compute_credits?: string

		// Google Cloud zone of the cluster.
		zone?: "us-west1-b" | "us-west2-a" | "us-west1-c" | "us-west2-b" | "us-west2-c" | "europe-west1-d" | "europe-west2-c" | "europe-west3-b" | "europe-west4-a" | "europe-west3-c" | "europe-west4-b" | "europe-west1-b" | "europe-west2-a" | "europe-west1-c" | "europe-west2-b" | "europe-west3-a" | "us-west1-a" | "us-central1-a" | "europe-west4-c" | "us-central1-f" | "us-central1-b" | "us-central1-c" | "us-east1-b" | "us-east1-c" | "us-east1-d" | "us-east4-a" | "us-east4-b" | "us-east4-c", ...
	}}

	{[=~"^(.*)pipe$" & !~"^(allow_failures|auto_cancellation|aws_credentials|azure_container_instance|azure_credentials|compute_engine_instance|container|ec2_instance|eks_container|env|environment|experimental|freebsd_instance|gce_container|gce_instance|gcp_credentials|gke_container|macos_instance|only_if|osx_instance|persistent_worker|skip|skip_notifications|stateful|timeout_in|trigger_type|use_compute_credits|windows_container)$"]: {
		alias?: string

		// Boolean expression that can use environment variables.
		allow_failures?: string

		// Boolean expression that can use environment variables.
		auto_cancellation?: string

		// List of task names this task depends on.
		depends_on?: matchN(>=1, [string, [string, ...]])

		// Map represented as an object.
		env?: {
			{[=~".*"]: string}
			...
		}

		// Map represented as an object.
		environment?: {
			{[=~".*"]: string}
			...
		}

		// Lock name for triggering and execution
		execution_lock?: string

		// Boolean expression that can use environment variables.
		experimental?: string, name?: string

		// Boolean expression that can use environment variables.
		only_if?: string

		// List of required labels on a PR.
		required_pr_labels?: matchN(>=1, [string, [string, ...]])

		// Pipe resources
		resources?: {
			cpu?: number, memory?: =~"\\d+(G|Mb)?", ...
		}

		// Boolean expression that can use environment variables.
		skip?: string

		// Boolean expression that can use environment variables.
		skip_notifications?: string

		// Boolean expression that can use environment variables.
		stateful?: string, steps?: [{
				// ALWAYS commands.
				always?: {
				{[=~"^(.*)artifacts$"]: {
					// Content Format.
					format?: string, name?: string

					// Path or pattern of artifacts.
					path?: string, paths?: [string, ...]

					// Content Type.
					type?: string, ...
				}}

				{[=~"^(.*)background_script$"]: matchN(>=1, [string, [string, ...]])}

				{[=~"^(.*)cache$"]: {
					// Script that is used to calculate cache key.
					fingerprint_script?: matchN(>=1, [string, [string, ...]])

					// Path of a folder to cache.
					folder!: string, name?: string

					// In case of a cache miss this script will be executed.
					populate_script?: matchN(>=1, [string, [string, ...]])

					// Boolean expression. A flag to check if contents of folder has
					// changed after a cache hit.
					reupload_on_changes?: string, ...
				}}

				{[=~"^(.*)file$"]: {
					name?: string

					// Destination path.
					path!: string

					// Environment variable name.
					variable_name!: string, ...
				}}

				{[=~"^(.*)script$"]: matchN(>=1, [string, [string, ...]])}
				...
			}

			// Docker Image to use.
			image!: string

			// ON_FAILURE commands.
			on_failure?: {
				{[=~"^(.*)artifacts$"]: {
					// Content Format.
					format?: string, name?: string

					// Path or pattern of artifacts.
					path?: string, paths?: [string, ...]

					// Content Type.
					type?: string, ...
				}}

				{[=~"^(.*)background_script$"]: matchN(>=1, [string, [string, ...]])}

				{[=~"^(.*)cache$"]: {
					// Script that is used to calculate cache key.
					fingerprint_script?: matchN(>=1, [string, [string, ...]])

					// Path of a folder to cache.
					folder!: string, name?: string

					// In case of a cache miss this script will be executed.
					populate_script?: matchN(>=1, [string, [string, ...]])

					// Boolean expression. A flag to check if contents of folder has
					// changed after a cache hit.
					reupload_on_changes?: string, ...
				}}

				{[=~"^(.*)file$"]: {
					name?: string

					// Destination path.
					path!: string

					// Environment variable name.
					variable_name!: string, ...
				}}

				{[=~"^(.*)script$"]: matchN(>=1, [string, [string, ...]])}
				...
			}

			// ON_SUCCESS commands.
			on_success?: {
				{[=~"^(.*)artifacts$"]: {
					// Content Format.
					format?: string, name?: string

					// Path or pattern of artifacts.
					path?: string, paths?: [string, ...]

					// Content Type.
					type?: string, ...
				}}

				{[=~"^(.*)background_script$"]: matchN(>=1, [string, [string, ...]])}

				{[=~"^(.*)cache$"]: {
					// Script that is used to calculate cache key.
					fingerprint_script?: matchN(>=1, [string, [string, ...]])

					// Path of a folder to cache.
					folder!: string, name?: string

					// In case of a cache miss this script will be executed.
					populate_script?: matchN(>=1, [string, [string, ...]])

					// Boolean expression. A flag to check if contents of folder has
					// changed after a cache hit.
					reupload_on_changes?: string, ...
				}}

				{[=~"^(.*)file$"]: {
					name?: string

					// Destination path.
					path!: string

					// Environment variable name.
					variable_name!: string, ...
				}}

				{[=~"^(.*)script$"]: matchN(>=1, [string, [string, ...]])}
				...
			}

			{[=~"^(.*)artifacts$" & !~"^(always|image|on_failure|on_success)$"]: {
				// Content Format.
				format?: string, name?: string

				// Path or pattern of artifacts.
				path?: string, paths?: [string, ...]

				// Content Type.
				type?: string, ...
			}}

			{[=~"^(.*)cache$" & !~"^(always|image|on_failure|on_success)$"]: {
				// Script that is used to calculate cache key.
				fingerprint_script?: matchN(>=1, [string, [string, ...]])

				// Path of a folder to cache.
				folder!: string, name?: string

				// In case of a cache miss this script will be executed.
				populate_script?: matchN(>=1, [string, [string, ...]])

				// Boolean expression. A flag to check if contents of folder has
				// changed after a cache hit.
				reupload_on_changes?: string, ...
			}}

			{[=~"^(.*)file$" & !~"^(always|image|on_failure|on_success)$"]: {
				name?: string

				// Destination path.
				path!: string

				// Environment variable name.
				variable_name!: string, ...
			}}

			{[=~"^(.*)script$" & !~"^(always|image|on_failure|on_success)$"]: matchN(>=1, [string, [string, ...]])}
			...
		}, ...]

		// Task timeout in minutes
		timeout_in?: string

		// Trigger type
		trigger_type?: "automatic" | "manual"

		// Boolean expression that can use environment variables.
		use_compute_credits?: string, ...
	}}

	{[=~"^(.*)task$" & !~"^(allow_failures|auto_cancellation|aws_credentials|azure_container_instance|azure_credentials|compute_engine_instance|container|ec2_instance|eks_container|env|environment|experimental|freebsd_instance|gce_container|gce_instance|gcp_credentials|gke_container|macos_instance|only_if|osx_instance|persistent_worker|skip|skip_notifications|stateful|timeout_in|trigger_type|use_compute_credits|windows_container)$"]: {
		alias?: string

		// Boolean expression that can use environment variables.
		allow_failures?: string

		// ALWAYS commands.
		always?: {
			{[=~"^(.*)artifacts$"]: {
				// Content Format.
				format?: string, name?: string

				// Path or pattern of artifacts.
				path?: string, paths?: [string, ...]

				// Content Type.
				type?: string, ...
			}}

			{[=~"^(.*)background_script$"]: matchN(>=1, [string, [string, ...]])}

			{[=~"^(.*)cache$"]: {
				// Script that is used to calculate cache key.
				fingerprint_script?: matchN(>=1, [string, [string, ...]])

				// Path of a folder to cache.
				folder!: string, name?: string

				// In case of a cache miss this script will be executed.
				populate_script?: matchN(>=1, [string, [string, ...]])

				// Boolean expression. A flag to check if contents of folder has
				// changed after a cache hit.
				reupload_on_changes?: string, ...
			}}

			{[=~"^(.*)file$"]: {
				name?: string

				// Destination path.
				path!: string

				// Environment variable name.
				variable_name!: string, ...
			}}

			{[=~"^(.*)script$"]: matchN(>=1, [string, [string, ...]])}
			...
		}

		// Boolean expression that can use environment variables.
		auto_cancellation?: string, aws_credentials?: =~"^ENCRYPTED\\[!?[0-9a-z]*!?\\]$"

		// Azure Container Instance definition.
		azure_container_instance?: {
			cpu?: number

			// Docker Image.
			image?: string, memory?: =~"\\d+(G|Mb)?"

			// Container Platform.
			platform?: "linux" | "windows"

			// Azure zone.
			region?: "westus" | "eastus", resource_group?: string, ...
		}
		azure_credentials?: =~"^ENCRYPTED\\[!?[0-9a-z]*!?\\]$"

		// Compute Engine instance definition.
		compute_engine_instance?: {
			cpu?: number, disk?: number

			// Image name or family.
			image?: string

			// Google Cloud project of an image.
			image_project?: string, memory?: =~"\\d+(G|Mb)?", nested_virtualization?: bool

			// VM platform.
			platform?: "freebsd" | "linux" | "windows" | "solaris", ...
		}

		// Container definition for Community Cluster.
		container?: {
			additional_containers?: [{
				// Container CMD to override.
				command?: matchN(>=1, [string, [string, ...]])
				cpu?: number

				// Map represented as an object.
				env?: {
					{[=~".*"]: string}
					...
				}

				// Map represented as an object.
				environment?: {
					{[=~".*"]: string}
					...
				}

				// Docker Image.
				image!: string, memory?: =~"\\d+(G|Mb)?", name?: string

				// Port exposed by the container.
				port!: matchN(>=1, [number, string])

				// Boolean expression that can use environment variables.
				privileged?: string

				// Container readiness probe command.
				readiness_command?: matchN(>=1, [string, [string, ...]])
				...
			}, ...]
			cpu?: number

			// Arguments for Docker build
			docker_arguments?: {
				{[=~".*"]: string}
				...
			}

			// Relative path to Dockerfile to build container from.
			dockerfile?: string

			// Docker Image to use.
			image?: string

			// Boolean expression that can use environment variables.
			kvm?: string, memory?: =~"\\d+(G|Mb)?", registry_config?: string

			// Boolean expression that can use environment variables.
			use_in_memory_disk?: string

			// Boolean expression that can use environment variables.
			use_static_ip?: string, ...
		}

		// List of task names this task depends on.
		depends_on?: matchN(>=1, [string, [string, ...]])

		// AWS EC2 definition.
		ec2_instance?: {
			// AMI Image.
			image?: string

			// Image Platform.
			platform?: "freebsd" | "linux" | "windows" | "solaris"

			// AWS region.
			region?: "eu-north-1" | "eu-west-3" | "eu-west-2" | "eu-west-1" | "eu-central-1" | "us-east-1" | "us-east-2" | "us-west-1" | "us-west-2", type?: string, ...
		}

		// EKS Container definition.
		eks_container?: {
			additional_containers?: [{
				// Container CMD to override.
				command?: matchN(>=1, [string, [string, ...]])
				cpu?: number

				// Map represented as an object.
				env?: {
					{[=~".*"]: string}
					...
				}

				// Map represented as an object.
				environment?: {
					{[=~".*"]: string}
					...
				}

				// Docker Image.
				image!: string, memory?: =~"\\d+(G|Mb)?", name?: string

				// Port exposed by the container.
				port!: matchN(>=1, [number, string])

				// Boolean expression that can use environment variables.
				privileged?: string

				// Container readiness probe command.
				readiness_command?: matchN(>=1, [string, [string, ...]])
				...
			}, ...]

			// EKS cluster name.
			cluster_name?: string, cpu?: number

			// Docker Image.
			image?: string, memory?: =~"\\d+(G|Mb)?"

			// Kubernetes namespace to schedule CI jobs in.
			namespace?: string, privileged?: bool

			// AWS region.
			region?: "eu-north-1" | "eu-west-3" | "eu-west-2" | "eu-west-1" | "eu-central-1" | "us-east-1" | "us-east-2" | "us-west-1" | "us-west-2", registry_config?: string, use_in_memory_disk?: bool, ...
		}

		// Map represented as an object.
		env?: {
			{[=~".*"]: string}
			...
		}

		// Map represented as an object.
		environment?: {
			{[=~".*"]: string}
			...
		}

		// Lock name for triggering and execution
		execution_lock?: string

		// Boolean expression that can use environment variables.
		experimental?: string

		// macOS Virtual Machine definition for Community Cluster.
		freebsd_instance?: {
			cpu?: number

			// FreeBSD VM image.
			image?: string

			// Image family.
			image_family?: string, memory?: =~"\\d+(G|Mb)?"

			// Boolean expression that can use environment variables.
			use_static_ip?: string, ...
		}

		// Google Compute Engine Virtual Machine definition.
		gce_container?: {
			additional_containers?: [{
				// Container CMD to override.
				command?: matchN(>=1, [string, [string, ...]])
				cpu?: number

				// Map represented as an object.
				env?: {
					{[=~".*"]: string}
					...
				}

				// Map represented as an object.
				environment?: {
					{[=~".*"]: string}
					...
				}

				// Docker Image.
				image!: string, memory?: =~"\\d+(G|Mb)?", name?: string

				// Port exposed by the container.
				port!: matchN(>=1, [number, string])

				// Boolean expression that can use environment variables.
				privileged?: string

				// Container readiness probe command.
				readiness_command?: matchN(>=1, [string, [string, ...]])
				...
			}, ...]

			// Container image.
			container?: string, cpu?: number, disk?: number

			// Boolean expression that can use environment variables.
			enable_nested_virtualization?: string

			// Image family.
			image_family?: string

			// Image name.
			image_name?: string

			// Google Cloud project of an image.
			image_project?: string, memory?: =~"\\d+(G|Mb)?"

			// Boolean expression that can use environment variables.
			preemptible?: string

			// Google Cloud Scopes of the VM.
			scopes?: matchN(>=1, [string, [string, ...]])

			// Boolean expression that can use environment variables.
			use_ssd?: string

			// Google Cloud zone where to start a VM.
			zone?: "us-west1-b" | "us-west2-a" | "us-west1-c" | "us-west2-b" | "us-west2-c" | "europe-west1-d" | "europe-west2-c" | "europe-west3-b" | "europe-west4-a" | "europe-west3-c" | "europe-west4-b" | "europe-west1-b" | "europe-west2-a" | "europe-west1-c" | "europe-west2-b" | "europe-west3-a" | "us-west1-a" | "us-central1-a" | "europe-west4-c" | "us-central1-f" | "us-central1-b" | "us-central1-c" | "us-east1-b" | "us-east1-c" | "us-east1-d" | "us-east4-a" | "us-east4-b" | "us-east4-c", ...
		}

		// Google Compute Engine Virtual Machine definition.
		gce_instance?: {
			cpu?: number, disk?: number

			// Boolean expression that can use environment variables.
			enable_nested_virtualization?: string

			// Image family.
			image_family?: string

			// Image name.
			image_name?: string

			// Google Cloud project of an image.
			image_project?: string, memory?: =~"\\d+(G|Mb)?"

			// VM platform.
			platform?: "freebsd" | "linux" | "windows" | "solaris"

			// Boolean expression that can use environment variables.
			preemptible?: string

			// Google Cloud Scopes of the VM.
			scopes?: matchN(>=1, [string, [string, ...]])

			// Machine Type.
			type?: string

			// Boolean expression that can use environment variables.
			use_ssd?: string

			// Google Cloud zone where to start a VM.
			zone?: "us-west1-b" | "us-west2-a" | "us-west1-c" | "us-west2-b" | "us-west2-c" | "europe-west1-d" | "europe-west2-c" | "europe-west3-b" | "europe-west4-a" | "europe-west3-c" | "europe-west4-b" | "europe-west1-b" | "europe-west2-a" | "europe-west1-c" | "europe-west2-b" | "europe-west3-a" | "us-west1-a" | "us-central1-a" | "europe-west4-c" | "us-central1-f" | "us-central1-b" | "us-central1-c" | "us-east1-b" | "us-east1-c" | "us-east1-d" | "us-east4-a" | "us-east4-b" | "us-east4-c", ...
		}
		gcp_credentials?: =~"^ENCRYPTED\\[!?[0-9a-z]*!?\\]$"

		// Google Kubernetes Engine Container definition.
		gke_container?: {
			additional_containers?: [{
				// Container CMD to override.
				command?: matchN(>=1, [string, [string, ...]])
				cpu?: number

				// Map represented as an object.
				env?: {
					{[=~".*"]: string}
					...
				}

				// Map represented as an object.
				environment?: {
					{[=~".*"]: string}
					...
				}

				// Docker Image.
				image!: string, memory?: =~"\\d+(G|Mb)?", name?: string

				// Port exposed by the container.
				port!: matchN(>=1, [number, string])

				// Boolean expression that can use environment variables.
				privileged?: string

				// Container readiness probe command.
				readiness_command?: matchN(>=1, [string, [string, ...]])
				...
			}, ...]

			// Image name.
			builder_image_name?: string

			// Google Cloud project of an image used to build Docker container
			// from Dockerfile.
			builder_image_project?: string

			// GKE cluster name.
			cluster_name?: string, cpu?: number

			// Arguments for Docker build
			docker_arguments?: {
				{[=~".*"]: string}
				...
			}

			// Relative path to Dockerfile.
			dockerfile?: string

			// Docker Image.
			image?: string, memory?: =~"\\d+(G|Mb)?"

			// Kubernetes namespace to schedule CI jobs in.
			namespace?: string

			// Container Platform.
			platform?: "linux" | "windows", privileged?: bool, registry_config?: string, use_in_memory_disk?: bool

			// Google Cloud zone of the cluster.
			zone?: "us-west1-b" | "us-west2-a" | "us-west1-c" | "us-west2-b" | "us-west2-c" | "europe-west1-d" | "europe-west2-c" | "europe-west3-b" | "europe-west4-a" | "europe-west3-c" | "europe-west4-b" | "europe-west1-b" | "europe-west2-a" | "europe-west1-c" | "europe-west2-b" | "europe-west3-a" | "us-west1-a" | "us-central1-a" | "europe-west4-c" | "us-central1-f" | "us-central1-b" | "us-central1-c" | "us-east1-b" | "us-east1-c" | "us-east1-d" | "us-east4-a" | "us-east4-b" | "us-east4-c", ...
		}

		// macOS Virtual Machine definition for Community Cluster.
		macos_instance?: {
			// macOS VM image.
			image?: string, ...
		}
		name?: string

		// ON_FAILURE commands.
		on_failure?: {
			{[=~"^(.*)artifacts$"]: {
				// Content Format.
				format?: string, name?: string

				// Path or pattern of artifacts.
				path?: string, paths?: [string, ...]

				// Content Type.
				type?: string, ...
			}}

			{[=~"^(.*)background_script$"]: matchN(>=1, [string, [string, ...]])}

			{[=~"^(.*)cache$"]: {
				// Script that is used to calculate cache key.
				fingerprint_script?: matchN(>=1, [string, [string, ...]])

				// Path of a folder to cache.
				folder!: string, name?: string

				// In case of a cache miss this script will be executed.
				populate_script?: matchN(>=1, [string, [string, ...]])

				// Boolean expression. A flag to check if contents of folder has
				// changed after a cache hit.
				reupload_on_changes?: string, ...
			}}

			{[=~"^(.*)file$"]: {
				name?: string

				// Destination path.
				path!: string

				// Environment variable name.
				variable_name!: string, ...
			}}

			{[=~"^(.*)script$"]: matchN(>=1, [string, [string, ...]])}
			...
		}

		// ON_SUCCESS commands.
		on_success?: {
			{[=~"^(.*)artifacts$"]: {
				// Content Format.
				format?: string, name?: string

				// Path or pattern of artifacts.
				path?: string, paths?: [string, ...]

				// Content Type.
				type?: string, ...
			}}

			{[=~"^(.*)background_script$"]: matchN(>=1, [string, [string, ...]])}

			{[=~"^(.*)cache$"]: {
				// Script that is used to calculate cache key.
				fingerprint_script?: matchN(>=1, [string, [string, ...]])

				// Path of a folder to cache.
				folder!: string, name?: string

				// In case of a cache miss this script will be executed.
				populate_script?: matchN(>=1, [string, [string, ...]])

				// Boolean expression. A flag to check if contents of folder has
				// changed after a cache hit.
				reupload_on_changes?: string, ...
			}}

			{[=~"^(.*)file$"]: {
				name?: string

				// Destination path.
				path!: string

				// Environment variable name.
				variable_name!: string, ...
			}}

			{[=~"^(.*)script$"]: matchN(>=1, [string, [string, ...]])}
			...
		}

		// Boolean expression that can use environment variables.
		only_if?: string

		// macOS Virtual Machine definition for Community Cluster.
		osx_instance?: {
			// macOS VM image.
			image?: string, ...
		}

		// Persistent Worker definition.
		persistent_worker?: {
			// Persistent Worker isolation.
			isolation?: {
				// Parallels VM isolation.
				parallels?: {
					// Image name.
					image?: string

					// SSH password
					password?: string

					// Image Platform.
					platform?: "darwin" | "linux" | "windows"

					// SSH username
					user?: string, ...
				}
				...
			}

			// Labels for selection.
			labels?: string, ...
		}

		// List of required labels on a PR.
		required_pr_labels?: matchN(>=1, [string, [string, ...]])

		// Boolean expression that can use environment variables.
		skip?: string

		// Boolean expression that can use environment variables.
		skip_notifications?: string

		// Boolean expression that can use environment variables.
		stateful?: string

		// Task timeout in minutes
		timeout_in?: string

		// Trigger type
		trigger_type?: "automatic" | "manual"

		// Boolean expression that can use environment variables.
		use_compute_credits?: string

		// Windows Container definition for Community Cluster.
		windows_container?: {
			cpu?: number

			// Arguments for Docker build
			docker_arguments?: {
				{[=~".*"]: string}
				...
			}

			// Relative path to Dockerfile to build container from.
			dockerfile?: string

			// Docker Image to use.
			image?: string, memory?: =~"\\d+(G|Mb)?"

			// Windows version of container.
			os_version?: "2019" | "1709" | "1803"

			// Boolean expression that can use environment variables.
			use_static_ip?: string, ...
		}

		{[=~"^(.*)artifacts$" & !~"^(alias|allow_failures|always|auto_cancellation|aws_credentials|azure_container_instance|azure_credentials|compute_engine_instance|container|depends_on|ec2_instance|eks_container|env|environment|execution_lock|experimental|freebsd_instance|gce_container|gce_instance|gcp_credentials|gke_container|macos_instance|name|on_failure|on_success|only_if|osx_instance|persistent_worker|required_pr_labels|skip|skip_notifications|stateful|timeout_in|trigger_type|use_compute_credits|windows_container)$"]: {
			// Content Format.
			format?: string, name?: string

			// Path or pattern of artifacts.
			path?: string, paths?: [string, ...]

			// Content Type.
			type?: string, ...
		}}

		{[=~"^(.*)background_script$" & !~"^(alias|allow_failures|always|auto_cancellation|aws_credentials|azure_container_instance|azure_credentials|compute_engine_instance|container|depends_on|ec2_instance|eks_container|env|environment|execution_lock|experimental|freebsd_instance|gce_container|gce_instance|gcp_credentials|gke_container|macos_instance|name|on_failure|on_success|only_if|osx_instance|persistent_worker|required_pr_labels|skip|skip_notifications|stateful|timeout_in|trigger_type|use_compute_credits|windows_container)$"]: matchN(>=1, [string, [string, ...]])}

		{[=~"^(.*)cache$" & !~"^(alias|allow_failures|always|auto_cancellation|aws_credentials|azure_container_instance|azure_credentials|compute_engine_instance|container|depends_on|ec2_instance|eks_container|env|environment|execution_lock|experimental|freebsd_instance|gce_container|gce_instance|gcp_credentials|gke_container|macos_instance|name|on_failure|on_success|only_if|osx_instance|persistent_worker|required_pr_labels|skip|skip_notifications|stateful|timeout_in|trigger_type|use_compute_credits|windows_container)$"]: {
			// Script that is used to calculate cache key.
			fingerprint_script?: matchN(>=1, [string, [string, ...]])

			// Path of a folder to cache.
			folder!: string, name?: string

			// In case of a cache miss this script will be executed.
			populate_script?: matchN(>=1, [string, [string, ...]])

			// Boolean expression. A flag to check if contents of folder has
			// changed after a cache hit.
			reupload_on_changes?: string, ...
		}}

		{[=~"^(.*)file$" & !~"^(alias|allow_failures|always|auto_cancellation|aws_credentials|azure_container_instance|azure_credentials|compute_engine_instance|container|depends_on|ec2_instance|eks_container|env|environment|execution_lock|experimental|freebsd_instance|gce_container|gce_instance|gcp_credentials|gke_container|macos_instance|name|on_failure|on_success|only_if|osx_instance|persistent_worker|required_pr_labels|skip|skip_notifications|stateful|timeout_in|trigger_type|use_compute_credits|windows_container)$"]: {
			name?: string

			// Destination path.
			path!: string

			// Environment variable name.
			variable_name!: string, ...
		}}

		{[=~"^(.*)script$" & !~"^(alias|allow_failures|always|auto_cancellation|aws_credentials|azure_container_instance|azure_credentials|compute_engine_instance|container|depends_on|ec2_instance|eks_container|env|environment|execution_lock|experimental|freebsd_instance|gce_container|gce_instance|gcp_credentials|gke_container|macos_instance|name|on_failure|on_success|only_if|osx_instance|persistent_worker|required_pr_labels|skip|skip_notifications|stateful|timeout_in|trigger_type|use_compute_credits|windows_container)$"]: matchN(>=1, [string, [string, ...]])}
		...
	}}
	...
}

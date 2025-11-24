// Blueprint
package mypackage

#Cloudify: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/cloudify.json")

	// tosca_definitions_version is a top level property of the
	// blueprint which is used to specify the DSL version used. For
	// Cloudify, the versions that are currently defined are
	// cloudify_dsl_1_0, cloudify_dsl_1_1, cloudify_dsl_1_2 and
	// cloudify_dsl_1_3.
	tosca_definitions_version?: "cloudify_dsl_1_0" | "cloudify_dsl_1_1" | "cloudify_dsl_1_2" | "cloudify_dsl_1_3"

	// imports enable the author of a blueprint to reuse blueprint
	// files, or parts of them, and to use predefined types (e.g.
	// from the types.yaml file).
	imports?: [...matchN(>=1, [string, "http://www.getcloudify.org/spec/cloudify/4.5/types.yaml" | "plugin:cloudify-ansible-plugin" | "plugin:cloudify-aws-plugin" | "plugin:cloudify-azure-plugin" | "plugin:cloudify-cloudstack-plugin" | "plugin:cloudify-diamond-plugin" | "plugin:cloudify-fabric-plugin" | "plugin:cloudify-gcp-plugin" | "plugin:cloudify-host-pool-plugin" | "plugin:cloudify-kubernetes-plugin" | "plugin:cloudify-openstack-plugin" | "plugin:cloudify-utilities-plugin" | "plugin:cloudify-vsphere-plugin" | "plugin:cloudify-terraform-plugin" | "plugin:cloudify-helm-plugin"])]
	data_types?: #dataTypes

	// inputs are parameters that are injected into a blueprint when a
	// deployment is created. These parameters can be referenced by
	// using the get_input intrinsic function.
	inputs?: {
		aws_access_key_id?:      #inputProperty
		aws_secret_access_key?:  #inputProperty
		aws_region_name?:        #inputProperty
		aws_account_id?:         #inputProperty
		aws_region_zone1?:       #inputProperty
		aws_region_zone2?:       #inputProperty
		aws_cloudwatch_log_arn?: #inputProperty

		{[=~"" & !~"^(aws_access_key_id|aws_secret_access_key|aws_region_name|aws_account_id|aws_region_zone1|aws_region_zone2|aws_cloudwatch_log_arn)$"]: #inputProperty}
		...
	}
	dsl_definitions?: {
		...
	}
	node_types?:     #nodeTypes
	node_templates?: #nodeTemplates

	#ansiblePlaybookConfig: {
		ansible_playbook_executable_path?: #cloudifyStringOrGetInput
		playbook_source_path?:             #cloudifyStringOrGetInput
		playbook_path?:                    #cloudifyStringOrGetInput
		site_yaml_path?:                   #cloudifyStringOrGetInput

		// A list of string paths blueprint resources that you
		// would like to download to the playbook directory.
		// If you use this variable, you must list all of the paths
		// that you expect to download.
		additional_playbook_files?: [...string]
		sources?: #cloudifyStringOrGetInput

		// Variable values.
		run_data?: {
			...
		}

		// keys that you want us to obscure
		sensitive_keys?: [...string]

		// Command-line options, such as `tags` or `skip_tags`.
		options_config?: {
			...
		}

		// A dictionary of environment variables to set.
		ansible_env_vars?: {
			ANSIBLE_HOST_KEY_CHECKING?:             bool
			ANSIBLE_INVALID_TASK_ATTRIBUTE_FAILED?: bool
			...
		}
		debug_level?:     #cloudifyIntegerOrGetInput
		additional_args?: #cloudifyStringOrGetInput
		start_at_task?:   #cloudifyStringOrGetInput
		scp_extra_args?:  #cloudifyStringOrGetInput
		sftp_extra_args?: #cloudifyStringOrGetInput
		ssh_common_args?: #cloudifyStringOrGetInput
		ssh_extra_args?:  #cloudifyStringOrGetInput
		timeout?:         #cloudifyStringOrGetInput
		save_playbook?:   #cloudifyBooleanOrGetInput
		remerge_sources?: #cloudifyBooleanOrGetInput
		ansible_become?:  #cloudifyBooleanOrGetInput
		...
	}

	#ansiblePlaybookInputs: {
		ansible_playbook_executable_path?: string | {
			...
		}
		playbook_source_path?: string | {
			...
		}
		playbook_path?:    string
		site_yaml_path?:   string
		save_playbook?:    string
		remerge_sources?:  string
		sources?:          string
		run_data?:         string
		sensitive_keys?:   string
		options_config?:   string
		ansible_env_vars?: string
		debug_level?:      string
		additional_args?:  string
		start_at_task?:    string
		scp_extra_args?:   string
		sftp_extra_args?:  string
		ssh_common_args?:  string
		ssh_extra_args?:   string
		timeout?:          string
		...
	}

	#awsClientConfig: {
		aws_access_key_id?:     #cloudifyStringOrGetInput
		aws_secret_access_key?: #cloudifyStringOrGetInput
		region_name?:           #cloudifyStringOrGetInput
		...
	}

	// A dictionary of values to pass to authenticate with the AWS
	// API.
	#awsConnectionConfig: {
		aws_access_key_id?:     #cloudifyStringOrGetInput
		aws_secret_access_key?: #cloudifyStringOrGetInput
		region_name?:           #cloudifyGetStringOrAwsRegion
		...
	}

	#awsRegion: "us-east-1" | "us-east-2" | "us-west-1" | "us-west-2" | "af-south-1" | "ap-east-1" | "ap-south-1" | "ap-southeast-1" | "ap-northeast-2" | "ap-northeast-3" | "ap-northeast-1" | "ap-southeast-2" | "ca-central-1" | "cn-north-1" | "cn-northwest-1" | "eu-central-1" | "eu-west-1" | "eu-west-2" | "eu-south-1" | "eu-west-3" | "eu-north-1" | "me-south-1" | "sa-east-1" | "us-gov-east-1" | "us-gov-west-1"

	// The AWS resource ID of the external resource, if
	// use_external_resource is true. Otherwise it is an empty string.
	#awsResourceId: string

	#cloudifyBooleanOrGetInput: matchN(>=1, [bool, #cloudifyGetIntrinsicFunction])

	// Cloudify agent configuration schema.
	#cloudifyDataTypesAgentConfig: {
		install_method!: #cloudifyStringOrGetInput
		service_name?:   #cloudifyStringOrGetInput
		network?:        #cloudifyStringOrGetInput
		user?:           #cloudifyStringOrGetInput
		key?:            #cloudifyStringOrGetInput
		password?:       #cloudifyStringOrGetInput
		port?:           #cloudifyIntegerOrGetInput

		// Process management specific configuration. (type: dictionary)
		process_management?: {
			...
		}
		min_workers?:        #cloudifyIntegerOrGetInput
		max_workers?:        #cloudifyIntegerOrGetInput
		heartbeat?:          #cloudifyIntegerOrGetInput
		disable_requiretty?: #cloudifyBooleanOrGetInput

		// Optional environment variables that the agent will be started
		// with. (type: dictionary)
		env?: _

		// Optional additional low level configuration details. (type:
		// dictionary)
		extra?: {
			...
		}
		...
	}

	// See https://msdn.microsoft.com/en-us/library/mt163607.aspx
	#cloudifyDatatypesAzureComputeAvailabilitySetConfig: {
		platformUpdateDomainCount?: #cloudifyIntegerOrGetInput
		platformFaultDomainCount?:  #cloudifyIntegerOrGetInput

		// dict to represent sku [for now we only provide name]
		sku?: {
			...
		}
		...
	}

	// See
	// https://docs.microsoft.com/en-us/rest/api/aks/managedclusters
	#cloudifyDatatypesAzureComputeManagedClusterConfig: {
		location?: #cloudifyStringOrGetInput

		// A dict containing resource tags
		tags?: {
			...
		}
		kubernetes_version?: #cloudifyStringOrGetInput
		dns_prefix?:         #cloudifyStringOrGetInput

		// An array to pass an array of dict for agent profile
		agent_pool_profiles?: [...matchN(>=1, [string, {
			name?: {
				...
			}
			count?:  number
			vmSize?: string
			osType?: string
			availabilityZones?: [...string]
			enableNodePublicIP?: bool
			...
		}])]

		// A dict to define linux profile with user name and public keys
		linux_profile?: {
			...
		}

		// A dict to define network profile loadbalancer,outbound,IPs
		network_profile?: {
			...
		}

		// A dict to define windows profile with user name and password
		windows_profile?: {
			...
		}

		// A dict to define service service_principal_profile [client_id,
		// secret]
		service_principal_profile?: {
			...
		}

		// A dict to define addons to the managed cluster
		addon_profiles?: {
			...
		}
		enable_rbac?: #cloudifyBooleanOrGetInput
		...
	}

	// https://msdn.microsoft.com/en-us/library/azure/mt163591.aspx
	#cloudifyDatatypesAzureComputeVirtualMachineConfig: {
		hardwareProfile?: #cloudifyStringOrGetInput
		storageProfile?:  #cloudifyStringOrGetInput
		osProfile?: {
			...
		}
		spot_instance?: #cloudifyDatatypesAzureComputeVirtualMachineSpotConfig
		...
	}

	// check the parameters from this link :
	// https://www.shorturl.at/wHTU2
	#cloudifyDatatypesAzureComputeVirtualMachineSpotConfig: {
		is_spot_instance?: #cloudifyBooleanOrGetInput
		priority?:         #cloudifyStringOrGetInput
		eviction_policy?:  #cloudifyStringOrGetInput
		billing_profile?: {
			...
		}
		...
	}

	#cloudifyDatatypesAzureConfig: {
		endpoints_active_directory?: #cloudifyStringOrGetInput
		endpoints_resource_manager?: #cloudifyStringOrGetInput
		endpoint_resource?:          #cloudifyStringOrGetInput
		endpoint_verify?:            #cloudifyBooleanOrGetInput
		subscription_id?:            #cloudifyStringOrGetInput
		tenant_id?:                  #cloudifyStringOrGetInput
		client_id?:                  #cloudifyStringOrGetInput
		client_secret?:              #cloudifyStringOrGetInput
		scale_name_separator?:       #cloudifyStringOrGetInput
		scale_name_suffix_chars?:    #cloudifyStringOrGetInput
		certificate?:                #cloudifyStringOrGetInput
		thumbprint?:                 #cloudifyStringOrGetInput
		cloud_environment?:          #cloudifyStringOrGetInput
		...
	}

	#cloudifyDatatypesAzureNetworkIPConfigurationConfig: {
		privateIPAddress?:          #cloudifyStringOrGetInput
		privateIPAllocationMethod!: #cloudifyStringOrGetInput
		...
	}

	// See https://msdn.microsoft.com/en-us/library/mt163574.aspx
	#cloudifyDatatypesAzureNetworkLoadBalancerConfig: {
		frontendIPConfigurations?: [...string]
		backendAddressPools?: [...string]
		loadBalancingRules?: [...string]
		probes?: [...string]
		inboundNatRules?: [...string]
		...
	}

	// See https://msdn.microsoft.com/en-us/library/mt163574.aspx
	#cloudifyDatatypesAzureNetworkLoadBalancerIncomingNATRuleConfig: {
		protocol!:     #cloudifyStringOrGetInput
		frontendPort!: #cloudifyIntegerOrGetInput
		backendPort!:  #cloudifyIntegerOrGetInput
		...
	}

	// See https://msdn.microsoft.com/en-us/library/mt163574.aspx
	#cloudifyDatatypesAzureNetworkLoadBalancerProbeConfig: {
		protocol?:          #cloudifyStringOrGetInput
		port!:              #cloudifyIntegerOrGetInput
		requestPath?:       #cloudifyStringOrGetInput
		intervalInSeconds?: #cloudifyIntegerOrGetInput
		numberOfProbes?:    #cloudifyIntegerOrGetInput
		...
	}

	// See https://msdn.microsoft.com/en-us/library/mt163574.aspx
	#cloudifyDatatypesAzureNetworkLoadBalancerRuleConfig: {
		protocol!:             #cloudifyStringOrGetInput
		frontendPort!:         #cloudifyIntegerOrGetInput
		backendPort!:          #cloudifyIntegerOrGetInput
		enableFloatingIP?:     #cloudifyBooleanOrGetInput
		idleTimeoutInMinutes?: #cloudifyIntegerOrGetInput
		loadDistribution?:     #cloudifyStringOrGetInput
		...
	}

	// See https://msdn.microsoft.com/en-us/library/mt163668.aspx
	#cloudifyDatatypesAzureNetworkNetworkInterfaceCardConfig: {
		networkSecurityGroups?: [...string]
		ipConfigurations?: [...string]
		dnsSettings?: [...string]
		...
	}

	// See https://msdn.microsoft.com/en-us/library/mt163656.aspx
	#cloudifyDatatypesAzureNetworkNetworkSecurityGroupConfig: {
		securityRules?: matchN(>=1, [{
			...
		}, [...{
			...
		}]])
		...
	}

	// See https://msdn.microsoft.com/en-us/library/mt163645.aspx
	#cloudifyDatatypesAzureNetworkNetworkSecurityRuleConfig: {
		description?:              #cloudifyStringOrGetInput
		protocol!:                 #cloudifyStringOrGetInput
		sourcePortRange?:          #cloudifyStringOrGetInput
		destinationPortRange?:     #cloudifyStringOrGetInput
		sourceAddressPrefix!:      #cloudifyStringOrGetInput
		destinationAddressPrefix!: #cloudifyStringOrGetInput
		access!:                   #cloudifyStringOrGetInput
		priority!:                 #cloudifyIntegerOrGetInput
		direction!:                #cloudifyStringOrGetInput
		...
	}

	// See https://msdn.microsoft.com/en-us/library/mt163590.aspx
	#cloudifyDatatypesAzureNetworkPublicIPAddressConfig: {
		publicIPAllocationMethod!: #cloudifyStringOrGetInput
		idleTimeoutInMinutes?:     #cloudifyIntegerOrGetInput
		domainNameLabel?:          #cloudifyStringOrGetInput
		reverseFqdn?:              #cloudifyStringOrGetInput
		...
	}

	// See https://msdn.microsoft.com/en-us/library/mt459110.aspx
	#cloudifyDatatypesAzureNetworkRouteConfig: {
		addressPrefix!: string | {
			...
		}
		nextHopType!:      string
		nextHopIpAddress?: string
		...
	}

	// See https://msdn.microsoft.com/en-us/library/mt502548.aspx
	#cloudifyDatatypesAzureNetworkRouteTableConfig: {
		routes?: #cloudifyStringOrGetInput
		...
	}

	// See https://msdn.microsoft.com/en-us/library/mt163621.aspx
	#cloudifyDatatypesAzureNetworkSubnetConfig: {
		addressPrefix?:        #cloudifyStringOrGetInput
		networkSecurityGroup?: #cloudifyIntegerOrGetInput
		routeTable?:           #cloudifyIntegerOrGetInput
		...
	}

	// See https://msdn.microsoft.com/en-us/library/mt163661.aspx
	#cloudifyDatatypesAzureNetworkVirtualNetworkConfig: {
		addressSpace!: {
			...
		}
		dhcpOptions?: {
			...
		}
		subnets?: {
			...
		}
		...
	}

	#cloudifyDatatypesAzureStorageDataDiskConfig: {
		container_name?: #cloudifyStringOrGetInput
		size!:           #cloudifyIntegerOrGetInput
		force_delete?:   #cloudifyBooleanOrGetInput
		...
	}

	#cloudifyDatatypesAzureStorageFileShareConfig: {
		// Metadata (dict) for the File Share
		metadata?: {
			...
		}
		quota?:         #cloudifyIntegerOrGetInput
		fail_on_exist?: #cloudifyBooleanOrGetInput
		...
	}

	// See https://msdn.microsoft.com/en-us/library/mt163564.aspx
	#cloudifyDatatypesAzureStorageStorageAccountConfig: {
		accountType?: #cloudifyStringOrGetInput
		networkAcls?: {
			...
		}
		supportsHttpsTrafficOnly?: {
			...
		}
		encryption?: {
			...
		}
		keySource?: {
			...
		}
		...
	}

	#cloudifyDatatypesBlueprint: {
		external_resource?: #cloudifyBooleanOrGetInput

		// This is the blueprint that the deployment node is a proxy to.
		id?:                _
		main_file_name?:    #cloudifyStringOrGetInput
		blueprint_archive?: #cloudifyStringOrGetInput
		...
	}

	#cloudifyDatatypesDeployment: {
		external_resource?: #cloudifyBooleanOrGetInput
		id?:                #cloudifyStringOrGetInput

		// The inputs to the deployment.
		inputs?: {
			...
		}

		// A dictionary of "{ key: value, key: value }".
		// Get "key" the deployment.
		// Set "value" runtime property to the value of the output.
		outputs?: {
			...
		}
		all_outputs?: #cloudifyBooleanOrGetInput

		// Logs redirect settings, by default {redirect: true}
		logs?: {
			...
		}
		...
	}

	#cloudifyDatatypesDeploymentProxy: {
		blueprint!:  #cloudifyDatatypesBlueprint
		deployment!: #cloudifyDatatypesDeployment

		// Optional params for executions
		executions_start_args?: {
			...
		}
		reexecute?: #cloudifyBooleanOrGetInput
		...
	}

	#cloudifyDatatypesFile: {
		resource_path!: #cloudifyStringOrGetInput
		file_path!:     #cloudifyStringOrGetInput
		owner!:         #cloudifyStringOrGetInput
		mode!:          #cloudifyIntegerOrGetInput

		// Variables to render Jinja templates.
		template_variables?: {
			...
		}
		use_sudo?:      #cloudifyBooleanOrGetInput
		allow_failure?: #cloudifyBooleanOrGetInput
		...
	}

	#cloudifyDatatypesFtpAuth: {
		user?:        #cloudifyStringOrGetInput
		password?:    #cloudifyStringOrGetInput
		ip?:          #cloudifyStringOrGetInput
		port?:        #cloudifyIntegerOrGetInput
		ignore_host?: #cloudifyBooleanOrGetInput
		tls?:         #cloudifyBooleanOrGetInput
		...
	}

	#cloudifyDatatypesHelmApiOptions: {
		host?:    #cloudifyStringOrGetInput
		api_key?: #cloudifyStringOrGetInput
		...
	}

	// Type representing all authentication variants.
	// for different Kubernetes cloud providers.
	// Each property represents separate supported variant of
	// authentication.
	// You should choose one variant and fill in only on property.
	#cloudifyDatatypesHelmAuthenticationVariant: {
		gcp_service_account?: #cloudifyStringOrGetInput
		...
	}

	// Configuration properties for Helm to interact with kubernetes
	// cluster.
	// If kube_config file not provided then kube_token and
	// kube_api_server should provided.
	#cloudifyDatatypesHelmClientConfig: {
		configuration?:  #cloudifyDatatypesHelmConfigurationVariant
		authentication?: #cloudifyDatatypesHelmAuthenticationVariant
		...
	}

	#cloudifyDatatypesHelmConfig: {
		executable_path?: #cloudifyStringOrGetInput
		...
	}

	// Type representing all Kubernetes API configuration variants.
	// Each property represents separate supported variant of
	// configuration. For now, until Helm support "--insecure" one of
	// "blueprint_file_name",
	// "manager_file_path" and "file_content" must be used.
	// "api_key" inputs will override kubeconfig data.
	#cloudifyDatatypesHelmConfigurationVariant: {
		blueprint_file_name?: #cloudifyStringOrGetInput
		manager_file_path?:   #cloudifyStringOrGetInput
		file_content?:        #cloudifyStringOrGetInput
		api_options?:         #cloudifyDatatypesHelmApiOptions
		...
	}

	// configuration properties for release node type.
	#cloudifyDatatypesHelmReleaseConfig: {
		name!:        #cloudifyStringOrGetInput
		chart!:       #cloudifyStringOrGetInput
		values_file?: #cloudifyStringOrGetInput
		set_values?:  #cloudifyDatatypesHelmSetFlagsList
		flags?:       #cloudifyDatatypesHelmSetFlagsList
		...
	}

	// configuration properties for repo node type.
	#cloudifyDatatypesHelmRepoConfig: {
		name!:     #cloudifyStringOrGetInput
		repo_url!: #cloudifyStringOrGetInput
		flags?:    #cloudifyDatatypesHelmSetFlagsList
		...
	}

	#cloudifyDatatypesHelmSetFlagsList: [...{
		name?:  string
		value?: _
		...
	}]

	#cloudifyDatatypesKey: {
		private_key_path?: #cloudifyStringOrGetInput
		public_key_path?:  #cloudifyStringOrGetInput
		key_name?:         #cloudifyStringOrGetInput
		algorithm?:        #cloudifyStringOrGetInput
		bits?:             #cloudifyIntegerOrGetInput
		comment?:          #cloudifyStringOrGetInput
		passphrase?:       #cloudifyStringOrGetInput
		openssh_format?:   #cloudifyBooleanOrGetInput

		// Unvalidated parameters.
		unvalidated?: _
		...
	}

	#cloudifyDatatypesNode: {
		id?: #cloudifyStringOrGetInput
		...
	}

	#cloudifyDatatypesNodeInstance: {
		node?: #cloudifyDatatypesNode
		id?:   #cloudifyStringOrGetInput
		...
	}

	#cloudifyDatatypesNodeInstanceProxy: {
		blueprint!:  #cloudifyDatatypesBlueprint
		deployment!: #cloudifyDatatypesDeployment

		// Optional params for executions
		executions_start_args?: {
			...
		}
		reexecute?:     #cloudifyBooleanOrGetInput
		node_instance?: #cloudifyDatatypesNodeInstance
		...
	}

	#cloudifyDatatypesTerminalAuth: {
		user?:        #cloudifyStringOrGetInput
		password?:    #cloudifyStringOrGetInput
		ip?:          #cloudifyStringOrGetInput
		key_content?: #cloudifyStringOrGetInput
		port?:        #cloudifyIntegerOrGetInput
		store_logs?:  #cloudifyBooleanOrGetInput

		// optional, list of prompts accepted from device, default is
		// "#/$"
		promt_check?: [...string]

		// optional, list of possible warnings without new line
		warnings?: [...string]

		// optional, list of possible errors without new line
		errors?: [...string]

		// optional, list of possible criticals without new line
		criticals?: [...string]
		exit_command?: #cloudifyStringOrGetInput
		smart_device?: #cloudifyBooleanOrGetInput
		...
	}

	#cloudifyGetAttribute: {
		get_attribute?: matchN(>=1, [string, [...string]])
		...
	}

	#cloudifyGetInput: {
		get_input?: matchN(>=1, [string, [...string]])
		...
	}

	#cloudifyGetIntrinsicFunction: matchN(>=1, [#cloudifyGetInput, #cloudifyGetSecret, #cloudifyGetAttribute, #cloudifyGetProperty])

	#cloudifyGetProperty: {
		get_property?: matchN(>=1, [string, [...string]])
		...
	}

	#cloudifyGetSecret: {
		get_secret?: matchN(>=1, [string, [...string]])
		...
	}

	// The server region name, such as us-east-1.
	// (Not us-east-1b, which is an availability zone, or
	// US East, which is a Region.)
	// US East (N. Virginia) - us-east-1
	// US East (Ohio) - us-east-2
	// US West (N. California) - us-west-1
	// US West (Oregon) - us-west-2
	// Africa (Cape Town) - af-south-1
	// Asia Pacific (Hong Kong) - ap-east-1
	// Asia Pacific (Mumbai) - ap-south-1
	// Asia Pacific (Seoul) - ap-northeast-2
	// Asia Pacific (Osaka-Local) - ap-northeast-3
	// Asia Pacific (Singapore) - ap-southeast-1
	// Asia Pacific (Sydney) - ap-southeast-2
	// Asia Pacific (Tokyo) - ap-northeast-1
	// Canada (Central) - ca-central-1
	// China (Beijing) - cn-north-1
	// China (Ningxia) - cn-northwest-1
	// Europe (Frankfurt) - eu-central-1
	// Europe (Ireland) - eu-west-1
	// Europe (London) - eu-west-2
	// Europe (Milan) - eu-south-1
	// Europe (Paris) - eu-west-3
	// Europe (Stockholm) - eu-north-1
	// Middle East (Bahrain) - me-south-1
	// South America (São Paulo) - sa-east-1
	// AWS GovCloud (US-East) - us-gov-east-1
	// AWS GovCloud (US) - us-gov-west-1
	#cloudifyGetStringOrAwsRegion: matchN(>=1, [#awsRegion, #cloudifyGetInput])

	#cloudifyIntegerOrGetInput: matchN(>=1, [int, #cloudifyGetIntrinsicFunction])

	#cloudifyStringOrGetInput: matchN(>=1, [string, #cloudifyGetIntrinsicFunction])

	#dataType: close({
		// Description for the data type.
		description?: string

		// Dictionary of the data type properties.
		properties?: {
			...
		}

		// Parent data type.
		derived_from?: string
	})

	// To use data_types, the definitions version must be
	// cloudify_dsl_1_2 or higher.
	#dataTypes: {
		{[=~""]: #dataType}
		...
	}

	#dockerClientConfig: {
		docker_host?:      #cloudifyStringOrGetInput
		docker_rest_port?: #cloudifyIntegerOrGetInput
		...
	}

	// Docker Installation type
	#dockerInstallationConfig: {
		install_url?:    #cloudifyStringOrGetInput
		install_script?: #cloudifyStringOrGetInput
		...
	}

	// Docker Machine IP,User,Private_key
	#dockerMachine: {
		docker_ip?:        #cloudifyStringOrGetInput
		docker_user?:      #cloudifyStringOrGetInput
		docker_key?:       #cloudifyStringOrGetInput
		container_volume?: #cloudifyStringOrGetInput
		...
	}

	#gcpExternalResource: {
		// Indicate whether the resource exists or if Cloudify should
		// create the resource,
		// true if you are bringing an existing resource, false if you
		// want cloudify to create it.
		use_external_resource?: bool
		...
	}

	#gcpResourceId: {
		// The GCP resource ID of the external resource, if
		// use_external_resource is true. Otherwise it is an empty string.
		resource_id?: string
		...
	}

	// inputs are parameters that are injected into a blueprint when a
	// deployment is created. These parameters can be referenced by
	// using the get_input intrinsic function.
	#inputProperty: close({
		// An optional description for the input.
		description?: string

		// The required data type of the input. Not specifying a data type
		// means the type can be anything, including a list, an array or
		// a dictionary. Valid types: string, integer, float, boolean,
		// list, dict, regex or a custom data type.
		type?: matchN(>=1, [string, "string" | "integer" | "float" | "boolean" | "list" | "dict" | "regex"])

		// An optional default value for the input.
		default?:     _
		constraints?: #inputPropertyConstraints

		// a boolean value to indicate whether the input is required must
		// be passed or not.
		required?: bool
	})

	// The constraints the input value must comply with. Read more
	// details about the format and usage of the constraints in the
	// Constraints section below.
	#inputPropertyConstraints: matchN(>=1, [{
		equal?:            bool | int | string
		greater_than?:     bool | int | string
		greater_or_equal?: bool | int | string
		less_than?:        bool | int | string
		less_or_equal?:    bool | int | string
		...
	}, _])

	// Type defining common base structure for any Kubernetes resource
	// It is some kind of wrapper for native Kubernetes YAML
	// definition
	#kubernetesTypesAbstractResource: {
		apiVersion?: #cloudifyStringOrGetInput
		kind!:       #cloudifyStringOrGetInput
		metadata?: {
			...
		}
		...
	}

	// Type containing python Kubernetes API objects and methods
	// definitions for all supported operations
	#kubernetesTypesApiMapping: {
		create?: #kubernetesTypesApiMappingEntry
		read?:   #kubernetesTypesApiMappingEntry
		update?: #kubernetesTypesApiMappingEntry
		delete?: #kubernetesTypesApiMappingEntry
		...
	}

	// Type defining python Kubernetes API objects and methods
	// definitions for particular operation
	#kubernetesTypesApiMappingEntry: {
		api!:     #cloudifyStringOrGetInput
		method!:  #cloudifyStringOrGetInput
		payload?: #cloudifyStringOrGetInput
		...
	}

	// Type representing all authentication variants
	// for different Kubernetes cloud providers.
	// Each property represents separate supported variant of
	// authentication.
	// You should choose one variant and fill in only on property.
	#kubernetesTypesAuthenticationVariant: {
		gcp_service_account?: #cloudifyStringOrGetInput
		...
	}

	// Configuration properties of kubernetes API and
	// authentication properties of Kubernetes Cloud providers.
	#kubernetesTypesClientConfig: {
		configuration?:  #kubernetesTypesConfigurationVariant
		authentication?: #kubernetesTypesAuthenticationVariant
		...
	}

	// Type defining single Kubernetes resource e.g. ClusterRole, ...
	// It is some kind of wrapper for native Kubernetes YAML
	// definition
	#kubernetesTypesClusterRoleDefinitio: #kubernetesTypesAbstractResource & {
		...
	}

	// Type defining Kubernetes resource for storing data.
	// It is some kind of wrapper for native Kubernetes YAML
	// definition
	#kubernetesTypesConfigClassResourceDefinition: matchN(2, [#kubernetesTypesResourceDefinition & {
		...
	}, {
		// Contains data to store in ConfigMap, Secret..
		data?: {
			...
		}
		...
	}])

	// Type representing all Kubernetes API configuration variants.
	// Each property represents separate supported variant of
	// configuration.
	// You should choose one variant and fill in only on property.
	#kubernetesTypesConfigurationVariant: {
		blueprint_file_name?: #cloudifyStringOrGetInput
		manager_file_path?:   #cloudifyStringOrGetInput
		file_content?:        #cloudifyStringOrGetInput

		// Set of basic properties describing Kubernetes API access
		api_options?: {
			host?:        #cloudifyStringOrGetInput
			ssl_ca_cert?: #cloudifyStringOrGetInput
			cert_file?:   #cloudifyStringOrGetInput
			key_file?:    #cloudifyStringOrGetInput
			verify_ssl?:  #cloudifyBooleanOrGetInput
			api_key?:     #cloudifyStringOrGetInput
			debug?:       #cloudifyBooleanOrGetInput
			...
		}
		...
	}

	#kubernetesTypesFileResource: {
		resource_path?: #cloudifyStringOrGetInput
		target_path?:   #cloudifyStringOrGetInput
		template_variables?: {
			...
		}
		...
	}

	// Type defining single Kubernetes resource e.g. Pod, Service, ...
	// It is some kind of wrapper for native Kubernetes YAML
	// definition
	#kubernetesTypesResourceDefinition: matchN(2, [#kubernetesTypesAbstractResource & {
		...
	}, {
		// Kubernetes resource object specification
		spec?: {
			...
		}
		...
	}])

	// Type defining single Kubernetes resource e.g. Pod, Service, ...
	// It is some kind of wrapper for native Kubernetes YAML
	// definition
	#kubernetesTypesRoleBindingDefinitio: matchN(2, [#kubernetesTypesAbstractResource & {
		...
	}, {
		// RoleRef can only reference a ClusterRole in the global
		// namespace.
		// If the RoleRef cannot be resolved, the Authorizer must return
		// an error.
		roleRef?: {
			...
		}

		// Subjects holds references to the objects the role applies to.
		subjects?: [...#cloudifyStringOrGetInput]
		...
	}])

	// Type defining single Kubernetes resource e.g. Role, ...
	// It is some kind of wrapper for native Kubernetes YAML
	// definition
	#kubernetesTypesRoleDefinitio: matchN(2, [#kubernetesTypesAbstractResource & {
		...
	}, {
		// Rules holds all the PolicyRules for this Role.
		rules?: [...#cloudifyStringOrGetInput]
		...
	}])

	// Secret holds secret data of a certain type.
	// The total bytes of the values in the Data field must be less
	// than MaxSecretSize bytes
	#kubernetesTypesSecretDefinition: matchN(2, [#kubernetesTypesAbstractResource & {
		...
	}, {
		type?: #cloudifyStringOrGetInput

		// Data contains the secret data.
		data?: {
			...
		}

		// stringData allows specifying non-binary secret data in string
		// form.
		// It is provided as a write-only convenience method.
		// All keys and values are merged into the data field on write,
		// overwriting any existing values. It is never output when
		// reading from the API..
		stringData?: {
			...
		}
		...
	}])

	// ServiceAccount binds together: a name, understood by users,
	// and perhaps by peripheral systems, for an identity a principal
	// that can be authenticated and authorized * a set of secrets
	#kubernetesTypesServiceAccountDefinition: matchN(2, [#kubernetesTypesAbstractResource & {
		...
	}, {
		automountServiceAccountToken?: #cloudifyBooleanOrGetInput

		// ImagePullSecrets is a list of references to secrets in the same
		// namespace to use for pulling any images
		// in pods that reference this ServiceAccount. ImagePullSecrets
		// are distinct
		// from Secrets because Secrets can be mounted in the pod,
		// but ImagePullSecrets are only accessed by the kubelet
		imagePullSecrets?: [...#cloudifyStringOrGetInput]

		// Secrets is the list of secrets allowed to be used by pods
		// running using this ServiceAccount.
		secrets?: [...#cloudifyStringOrGetInput]
		...
	}])

	// Type defining single Kubernetes resource e.g. StorageClass
	// It is some kind of wrapper for native Kubernetes YAML
	// definition
	#kubernetesTypesStorageClassResourceDefinition: matchN(2, [#kubernetesTypesAbstractResource & {
		...
	}, {
		// Additional parameters for object creation
		parameters?: {
			...
		}

		// Class provisioner for object creation
		provisioner?: {
			...
		}
		...
	}])

	#nodeTemplate: matchN(125, [matchIf({
		type?: "cloudify.nodes.aws.ec2.Vpc"
		...
	}, {
		properties?: #nodeTypeAWSEC2VPC
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.aws.ec2.InternetGateway"
		...
	}, {
		properties?: #nodeTypeAWSInternetGateway
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.aws.ec2.Subnet"
		...
	}, {
		properties?: #nodeTypeAWSEC2Subnet
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.aws.ec2.RouteTable"
		...
	}, {
		properties?: #nodeTypeAWSEC2RouteTable
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.aws.ec2.Route"
		...
	}, {
		properties?: #nodeTypeAWSEC2Route
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.aws.ec2.ElasticIP"
		...
	}, {
		properties?: #nodeTypeAWSEC2ElasticIP
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.aws.ec2.NATGateway"
		...
	}, {
		properties?: #nodeTypeAWSEC2NATGateway
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.aws.ec2.SecurityGroup"
		...
	}, {
		properties?: #nodeTypeAWSEC2SecurityGroup
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.aws.ec2.SecurityGroupRuleIngress"
		...
	}, {
		properties?: #nodeTypeAWSEC2SecurityGroupRuleIngress
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.aws.ec2.Interface"
		...
	}, {
		properties?: #nodeTypeAWSEC2Interface
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.aws.ec2.Image"
		...
	}, {
		properties?: #nodeTypeAWSEC2Image
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.aws.ec2.Instances"
		...
	}, {
		properties?: #nodeTypeAWSEC2Instances
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.aws.ec2.EBSVolume"
		...
	}, {
		properties?: #nodeTypeAWSEC2EBSVolume
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.aws.ec2.EBSAttachment"
		...
	}, {
		properties?: #nodeTypeAWSEC2EBSAttachment
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.docker.images"
		...
	}, {
		properties?: #nodeTypeDockerImagesProperties
		interfaces?: #nodeTypeDockerImagesInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.docker.containers"
		...
	}, {
		properties?: #nodeTypeDockerContainersProperties
		interfaces?: #nodeTypeDockerContainersInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.docker.host"
		...
	}, {
		properties?: #nodeTypeDockerHostProperties
		interfaces?: #nodeTypeDockerHostInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.docker.host_details"
		...
	}, {
		properties?: #nodeTypeDockerHostDetailsProperties
		interfaces?: #nodeTypeDockerHostDetailsInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.docker.image"
		...
	}, {
		properties?: #nodeTypeDockerImageProperties
		interfaces?: #nodeTypeDockerImageInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.docker.container"
		...
	}, {
		properties?: #nodeTypeDockerContainerProperties
		interfaces?: #nodeTypeDockerContainerInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.docker.container_files"
		...
	}, {
		properties?: #nodeTypeDockerContainerFilesProperties
		interfaces?: #nodeTypeDockerContainerFilesInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.docker.ansible_playbook"
		...
	}, {
		properties?: #nodeTypeDockerAnsiblePlaybookProperties
		interfaces?: #nodeTypeDockerAnsiblePlaybookInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.docker.terraform_module"
		...
	}, {
		properties?: #nodeTypeDockerTerraformModuleProperties
		interfaces?: #nodeTypeDockerTerraformModuleInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.nodes.Master"
		...
	}, {
		properties?: #nodeTypeKubernetesNodesMasterProperties
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.ResourceBase"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesResourceBase
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.ResourceWithValidateStatus"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesResourceWithValidateStatus
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.BlueprintDefinedResource"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesBlueprintDefinedResource
		interfaces?: #nodeTypeKubernetesResourcesBlueprintDefinedResourceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.ClusterRoleBinding"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesClusterRoleBindingProperties
		interfaces?: #nodeTypeKubernetesResourcesBlueprintDefinedResourceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.RoleBinding"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesRoleBinding
		interfaces?: #nodeTypeKubernetesResourcesBlueprintDefinedResourceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.Role"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesRoleProperties
		interfaces?: #nodeTypeKubernetesResourcesBlueprintDefinedResourceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.ClusterRole"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesClusterRoleProperties
		interfaces?: #nodeTypeKubernetesResourcesBlueprintDefinedResourceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.Secret"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesSecretProperties
		interfaces?: #nodeTypeKubernetesResourcesBlueprintDefinedResourceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.ServiceAccount"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesServiceAccountProperties
		interfaces?: #nodeTypeKubernetesResourcesBlueprintDefinedResourceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.Deployment"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesDeploymentProperties
		interfaces?: #nodeTypeKubernetesResourcesBlueprintDefinedResourceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.Node"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesNodeProperties
		interfaces?: #nodeTypeKubernetesResourcesBlueprintDefinedResourceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.Namespace"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesNamespaceProperties
		interfaces?: #nodeTypeKubernetesResourcesBlueprintDefinedResourceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.Pod"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesPodProperties
		interfaces?: #nodeTypeKubernetesResourcesBlueprintDefinedResourceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.ReplicaSet"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesReplicaSetProperties
		interfaces?: #nodeTypeKubernetesResourcesBlueprintDefinedResourceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.ReplicationController"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesReplicationControllerProperties
		interfaces?: #nodeTypeKubernetesResourcesBlueprintDefinedResourceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.DaemonSet"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesDaemonSetProperties
		interfaces?: #nodeTypeKubernetesResourcesBlueprintDefinedResourceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.CustomResourceDefinition"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesCustomResourceDefinitionProperties
		interfaces?: #nodeTypeKubernetesResourcesBlueprintDefinedResourceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.Service"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesServiceProperties
		interfaces?: #nodeTypeKubernetesResourcesBlueprintDefinedResourceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.PersistentVolume"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesPersistentVolumeProperties
		interfaces?: #nodeTypeKubernetesResourcesBlueprintDefinedResourceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.ConfigMap"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesConfigMapProperties
		interfaces?: #nodeTypeKubernetesResourcesBlueprintDefinedResourceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.StorageClass"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesStorageClassProperties
		interfaces?: #nodeTypeKubernetesResourcesBlueprintDefinedResourceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.StatefulSet"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesStatefulSetProperties
		interfaces?: #nodeTypeKubernetesResourcesBlueprintDefinedResourceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.PodSecurityPolicy"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesPodSecurityPolicyProperties
		interfaces?: #nodeTypeKubernetesResourcesBlueprintDefinedResourceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.NetworkPolicy"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesNetworkPolicyProperties
		interfaces?: #nodeTypeKubernetesResourcesBlueprintDefinedResourceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.Ingress"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesIngressProperties
		interfaces?: #nodeTypeKubernetesResourcesBlueprintDefinedResourceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.PersistentVolumeClaim"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesPersistentVolumeClaimProperties
		interfaces?: #nodeTypeKubernetesResourcesBlueprintDefinedResourceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.CustomBlueprintDefinedResource"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesCustomBlueprintDefinedResourceProperties
		interfaces?: #nodeTypeKubernetesResourcesCustomBlueprintDefinedResourceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.CustomBlueprintDefinedResource"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesCustomBlueprintDefinedResourceProperties
		interfaces?: #nodeTypeKubernetesResourcesCustomBlueprintDefinedResourceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.FileDefinedResource"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesFileDefinedResourceProperties
		interfaces?: #nodeTypeKubernetesResourcesFileDefinedResourceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.kubernetes.resources.MultipleFileDefinedResources"
		...
	}, {
		properties?: #nodeTypeKubernetesResourcesMultipleFileDefinedResourcesProperties
		interfaces?: #nodeTypeKubernetesResourcesMultipleFileDefinedResourcesInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.terraform"
		...
	}, {
		properties?: #nodeTypeTerraformProperties
		interfaces?: #nodeTypeTerraformInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.terraform.Module"
		...
	}, {
		properties?: #nodeTypeTerraformModuleProperties
		interfaces?: #nodeTypeTerraformModuleInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.terraform.Module"
		...
	}, {
		properties?: #nodeTypeTerraformModuleProperties
		interfaces?: #nodeTypeTerraformModuleInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.ansible.Executor"
		...
	}, {
		properties?: #nodeTypeAnsibleExecutorProperties
		interfaces?: #nodeTypeAnsibleExecutorInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.openstack.NetworkBase"
		...
	}, {
		properties?: #nodeTypeOpenstackNetworkBaseProperties
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.openstack.Network"
		...
	}, {
		properties?: #nodeTypeOpenstackNetworkProperties
		interfaces?: #nodeTypeOpenstackNetworkInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.openstack.Subnet"
		...
	}, {
		properties?: #nodeTypeOpenstackSubnetProperties
		interfaces?: #nodeTypeOpenstackSubnetInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.openstack.Port"
		...
	}, {
		properties?: #nodeTypeOpenstackPortProperties
		interfaces?: #nodeTypeOpenstackPortInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.openstack.Router"
		...
	}, {
		properties?: #nodeTypeOpenstackRouterProperties
		interfaces?: #nodeTypeOpenstackRouterInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.openstack.FloatingIP"
		...
	}, {
		properties?: #nodeTypeOpenstackFloatingIPProperties
		interfaces?: #nodeTypeOpenstackFloatingIPInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.openstack.SecurityGroup"
		...
	}, {
		properties?: #nodeTypeOpenstackSecurityGroupProperties
		interfaces?: #nodeTypeOpenstackSecurityGroupInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.openstack.SecurityGroupRule"
		...
	}, {
		properties?: #nodeTypeOpenstackSecurityGroupRuleProperties
		interfaces?: #nodeTypeOpenstackSecurityGroupRuleInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.openstack.RBACPolicy"
		...
	}, {
		properties?: #nodeTypeOpenstackRBACPolicyProperties
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.openstack.Server"
		...
	}, {
		properties?: #nodeTypeOpenstackServerProperties
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.openstack.WindowsServer"
		...
	}, {
		properties?: #nodeTypeOpenstackWindowsServerProperties
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.openstack.KeyPair"
		...
	}, {
		properties?: #nodeTypeOpenstackKeyPairProperties
		interfaces?: #nodeTypeOpenstackKeyPairInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.openstack.HostAggregate"
		...
	}, {
		properties?: #nodeTypeOpenstackHostAggregateProperties
		interfaces?: #nodeTypeOpenstackHostAggregateInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.openstack.Image"
		...
	}, {
		properties?: #nodeTypeOpenstackImageProperties
		interfaces?: #nodeTypeOpenstackImageInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.openstack.Flavor"
		...
	}, {
		properties?: #nodeTypeOpenstackFlavorProperties
		interfaces?: #nodeTypeOpenstackFlavorInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.openstack.User"
		...
	}, {
		properties?: #nodeTypeOpenstackUserProperties
		interfaces?: #nodeTypeOpenstackUserInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.openstack.Group"
		...
	}, {
		properties?: #nodeTypeOpenstackGroupProperties
		interfaces?: #nodeTypeOpenstackGroupInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.openstack.Role"
		...
	}, {
		properties?: #nodeTypeOpenstackRoleProperties
		interfaces?: #nodeTypeOpenstackRoleInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.openstack.Project"
		...
	}, {
		properties?: #nodeTypeOpenstackProjectProperties
		interfaces?: #nodeTypeOpenstackProjectInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.openstack.Volume"
		...
	}, {
		properties?: #nodeTypeOpenstackVolumeProperties
		interfaces?: #nodeTypeOpenstackVolumeInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.openstack.VolumeType"
		...
	}, {
		properties?: #nodeTypeOpenstackVolumeTypeProperties
		interfaces?: #nodeTypeOpenstackVolumeTypeInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.openstack.Zone"
		...
	}, {
		properties?: #nodeTypeOpenstackZoneProperties
		interfaces?: #nodeTypeOpenstackZoneInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.openstack.RecordSet"
		...
	}, {
		properties?: #nodeTypeOpenstackRecordSetProperties
		interfaces?: #nodeTypeOpenstackRecordSetInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.DeploymentProxy"
		...
	}, {
		properties?: #nodeTypeCloudifyNodesDeploymentProxyProperties
		interfaces?: #nodeTypeCloudifyNodesDeploymentProxyInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.NodeInstanceProxy"
		...
	}, {
		properties?: #nodeTypeCloudifyNodesNodeInstanceProxyProperties
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.CloudInit.CloudConfig"
		...
	}, {
		properties?: #nodeTypeCloudifyNodesCloudInitCloudConfigProperties
		interfaces?: #nodeTypeCloudifyNodesCloudInitCloudConfigInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.keys.nodes.RSAKey"
		...
	}, {
		properties?: #nodeTypeCloudifyNodesRSAKeyProperties
		interfaces?: #nodeTypeCloudifyNodesRSAKeyInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.terminal.raw"
		...
	}, {
		properties?: #nodeTypeCloudifyTerminalRawProperties
		interfaces?: #nodeTypeCloudifyTerminalRawInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.File"
		...
	}, {
		properties?: #nodeTypeCloudifyNodesFileProperties
		interfaces?: #nodeTypeCloudifyNodesFileInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.ftp"
		...
	}, {
		properties?: #nodeTypeCloudifyNodesFTPProperties
		interfaces?: #nodeTypeCloudifyNodesFTPInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.rest.Requests"
		...
	}, {
		properties?: #nodeTypeCloudifyRestRequestsProperties
		interfaces?: #nodeTypeCloudifyRestRequestsInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.rest.BunchRequests"
		...
	}, {
		properties?: #nodeTypeCloudifyRestBunchRequestsProperties
		interfaces?: #nodeTypeCloudifyRestBunchRequestsInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.secrets.Writer"
		...
	}, {
		properties?: #nodeTypeCloudifyNodesSecretsWriterProperties
		interfaces?: #nodeTypeCloudifyNodesSecretsWriterInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.secrets.Reader"
		...
	}, {
		properties?: #nodeTypeCloudifyNodesSecretsReaderProperties
		interfaces?: #nodeTypeCloudifyNodesSecretsReaderInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.nodes.ResourceGroup"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureNodesResourceGroupProperties
		interfaces?: #nodeTypeCloudifyAzureNodesResourceGroupInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.nodes.storage.StorageAccount"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureNodesStorageStorageAccountProperties
		interfaces?: #nodeTypeCloudifyAzureNodesStorageStorageAccountInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.nodes.storage.DataDisk"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureNodesStorageDataDiskProperties
		interfaces?: #nodeTypeCloudifyAzureNodesStorageDataDisktInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.nodes.storage.FileShare"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureNodesStorageFileShareProperties
		interfaces?: #nodeTypeCloudifyAzureNodesStorageFileShareInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.nodes.network.VirtualNetwork"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureNodesNetworkVirtualNetworkProperties
		interfaces?: #nodeTypeCloudifyAzureNodesNetworkVirtualNetworkInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.nodes.network.NetworkSecurityGroup"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureNodesNetworkNetworkSecurityGroupProperties
		interfaces?: #nodeTypeCloudifyAzureNodesNetworkNetworkSecurityGroupInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.nodes.network.NetworkSecurityRule"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureNodesNetworkNetworkSecurityRuleProperties
		interfaces?: #nodeTypeCloudifyAzureNodesNetworkNetworkSecurityRuleInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.nodes.network.Subnet"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureNodesNetworkSubnetProperties
		interfaces?: #nodeTypeCloudifyAzureNodesNetworkSubnetInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.nodes.network.RouteTable"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureNodesNetworkRouteTableProperties
		interfaces?: #nodeTypeCloudifyAzureNodesNetworkRouteTableInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.nodes.network.Route"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureNodesNetworkRouteProperties
		interfaces?: #nodeTypeCloudifyAzureNodesNetworkRouteInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.nodes.network.NetworkInterfaceCard"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureNodesNetworkNetworkInterfaceCardProperties
		interfaces?: #nodeTypeCloudifyAzureNodesNetworkNetworkInterfaceCardInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.nodes.network.IPConfiguration"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureNodesNetworkIPConfigurationProperties
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.nodes.network.PublicIPAddress"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureNodesNetworkPublicIPAddressProperties
		interfaces?: #nodeTypeCloudifyAzureNodesNetworkPublicIPAddressInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.nodes.compute.AvailabilitySet"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureNodesComputeAvailabilitySetProperties
		interfaces?: #nodeTypeCloudifyAzureNodesComputeAvailabilitySetInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.nodes.compute.VirtualMachine"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureNodesComputeVirtualMachineProperties
		interfaces?: #nodeTypeCloudifyAzureNodesComputeVirtualMachineInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.nodes.compute.WindowsVirtualMachine"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureNodesComputeWindowsVirtualMachineProperties
		interfaces?: #nodeTypeCloudifyAzureNodesComputeWindowsVirtualMachineInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.nodes.compute.VirtualMachineExtension"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureNodesComputeVirtualMachineExtensionProperties
		interfaces?: #nodeTypeCloudifyAzureNodesComputeVirtualMachineExtensionInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.nodes.network.LoadBalancer"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureNodesNetworkLoadBalancerProperties
		interfaces?: #nodeTypeCloudifyAzureNodesNetworkLoadBalancerInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.nodes.network.LoadBalancer.BackendAddressPool"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureNodesNetworkLoadBalancerBackendAddressPoolProperties
		interfaces?: #nodeTypeCloudifyAzureNodesNetworkLoadBalancerBackendAddressPoolInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.nodes.network.LoadBalancer.Probe"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureNodesNetworkLoadBalancerProbeProperties
		interfaces?: #nodeTypeCloudifyAzureNodesNetworkLoadBalancerProbeInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.nodes.network.LoadBalancer.IncomingNATRule"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureNodesNetworkLoadBalancerIncomingNATRuleProperties
		interfaces?: #nodeTypeCloudifyAzureNodesNetworkLoadBalancerIncomingNATRuleInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.nodes.network.LoadBalancer.Rule"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureNodesNetworkLoadBalancerRuleProperties
		interfaces?: #nodeTypeCloudifyAzureNodesNetworkLoadBalancerRuleInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.Deployment"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureDeploymentProperties
		interfaces?: #nodeTypeCloudifyAzureDeploymentInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.nodes.compute.ContainerService"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureNodesComputeContainerServiceProperties
		interfaces?: #nodeTypeCloudifyAzureNodesComputeContainerServiceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.nodes.Plan"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureNodesPlanProperties
		interfaces?: #nodeTypeCloudifyAzureNodesPlanInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.nodes.WebApp"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureNodesWebAppProperties
		interfaces?: #nodeTypeCloudifyAzureNodesWebAppInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.nodes.PublishingUser"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureNodesPublishingUserProperties
		interfaces?: #nodeTypeCloudifyAzureNodesPublishingUserInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.azure.nodes.compute.ManagedCluster"
		...
	}, {
		properties?: #nodeTypeCloudifyAzureNodesComputeManagedClusterProperties
		interfaces?: #nodeTypeCloudifyAzureNodesComputeManagedClusterInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.gcp.project"
		...
	}, {
		properties?: #nodeTypeCloudifyGCPProjectProperties
		interfaces?: #nodeTypeCloudifyGCPProjectInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.gcp.nodes.Instance"
		...
	}, {
		properties?: #nodeTypeCloudifyGCPNodesInstanceProperties
		interfaces?: #nodeTypeCloudifyGCPNodesInstanceInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.helm.Binary"
		...
	}, {
		properties?: #nodeTypeHelmBinaryProperties
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.helm.Release"
		...
	}, {
		properties?: #nodeTypeHelmReleaseProperties
		interfaces?: #nodeTypeHelmReleaseInterfaces
		...
	}, _) & {
		...
	}, matchIf({
		type?: "cloudify.nodes.helm.Repo"
		...
	}, {
		properties?: #nodeTypeHelmRepoProperties
		interfaces?: #nodeTypeHelmRepoInterfaces
		...
	}, _) & {
		...
	}]) & close({
		// The node-type of this node template.
		type!: matchN(>=1, [string, "cloudify.nodes.Root" | "cloudify.nodes.Tier" | "cloudify.nodes.Compute" | "cloudify.nodes.Container" | "cloudify.nodes.Network" | "cloudify.nodes.Subnet" | "cloudify.nodes.Router" | "cloudify.nodes.Port" | "cloudify.nodes.VirtualIP" | "cloudify.nodes.SecurityGroup" | "cloudify.nodes.LoadBalancer" | "cloudify.nodes.Volume" | "cloudify.nodes.FileSystem" | "cloudify.nodes.ObjectStorage" | "cloudify.nodes.SoftwareComponent" | "cloudify.nodes.WebServer" | "cloudify.nodes.ApplicationServer" | "cloudify.nodes.DBMS" | "cloudify.nodes.MessageBugServer" | "cloudify.nodes.ApplicationModule" | "cloudify.nodes.Component" | "cloudify.nodes.ServiceComponent" | "cloudify.nodes.SharedResource" | "cloudify.nodes.aws.dynamodb.Table" | "cloudify.nodes.aws.iam.Group" | "cloudify.nodes.aws.iam.AccessKey" | "cloudify.nodes.aws.iam.LoginProfile" | "cloudify.nodes.aws.iam.User" | "cloudify.nodes.aws.iam.Role" | "cloudify.nodes.aws.iam.RolePolicy" | "cloudify.nodes.aws.iam.InstanceProfile" | "cloudify.nodes.aws.iam.Policy" | "cloudify.nodes.aws.lambda.Function" | "cloudify.nodes.aws.lambda.Invoke" | "cloudify.nodes.aws.lambda.Permission" | "cloudify.nodes.aws.rds.Instance" | "cloudify.nodes.aws.rds.InstanceReadReplica" | "cloudify.nodes.aws.rds.SubnetGroup" | "cloudify.nodes.aws.rds.OptionGroup" | "cloudify.nodes.aws.rds.Option" | "cloudify.nodes.aws.rds.ParameterGroup" | "cloudify.nodes.aws.rds.Parameter" | "cloudify.nodes.aws.route53.HostedZone" | "cloudify.nodes.aws.route53.RecordSet" | "cloudify.nodes.aws.SQS.Queue" | "cloudify.nodes.aws.SNS.Topic" | "cloudify.nodes.aws.SNS.Subscription" | "cloudify.nodes.aws.elb.LoadBalancer" | "cloudify.nodes.aws.elb.Classic.LoadBalancer" | "cloudify.nodes.aws.elb.Classic.HealthCheck" | "cloudify.nodes.aws.elb.Listener" | "cloudify.nodes.aws.elb.Classic.Listener" | "cloudify.nodes.aws.elb.Rule" | "cloudify.nodes.aws.elb.TargetGroup" | "cloudify.nodes.aws.elb.Classic.Policy" | "cloudify.nodes.aws.elb.Classic.Policy.Stickiness" | "cloudify.nodes.aws.s3.BaseBucket" | "cloudify.nodes.aws.s3.BaseBucketObject" | "cloudify.nodes.aws.s3.Bucket" | "cloudify.nodes.aws.s3.BucketPolicy" | "cloudify.nodes.aws.s3.BucketLifecycleConfiguration" | "cloudify.nodes.aws.s3.BucketTagging" | "cloudify.nodes.aws.s3.BucketObject" | "cloudify.nodes.aws.ec2.BaseType" | "cloudify.nodes.aws.ec2.Vpc" | "cloudify.nodes.aws.ec2.VpcPeering" | "cloudify.nodes.aws.ec2.VpcPeeringRequest" | "cloudify.nodes.aws.ec2.VpcPeeringAcceptRequest" | "cloudify.nodes.aws.ec2.VpcPeeringRejectRequest" | "cloudify.nodes.aws.ec2.Subnet" | "cloudify.nodes.aws.ec2.SecurityGroup" | "cloudify.nodes.aws.ec2.SecurityGroupRuleIngress" | "cloudify.nodes.aws.ec2.SecurityGroupRuleEgress" | "cloudify.nodes.aws.ec2.NATGateway" | "cloudify.nodes.aws.ec2.Interface" | "cloudify.nodes.aws.ec2.Instances" | "cloudify.nodes.aws.ec2.Keypair" | "cloudify.nodes.aws.ec2.ElasticIP" | "cloudify.nodes.aws.ec2.NetworkACL" | "cloudify.nodes.aws.ec2.NetworkAclEntry" | "cloudify.nodes.aws.ec2.DHCPOptions" | "cloudify.nodes.aws.ec2.VPNGateway" | "cloudify.nodes.aws.ec2.VPNConnection" | "cloudify.nodes.aws.ec2.VPNConnectionRoute" | "cloudify.nodes.aws.ec2.CustomerGateway" | "cloudify.nodes.aws.ec2.InternetGateway" | "cloudify.nodes.aws.ec2.RouteTable" | "cloudify.nodes.aws.ec2.Route" | "cloudify.nodes.aws.ec2.Image" | "cloudify.nodes.aws.ec2.Tags" | "cloudify.nodes.aws.ec2.EBSVolume" | "cloudify.nodes.aws.ec2.EBSAttachment" | "cloudify.nodes.aws.autoscaling.Group" | "cloudify.nodes.aws.autoscaling.LaunchConfiguration" | "cloudify.nodes.aws.autoscaling.Policy" | "cloudify.nodes.aws.autoscaling.LifecycleHook" | "cloudify.nodes.aws.autoscaling.NotificationConfiguration" | "cloudify.nodes.aws.cloudwatch.Alarm" | "cloudify.nodes.aws.cloudwatch.Rule" | "cloudify.nodes.aws.cloudwatch.Event" | "cloudify.nodes.aws.cloudwatch.Target" | "cloudify.nodes.aws.efs.FileSystem" | "cloudify.nodes.aws.efs.MountTarget" | "cloudify.nodes.aws.efs.FileSystemTags" | "cloudify.nodes.aws.kms.CustomerMasterKey" | "cloudify.nodes.aws.kms.Alias" | "cloudify.nodes.aws.kms.Grant" | "cloudify.nodes.aws.CloudFormation.Stack" | "cloudify.nodes.aws.ecs.Cluster" | "cloudify.nodes.aws.ecs.Service" | "cloudify.nodes.aws.ecs.TaskDefinition" | "cloudify.nodes.swift.s3.Bucket" | "cloudify.nodes.swift.s3.BucketObject" | "cloudify.nodes.aws.eks.Cluster" | "cloudify.nodes.aws.eks.NodeGroup" | "cloudify.azure.nodes.storage.StorageAccount" | "cloudify.azure.nodes.storage.DataDisk" | "cloudify.azure.nodes.storage.FileShare" | "cloudify.azure.nodes.network.VirtualNetwork" | "cloudify.azure.nodes.network.NetworkSecurityGroup" | "cloudify.azure.nodes.network.NetworkSecurityRule" | "cloudify.azure.nodes.network.Subnet" | "cloudify.azure.nodes.network.RouteTable" | "cloudify.azure.nodes.network.Route" | "cloudify.azure.nodes.network.NetworkInterfaceCard" | "cloudify.azure.nodes.network.IPConfiguration" | "cloudify.azure.nodes.network.PublicIPAddress" | "cloudify.azure.nodes.compute.AvailabilitySet" | "cloudify.azure.nodes.compute.VirtualMachine" | "cloudify.azure.nodes.compute.WindowsVirtualMachine" | "cloudify.azure.nodes.compute.VirtualMachineExtension" | "cloudify.azure.nodes.network.LoadBalancer" | "cloudify.azure.nodes.network.LoadBalancer.BackendAddressPool" | "cloudify.azure.nodes.network.LoadBalancer.Probe" | "cloudify.azure.nodes.network.LoadBalancer.IncomingNATRule" | "cloudify.azure.nodes.network.LoadBalancer.Rule" | "cloudify.azure.Deployment" | "cloudify.azure.nodes.compute.ContainerService" | "cloudify.azure.nodes.Plan" | "cloudify.azure.nodes.WebApp" | "cloudify.azure.nodes.PublishingUser" | "cloudify.azure.nodes.compute.ManagedCluster" | "cloudify.gcp.project" | "cloudify.gcp.nodes.Instance" | "cloudify.gcp.nodes.InstanceGroup" | "cloudify.gcp.nodes.Volume" | "cloudify.gcp.nodes.Snapshot" | "cloudify.gcp.nodes.Network" | "cloudify.gcp.nodes.SubNetwork" | "cloudify.gcp.nodes.VPCNetworkPeering" | "cloudify.gcp.nodes.Route" | "cloudify.gcp.nodes.FirewallRule" | "cloudify.gcp.nodes.SecurityGroup" | "cloudify.gcp.nodes.Access" | "cloudify.gcp.nodes.KeyPair" | "cloudify.gcp.nodes.ExternalIP" | "cloudify.gcp.nodes.GlobalAddress" | "cloudify.gcp.nodes.StaticIP" | "cloudify.gcp.nodes.Address" | "cloudify.gcp.nodes.Image" | "cloudify.gcp.nodes.HealthCheck" | "cloudify.gcp.nodes.BackendService" | "cloudify.gcp.nodes.RegionBackendService" | "cloudify.gcp.nodes.UrlMap" | "cloudify.gcp.nodes.TargetProxy" | "cloudify.gcp.nodes.SslCertificate" | "cloudify.gcp.nodes.ForwardingRule" | "cloudify.gcp.nodes.GlobalForwardingRule" | "cloudify.gcp.nodes.DNSZone" | "cloudify.gcp.nodes.DNSRecord" | "cloudify.gcp.nodes.DNSAAAARecord" | "cloudify.gcp.nodes.DNSMXRecord" | "cloudify.gcp.nodes.DNSNSRecord" | "cloudify.gcp.nodes.DNSTXTRecord" | "cloudify.gcp.nodes.KubernetesCluster" | "cloudify.gcp.nodes.KubernetesNodePool" | "cloudify.gcp.nodes.KubernetesClusterMonitoring" | "cloudify.gcp.nodes.KubernetesClusterlegacyAbac" | "cloudify.gcp.nodes.KubernetesClusterNetworkPolicy" | "cloudify.gcp.nodes.Topic" | "cloudify.gcp.nodes.TopicPolicy" | "cloudify.gcp.nodes.TopicMessage" | "cloudify.gcp.nodes.Subscription" | "cloudify.gcp.nodes.SubscriptionPolicy" | "cloudify.gcp.nodes.Acknowledge" | "cloudify.gcp.nodes.PullRequest" | "cloudify.gcp.nodes.StackDriverGroup" | "cloudify.gcp.nodes.StackDriverTimeSeries" | "cloudify.gcp.nodes.StackDriverUpTimeCheckConfig" | "cloudify.gcp.nodes.LoggingSink" | "cloudify.gcp.nodes.LoggingExclusion" | "cloudify.gcp.nodes.Logging.BillingAccounts.sinks" | "cloudify.gcp.nodes.Logging.Folders.sinks" | "cloudify.gcp.nodes.Logging.Organizations.sinks" | "cloudify.gcp.nodes.Logging.Projects.sinks" | "cloudify.gcp.nodes.Logging.BillingAccounts.exclusions" | "cloudify.gcp.nodes.Logging.Folders.exclusions" | "cloudify.gcp.nodes.Logging.Organizations.exclusions" | "cloudify.gcp.nodes.Logging.Projects.exclusions" | "cloudify.gcp.nodes.Logging.Projects.metrics" | "cloudify.kubernetes.resources.StatefulSet" | "cloudify.nodes.helm.Binary" | "cloudify.nodes.helm.Release" | "cloudify.nodes.helm.Repo"])

		// The properties of the node template, matching its node type
		// properties schema.
		properties?: {
			...
		}

		// Instances configuration. (Deprecated. Replaced with
		// capabilities.scalable)
		instances?: {
			...
		}
		interfaces?:    #nodeTemplateInterfaces
		relationships?: #nodeTemplateRelationships

		// Used for specifying the node template capabilities (Supported
		// since: cloudify_dsl_1_3.) Only the scalable capability is
		// supported.
		capabilities?: {
			...
		}
	})

	#nodeTemplateInterface: {
		configure?: #nodeTemplateInterfaceAction
		delete?:    #nodeTemplateInterfaceAction

		{[=~"" & !~"^(configure|delete)$"]: #nodeTemplateInterfaceAction}
		...
	}

	#nodeTemplateInterfaceAction: matchN(>=1, [string, close({
		// The script or plugin task name to execute.
		implementation?: string

		// Schema of inputs to be passed to the implementation as kwargs.
		inputs?: {
			...
		}

		// Valid values: central_deployment_agent, host_agent. See the
		// Plugins Specification for more info.
		executor?: "central_deployment_agent" | "host_agent"

		// Maximum number of retries for a task. -1 means infinite retries
		// (Default: task_retries in the Cloudify Manager config.yaml
		// file for remote workflows, and task_retries workflow
		// configuration for local workflows).
		max_retries?: number

		// Minimum wait time (in seconds) between task retries (Default:
		// task_retry_interval in the Cloudify Manager config.yaml file
		// for remote workflows and task_retry_interval workflow
		// configuration for local workflows).
		retry_interval?: number

		// Number of seconds to wait before the operation is terminated by
		// the orchestrator. A value of 0 (or no value at all, which is
		// the default) means no timeout.
		timeone?: number

		// If true (the default), and a timeout occurred, then, the
		// operation will raise a RecoverableError, resulting in the
		// operation being retried. Otherwise, a NonRecoverableError is
		// raised, ending the execution with a failure.
		timeout_recoverable?: bool
	})])

	// Interfaces enable you to map logical tasks to executable
	// operations.
	#nodeTemplateInterfaces: {
		{[=~""]: #nodeTemplateInterface}
		...
	}

	#nodeTemplateRelationship: close({
		// Either a newly-declared relationship type or one of the
		// relationship types provided by default when importing the
		// types.yaml file.
		type!: string

		// The name of the node to which the current node is related.
		target?: string

		// Valid values: all_to_all and all_to_one (See explanation
		// below.)
		connection_type?: "all_to_all" | "all_to_one"

		// A dictionary of interfaces.
		source_interfaces?: {
			...
		}

		// A dictionary of interfaces.
		target_interfaces?: {
			...
		}
	})

	// relationships enable you to define how nodes relate to one
	// another. For example, a web_server node can be contained_in a
	// vm node or an application node can be connected_to a database
	// node.
	#nodeTemplateRelationships: [...#nodeTemplateRelationship]

	// node_templates represent the actual instances of node types
	// that eventually represent the running application/service, as
	// described in the blueprint. node_templates are more commonly
	// referred to as nodes. Nodes can comprise more than one
	// instance. For example, you might define a node that contains
	// two VMs. Each VM is a node_instance.
	#nodeTemplates: {
		{[=~""]: #nodeTemplate}
		...
	}

	#nodeType: {
		// A string referencing a parent type.
		derived_from?: string

		// A dictionary of node interfaces.
		interfaces?: {
			...
		}

		// A dictionary of node properties.
		properties?: {
			...
		}
		...
	}

	#nodeTypeAWSEC2Base: {
		// Indicate whether the resource exists or if Cloudify should
		// create the resource,
		// true if you are bringing an existing resource, false if you
		// want cloudify to create it.
		use_external_resource?: bool
		client_config?:         #awsConnectionConfig
		resource_id?:           #awsResourceId
		Tags?:                  #tags
		...
	}

	#nodeTypeAWSEC2EBSAttachment: {
		// Indicate whether the resource exists or if Cloudify should
		// create the resource,
		// true if you are bringing an existing resource, false if you
		// want cloudify to create it.
		use_external_resource?: bool
		client_config?:         #awsConnectionConfig
		resource_id?:           #awsResourceId

		// Configuration key-value data to be passed as-is to the
		// corresponding
		// Boto3 method. Key names must match the case that Boto3
		// requires.
		resource_config?: {
			kwargs?: {
				Device!:     #cloudifyStringOrGetInput
				InstanceId!: #cloudifyStringOrGetInput
				VolumeId!:   #cloudifyStringOrGetInput
				DryRun?:     #cloudifyBooleanOrGetInput
				...
			}
			...
		}
		...
	}

	#nodeTypeAWSEC2EBSVolume: matchN(2, [#nodeTypeAWSEC2Base & {
		...
	}, {
		// Configuration key-value data to be passed as-is to the
		// corresponding
		// Boto3 method. Key names must match the case that Boto3
		// requires.
		resource_config?: {
			AvailabilityZone!: #cloudifyStringOrGetInput
			Size?:             #cloudifyIntegerOrGetInput
			kwargs?: {
				Encrypted?:  #cloudifyBooleanOrGetInput
				Iops?:       #cloudifyIntegerOrGetInput
				KmsKeyId?:   #cloudifyStringOrGetInput
				OutpostArn?: #cloudifyStringOrGetInput
				Size?:       #cloudifyIntegerOrGetInput
				SnapshotId?: #cloudifyStringOrGetInput
				VolumeType?: #cloudifyStringOrGetInput
				DryRun?:     #cloudifyBooleanOrGetInput
				TagSpecifications?: [...{
					ResourceType?: #cloudifyStringOrGetInput
					Tags?: [...{
						Key?:   #cloudifyStringOrGetInput
						Value?: #cloudifyStringOrGetInput
						...
					}]
					...
				}]
				...
			}
			...
		}

		// A boolean to choose another available zone if the one provided
		// is not available.
		use_available_zones?: bool
		...
	}])

	#nodeTypeAWSEC2ElasticIP: {
		client_config?: #awsClientConfig
		...
	}

	#nodeTypeAWSEC2Image: matchN(2, [#nodeTypeAWSEC2Base & {
		...
	}, {
		// Configuration key-value data to be passed as-is to the
		// corresponding
		// Boto3 method. Key names must match the case that Boto3
		// requires.
		resource_config?: {
			// https://boto3.amazonaws.com/v1/documentation/api/latest/reference/services/ec2.html#EC2.Client.describe_images
			kwargs?: {
				Filters?: [...{
					Name?: string
					Values?: [...string]
					...
				}]
				...
			}
			...
		}
		...
	}])

	#nodeTypeAWSEC2Instances: matchN(2, [#nodeTypeAWSEC2Base & {
		...
	}, {
		// Configuration key-value data to be passed as-is to the
		// corresponding
		// Boto3 method. Key names must match the case that Boto3
		// requires.
		resource_config?: {
			MinCount!:     #cloudifyIntegerOrGetInput
			MaxCount!:     #cloudifyIntegerOrGetInput
			ImageId?:      #cloudifyStringOrGetInput
			InstanceType?: #cloudifyStringOrGetInput
			LaunchTemplate?: {
				LaunchTemplateId?:   #cloudifyStringOrGetInput
				LaunchTemplateName?: #cloudifyStringOrGetInput
				Version?:            #cloudifyStringOrGetInput
				...
			}

			// http://boto3.readthedocs.io/en/latest/reference/services/ec2.html#EC2.Client.run_instances
			kwargs?: {
				// The block device mapping entries.
				BlockDeviceMappings?: {
					...
				}
				Ipv6AddressCount?:               #cloudifyIntegerOrGetInput
				KernelId?:                       #cloudifyStringOrGetInput
				KeyName?:                        #cloudifyStringOrGetInput
				SecondaryPrivateIpAddressCount?: #cloudifyIntegerOrGetInput
				SubnetId?:                       #cloudifyStringOrGetInput

				// The IDs of the security groups. You can create a security group
				// using CreateSecurityGroup.
				//
				// If you specify a network interface, you must specify any
				// security groups as part of the network interface.
				SecurityGroupIds?: [...#cloudifyStringOrGetInput]
				...
			}
			...
		}
		agent_config?: {
			install_method?: string
			...
		}
		use_ipv6_ip?: bool
		...
	}])

	#nodeTypeAWSEC2Interface: matchN(2, [#nodeTypeAWSEC2Base & {
		...
	}, {
		// Configuration key-value data to be passed as-is to the
		// corresponding
		// Boto3 method. Key names must match the case that Boto3
		// requires.
		resource_config?: {
			// http://boto3.readthedocs.io/en/latest/reference/services/ec2.html#EC2.Client.create_network_interface
			kwargs?: {
				Description?: #cloudifyStringOrGetInput

				// The IDs of one or more security groups.
				Groups?: [...#cloudifyStringOrGetInput]
				Ipv6AddressCount?:               #cloudifyIntegerOrGetInput
				PrivateIpAddress?:               #cloudifyStringOrGetInput
				SecondaryPrivateIpAddressCount?: #cloudifyIntegerOrGetInput
				InterfaceType?:                  #cloudifyStringOrGetInput
				SubnetId!:                       #cloudifyStringOrGetInput
				...
			}
			...
		}
		...
	}])

	#nodeTypeAWSEC2NATGateway: {
		client_config?: #awsClientConfig
		Tags?:          #tags
		...
	}

	#nodeTypeAWSEC2Route: {
		resource_config?: {
			kwargs?: {
				DestinationCidrBlock?: #cloudifyStringOrGetInput
				...
			}
			...
		}
		client_config?: #awsClientConfig
		...
	}

	#nodeTypeAWSEC2RouteTable: {
		client_config?: #awsClientConfig
		Tags?:          #tags
		...
	}

	#nodeTypeAWSEC2SecurityGroup: matchN(2, [#nodeTypeAWSEC2Base & {
		...
	}, {
		// Configuration key-value data to be passed as-is to the
		// corresponding
		// Boto3 method. Key names must match the case that Boto3
		// requires.
		resource_config?: {
			GroupName!:   #cloudifyStringOrGetInput
			Description!: #cloudifyStringOrGetInput
			VpcId?:       #cloudifyStringOrGetInput

			// http://boto3.readthedocs.io/en/latest/reference/services/ec2.html#EC2.Client.create_security_group
			kwargs?: {
				...
			}
			...
		}
		...
	}])

	#nodeTypeAWSEC2SecurityGroupRuleIngress: matchN(2, [#nodeTypeAWSEC2Base & {
		...
	}, {
		// Configuration key-value data to be passed as-is to the
		// corresponding
		// Boto3 method. Key names must match the case that Boto3
		// requires.
		resource_config?: {
			IpPermissions?: [...{
				IpProtocol?: string
				FromPort?:   int
				ToPort?:     int
				IpRanges?: [...]
				...
			}]

			// http://boto3.readthedocs.io/en/latest/reference/services/ec2.html#EC2.Client.authorize_security_group_ingress
			// http://boto3.readthedocs.io/en/latest/reference/services/ec2.html#EC2.Client.authorize_security_group_egress
			kwargs?: {
				...
			}
			...
		}
		...
	}])

	#nodeTypeAWSEC2Subnet: {
		resource_config?: {
			CidrBlock?:        #cloudifyStringOrGetInput
			AvailabilityZone?: #cloudifyStringOrGetInput
			kwargs?: {
				Ipv6CidrBlock?: #cloudifyStringOrGetInput
				...
			}
			...
		}
		client_config?: #awsClientConfig
		Tags?:          #tags
		...
	}

	#nodeTypeAWSEC2VPC: {
		resource_config?: {
			CidrBlock?: #cloudifyStringOrGetInput
			kwargs?: {
				AmazonProvidedIpv6CidrBlock?: #cloudifyBooleanOrGetInput
				...
			}
			...
		}
		client_config?: #awsClientConfig
		Tags?:          #tags
		...
	}

	#nodeTypeAWSInternetGateway: {
		client_config?: #awsClientConfig
		...
	}

	#nodeTypeAnsibleExecutorInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			start?: {
				implementation?: "ansible.cloudify_ansible.tasks.run"
				inputs?:         #ansiblePlaybookInputs
				...
			}
			delete?: {
				implementation?: "ansible.cloudify_ansible.tasks.cleanup"
				...
			}
			...
		}
		...
	}

	#nodeTypeAnsibleExecutorProperties: #ansiblePlaybookConfig & {
		...
	}

	#nodeTypeCloudifyAzureDeploymentInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: "azure.cloudify_azure.resources.deployment.create"
			delete?: "azure.cloudify_azure.resources.deployment.delete"
			...
		}
		...
	}

	#nodeTypeCloudifyAzureDeploymentProperties: {
		name!:          #cloudifyStringOrGetInput
		location!:      #cloudifyStringOrGetInput
		template_file?: #cloudifyStringOrGetInput

		// Deployment template. Can be either a string (which will be
		// parsed as
		// JSON) or a dict (which will be passed as-is to the Azure SDK).
		template?: matchN(>=1, [#cloudifyStringOrGetInput, {
			...
		}])

		// Deployment params
		params?: {
			...
		}
		azure_config?:          #cloudifyDatatypesAzureConfig
		client_config?:         #cloudifyDatatypesAzureConfig
		use_external_resource?: #cloudifyBooleanOrGetInput
		...
	}

	#nodeTypeCloudifyAzureNodesComputeAvailabilitySetInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: "azure.cloudify_azure.resources.compute.availabilityset.create"
			delete?: "azure.cloudify_azure.resources.compute.availabilityset.delete"
			...
		}
		...
	}

	#nodeTypeCloudifyAzureNodesComputeAvailabilitySetProperties: {
		api_version?:         #cloudifyStringOrGetInput
		name?:                #cloudifyStringOrGetInput
		resource_group_name?: #cloudifyStringOrGetInput
		location?:            #cloudifyStringOrGetInput

		// Specifies a dictionary of one or more name and value pairs that
		// describe a tag
		tags?: {
			...
		}
		resource_config?:       #cloudifyDatatypesAzureComputeAvailabilitySetConfig
		use_external_resource?: #cloudifyBooleanOrGetInput
		retry_after?:           #cloudifyIntegerOrGetInput
		azure_config?:          #cloudifyDatatypesAzureConfig
		client_config?:         #cloudifyDatatypesAzureConfig
		...
	}

	#nodeTypeCloudifyAzureNodesComputeContainerServiceInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "azure.cloudify_azure.resources.compute.container_service.create"
				inputs?:         _
				...
			}
			delete?: string
			...
		}
		...
	}

	#nodeTypeCloudifyAzureNodesComputeContainerServiceProperties: {
		name!:                     #cloudifyStringOrGetInput
		resource_group!:           #cloudifyStringOrGetInput
		container_service_config?: #cloudifyStringOrGetInput
		azure_config?:             #cloudifyDatatypesAzureConfig
		client_config?:            #cloudifyDatatypesAzureConfig
		...
	}

	#nodeTypeCloudifyAzureNodesComputeManagedClusterInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "azure.cloudify_azure.resources.compute.managed_cluster.create"
				inputs?: {
					resource_group?:  string
					cluster_name?:    string
					resource_config?: #cloudifyDatatypesAzureComputeManagedClusterConfig
					azure_config?:    #cloudifyDatatypesAzureConfig
					client_config?:   #cloudifyDatatypesAzureConfig
					...
				}
				...
			}
			delete?: {
				implementation?: "azure.cloudify_azure.resources.compute.managed_cluster.delete"
				...
			}
			...
		}
		...
	}

	#nodeTypeCloudifyAzureNodesComputeManagedClusterProperties: {
		resource_group!:               #cloudifyStringOrGetInput
		cluster_name!:                 #cloudifyStringOrGetInput
		resource_config!:              #cloudifyDatatypesAzureComputeManagedClusterConfig
		store_kube_config_in_runtime!: #cloudifyBooleanOrGetInput
		azure_config?:                 #cloudifyDatatypesAzureConfig
		client_config?:                #cloudifyDatatypesAzureConfig
		...
	}

	#nodeTypeCloudifyAzureNodesComputeVirtualMachineExtensionInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			"create:"?: {
				implementation?: "azure.cloudify_azure.resources.compute.virtualmachineextension.create"
				inputs?: {
					resource_config?: {
						...
					}
					...
				}
				...
			}
			delete?: "azure.cloudify_azure.resources.compute.virtualmachineextension.delete"
			...
		}
		...
	}

	#nodeTypeCloudifyAzureNodesComputeVirtualMachineExtensionProperties: {
		api_version?:          #cloudifyStringOrGetInput
		name?:                 #cloudifyStringOrGetInput
		resource_group_name?:  #cloudifyStringOrGetInput
		virtual_machine_name?: #cloudifyStringOrGetInput
		location?:             #cloudifyStringOrGetInput

		// Specifies a dictionary of one or more name and value pairs that
		// describe a tag
		tags?: {
			...
		}
		use_external_resource?: #cloudifyBooleanOrGetInput
		retry_after?:           #cloudifyIntegerOrGetInput
		azure_config?:          #cloudifyDatatypesAzureConfig
		client_config?:         #cloudifyDatatypesAzureConfig
		...
	}

	#nodeTypeCloudifyAzureNodesComputeVirtualMachineInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			configure?: {
				implementation?: "azure.cloudify_azure.resources.compute.virtualmachine.configure"
				inputs?: {
					command_to_execute?: #cloudifyStringOrGetInput
					file_uris?: [...string]
					...
				}
				...
			}
			...
		}
		...
	}

	#nodeTypeCloudifyAzureNodesComputeVirtualMachineProperties: {
		api_version?:         #cloudifyStringOrGetInput
		name?:                #cloudifyStringOrGetInput
		resource_group_name?: #cloudifyStringOrGetInput
		use_public_ip?:       #cloudifyBooleanOrGetInput
		location?:            #cloudifyStringOrGetInput

		// Specifies a dictionary of one or more name and value pairs that
		// describe a tag
		tags?: {
			...
		}

		// Specifies information about the marketplace image used to
		// create the virtual
		// machine. This element is only used for marketplace images.
		plan?: {
			...
		}
		resource_config!:       #cloudifyDatatypesAzureComputeVirtualMachineConfig
		use_external_resource?: #cloudifyBooleanOrGetInput
		retry_after?:           #cloudifyIntegerOrGetInput
		azure_config?:          #cloudifyDatatypesAzureConfig
		client_config?:         #cloudifyDatatypesAzureConfig
		ip?:                    #cloudifyStringOrGetInput
		os_family?:             #cloudifyStringOrGetInput
		agent_config?:          #cloudifyDataTypesAgentConfig
		storage_endpoint?:      #cloudifyStringOrGetInput
		...
	}

	#nodeTypeCloudifyAzureNodesComputeWindowsVirtualMachineInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			configure?: {
				implementation?: "azure.cloudify_azure.resources.compute.virtualmachine.configure"
				inputs?: {
					command_to_execute?: #cloudifyStringOrGetInput
					file_uris?: [...string]
					...
				}
				...
			}
			...
		}
		...
	}

	#nodeTypeCloudifyAzureNodesComputeWindowsVirtualMachineProperties: matchN(2, [#nodeTypeCloudifyAzureNodesComputeWindowsVirtualMachineProperties & {
		...
	}, {
		os_family?: #cloudifyStringOrGetInput
		agent_config?: {
			...
		}
		...
	}])

	#nodeTypeCloudifyAzureNodesNetworkIPConfigurationProperties: {
		api_version?:         #cloudifyStringOrGetInput
		name?:                #cloudifyStringOrGetInput
		resource_group_name?: #cloudifyStringOrGetInput
		location?:            #cloudifyStringOrGetInput

		// Specifies a dictionary of one or more name and value pairs that
		// describe a tag
		tags?: {
			...
		}
		resource_config?:       #cloudifyDatatypesAzureNetworkIPConfigurationConfig
		use_external_resource?: #cloudifyBooleanOrGetInput
		retry_after?:           #cloudifyIntegerOrGetInput
		azure_config?:          #cloudifyDatatypesAzureConfig
		client_config?:         #cloudifyDatatypesAzureConfig
		...
	}

	#nodeTypeCloudifyAzureNodesNetworkLoadBalancerBackendAddressPoolInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: "azure.cloudify_azure.resources.network.loadbalancer.create_backend_pool"
			delete?: "azure.cloudify_azure.resources.network.loadbalancer.delete_backend_pool"
			...
		}
		...
	}

	#nodeTypeCloudifyAzureNodesNetworkLoadBalancerBackendAddressPoolProperties: {
		api_version?:         #cloudifyStringOrGetInput
		name?:                #cloudifyStringOrGetInput
		resource_group_name?: #cloudifyStringOrGetInput
		load_balancer_name?:  #cloudifyStringOrGetInput
		location?:            #cloudifyStringOrGetInput

		// Specifies a dictionary of one or more name and value pairs that
		// describe a tag
		tags?:                  _
		use_external_resource?: #cloudifyBooleanOrGetInput
		retry_after?:           #cloudifyIntegerOrGetInput
		azure_config?:          #cloudifyDatatypesAzureConfig
		client_config?:         #cloudifyDatatypesAzureConfig
		...
	}

	#nodeTypeCloudifyAzureNodesNetworkLoadBalancerIncomingNATRuleInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: "azure.cloudify_azure.resources.network.loadbalancer.create_incoming_nat_rule"
			delete?: "azure.cloudify_azure.resources.network.loadbalancer.delete_incoming_nat_rule"
			...
		}
		...
	}

	#nodeTypeCloudifyAzureNodesNetworkLoadBalancerIncomingNATRuleProperties: {
		api_version?:         #cloudifyStringOrGetInput
		name?:                #cloudifyStringOrGetInput
		resource_group_name?: #cloudifyStringOrGetInput
		load_balancer_name?:  #cloudifyStringOrGetInput
		location?:            #cloudifyStringOrGetInput

		// Specifies a dictionary of one or more name and value pairs that
		// describe a tag
		tags?: {
			...
		}
		resource_config?:       #cloudifyDatatypesAzureNetworkLoadBalancerIncomingNATRuleConfig
		use_external_resource?: #cloudifyBooleanOrGetInput
		retry_after?:           #cloudifyIntegerOrGetInput
		azure_config?:          #cloudifyDatatypesAzureConfig
		client_config?:         #cloudifyDatatypesAzureConfig
		...
	}

	#nodeTypeCloudifyAzureNodesNetworkLoadBalancerInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?:    "azure.cloudify_azure.resources.network.loadbalancer.create"
			configure?: "azure.cloudify_azure.resources.network.loadbalancer.configure"
			delete?:    "azure.cloudify_azure.resources.network.loadbalancer.delete"
			...
		}
		...
	}

	#nodeTypeCloudifyAzureNodesNetworkLoadBalancerProbeInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: "azure.cloudify_azure.resources.network.loadbalancer.create_probe"
			delete?: _|_
			...
		}
		...
	}

	#nodeTypeCloudifyAzureNodesNetworkLoadBalancerProbeProperties: {
		api_version?:         #cloudifyStringOrGetInput
		name?:                #cloudifyStringOrGetInput
		resource_group_name?: #cloudifyStringOrGetInput
		load_balancer_name?:  #cloudifyStringOrGetInput
		location?:            #cloudifyStringOrGetInput

		// Specifies a dictionary of one or more name and value pairs that
		// describe a tag
		tags?: {
			...
		}
		resource_config?:       #cloudifyDatatypesAzureNetworkLoadBalancerProbeConfig
		use_external_resource?: #cloudifyBooleanOrGetInput
		retry_after?:           #cloudifyIntegerOrGetInput
		azure_config?:          #cloudifyDatatypesAzureConfig
		client_config?:         #cloudifyDatatypesAzureConfig
		...
	}

	#nodeTypeCloudifyAzureNodesNetworkLoadBalancerProperties: {
		api_version?:         #cloudifyStringOrGetInput
		name?:                #cloudifyStringOrGetInput
		resource_group_name?: #cloudifyStringOrGetInput
		location?:            #cloudifyStringOrGetInput

		// Specifies a dictionary of one or more name and value pairs that
		// describe a tag
		tags?: {
			...
		}
		resource_config?:       #cloudifyDatatypesAzureNetworkLoadBalancerConfig
		use_external_resource?: #cloudifyBooleanOrGetInput
		retry_after?:           #cloudifyIntegerOrGetInput
		azure_config?:          #cloudifyDatatypesAzureConfig
		client_config?:         #cloudifyDatatypesAzureConfig
		...
	}

	#nodeTypeCloudifyAzureNodesNetworkLoadBalancerRuleInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: "azure.cloudify_azure.resources.network.loadbalancer.create_rule"
			delete?: "azure.cloudify_azure.resources.network.loadbalancer.delete_rule"
			...
		}
		...
	}

	#nodeTypeCloudifyAzureNodesNetworkLoadBalancerRuleProperties: {
		api_version?:         #cloudifyStringOrGetInput
		name?:                #cloudifyStringOrGetInput
		resource_group_name?: #cloudifyStringOrGetInput
		load_balancer_name?:  #cloudifyStringOrGetInput
		location?:            #cloudifyStringOrGetInput

		// Specifies a dictionary of one or more name and value pairs that
		// describe a tag
		tags?: {
			...
		}
		resource_config?:       #cloudifyDatatypesAzureNetworkLoadBalancerRuleConfig
		use_external_resource?: #cloudifyBooleanOrGetInput
		retry_after?:           #cloudifyIntegerOrGetInput
		azure_config?:          #cloudifyDatatypesAzureConfig
		client_config?:         #cloudifyDatatypesAzureConfig
		...
	}

	#nodeTypeCloudifyAzureNodesNetworkNetworkInterfaceCardInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?:    "azure.cloudify_azure.resources.network.networkinterfacecard.create"
			configure?: "azure.cloudify_azure.resources.network.networkinterfacecard.configure"
			start?:     "azure.cloudify_azure.resources.network.networkinterfacecard.start"
			delete?:    "azure.cloudify_azure.resources.network.networkinterfacecard.delete"
			...
		}
		...
	}

	#nodeTypeCloudifyAzureNodesNetworkNetworkInterfaceCardProperties: {
		api_version?:         #cloudifyStringOrGetInput
		name?:                #cloudifyStringOrGetInput
		resource_group_name?: #cloudifyStringOrGetInput
		location?:            #cloudifyStringOrGetInput

		// Specifies a dictionary of one or more name and value pairs that
		// describe a tag
		tags?: {
			...
		}

		// When using multiple Network Interfaces, a primary must be set
		primary?:               _
		resource_config?:       #cloudifyDatatypesAzureNetworkNetworkInterfaceCardConfig
		use_external_resource?: #cloudifyBooleanOrGetInput
		retry_after?:           #cloudifyIntegerOrGetInput
		azure_config?:          #cloudifyDatatypesAzureConfig
		client_config?:         #cloudifyDatatypesAzureConfig
		...
	}

	#nodeTypeCloudifyAzureNodesNetworkNetworkSecurityGroupInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: "azure.cloudify_azure.resources.network.networksecuritygroup.create"
			delete?: "azure.cloudify_azure.resources.network.networksecuritygroup.delete"
			...
		}
		...
	}

	#nodeTypeCloudifyAzureNodesNetworkNetworkSecurityGroupProperties: {
		api_version?:         #cloudifyStringOrGetInput
		name?:                #cloudifyStringOrGetInput
		resource_group_name?: #cloudifyStringOrGetInput
		location?:            #cloudifyStringOrGetInput

		// Specifies a dictionary of one or more name and value pairs that
		// describe a tag
		tags?: {
			...
		}
		resource_config?:       #cloudifyDatatypesAzureNetworkNetworkSecurityGroupConfig
		use_external_resource?: #cloudifyBooleanOrGetInput
		retry_after?:           #cloudifyIntegerOrGetInput
		azure_config?:          #cloudifyDatatypesAzureConfig
		client_config?:         #cloudifyDatatypesAzureConfig
		...
	}

	#nodeTypeCloudifyAzureNodesNetworkNetworkSecurityRuleInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: "azure.cloudify_azure.resources.network.networksecurityrule.create"
			delete?: "azure.cloudify_azure.resources.network.networksecurityrule.delete"
			...
		}
		...
	}

	#nodeTypeCloudifyAzureNodesNetworkNetworkSecurityRuleProperties: {
		api_version?:                 #cloudifyStringOrGetInput
		name?:                        #cloudifyStringOrGetInput
		resource_group_name?:         #cloudifyStringOrGetInput
		network_security_group_name?: #cloudifyStringOrGetInput
		location?:                    #cloudifyStringOrGetInput

		// Specifies a dictionary of one or more name and value pairs that
		// describe a tag
		tags?: {
			...
		}
		resource_config?:       #cloudifyDatatypesAzureNetworkNetworkSecurityRuleConfig
		use_external_resource?: #cloudifyBooleanOrGetInput
		retry_after?:           #cloudifyIntegerOrGetInput
		azure_config?:          #cloudifyDatatypesAzureConfig
		client_config?:         #cloudifyDatatypesAzureConfig
		...
	}

	#nodeTypeCloudifyAzureNodesNetworkPublicIPAddressInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: "azure.cloudify_azure.resources.network.publicipaddress.create"
			start?:  "azure.cloudify_azure.resources.network.publicipaddress.start"
			delete?: "azure.cloudify_azure.resources.network.publicipaddress.delete"
			...
		}
		...
	}

	#nodeTypeCloudifyAzureNodesNetworkPublicIPAddressProperties: {
		api_version?:         #cloudifyStringOrGetInput
		name?:                #cloudifyStringOrGetInput
		resource_group_name?: #cloudifyStringOrGetInput
		location?:            #cloudifyStringOrGetInput

		// Specifies a dictionary of one or more name and value pairs that
		// describe a tag
		tags?: {
			...
		}
		resource_config?:       #cloudifyDatatypesAzureNetworkPublicIPAddressConfig
		use_external_resource?: #cloudifyBooleanOrGetInput
		retry_after?:           #cloudifyIntegerOrGetInput
		azure_config?:          #cloudifyDatatypesAzureConfig
		client_config?:         #cloudifyDatatypesAzureConfig
		...
	}

	#nodeTypeCloudifyAzureNodesNetworkRouteInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: "azure.cloudify_azure.resources.network.route.create"
			delete?: "azure.cloudify_azure.resources.network.route.delete"
			...
		}
		...
	}

	#nodeTypeCloudifyAzureNodesNetworkRouteProperties: {
		api_version?:         #cloudifyStringOrGetInput
		name?:                #cloudifyStringOrGetInput
		resource_group_name?: #cloudifyStringOrGetInput
		route_table_name?:    #cloudifyStringOrGetInput
		location?:            #cloudifyStringOrGetInput

		// Specifies a dictionary of one or more name and value pairs that
		// describe a tag
		tags?: {
			...
		}
		resource_config?:       #cloudifyDatatypesAzureNetworkRouteConfig
		use_external_resource?: #cloudifyBooleanOrGetInput
		retry_after?:           #cloudifyIntegerOrGetInput
		azure_config?:          #cloudifyDatatypesAzureConfig
		client_config?:         #cloudifyDatatypesAzureConfig
		...
	}

	#nodeTypeCloudifyAzureNodesNetworkRouteTableInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: "azure.cloudify_azure.resources.network.routetable.create"
			delete?: "azure.cloudify_azure.resources.network.routetable.delete"
			...
		}
		...
	}

	#nodeTypeCloudifyAzureNodesNetworkRouteTableProperties: {
		api_version?:         #cloudifyStringOrGetInput
		name?:                #cloudifyStringOrGetInput
		resource_group_name?: #cloudifyStringOrGetInput
		"location:"?:         #cloudifyStringOrGetInput

		// Specifies a dictionary of one or more name and value pairs that
		// describe a tag
		tags?: {
			...
		}
		resource_config?:       #cloudifyDatatypesAzureNetworkRouteTableConfig
		use_external_resource?: #cloudifyBooleanOrGetInput
		retry_after?:           #cloudifyIntegerOrGetInput
		azure_config?:          #cloudifyDatatypesAzureConfig
		client_config?:         #cloudifyDatatypesAzureConfig
		...
	}

	#nodeTypeCloudifyAzureNodesNetworkSubnetInterfaces: {
		"cloudify.interfaces.lifecycle"?: _
		...
	}

	#nodeTypeCloudifyAzureNodesNetworkSubnetProperties: {
		api_version?:          #cloudifyStringOrGetInput
		name?:                 #cloudifyStringOrGetInput
		resource_group_name?:  #cloudifyStringOrGetInput
		virtual_network_name?: #cloudifyStringOrGetInput
		location?:             #cloudifyStringOrGetInput

		// Specifies a dictionary of one or more name and value pairs that
		// describe a tag
		tags?:                  _
		resource_config?:       #cloudifyDatatypesAzureNetworkSubnetConfig
		use_external_resource?: #cloudifyBooleanOrGetInput
		retry_after?:           #cloudifyIntegerOrGetInput
		azure_config?:          #cloudifyDatatypesAzureConfig
		client_config?:         #cloudifyDatatypesAzureConfig
		...
	}

	#nodeTypeCloudifyAzureNodesNetworkVirtualNetworkInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: "azure.cloudify_azure.resources.network.virtualnetwork.create"
			delete?: "azure.cloudify_azure.resources.network.virtualnetwork.delete"
			...
		}
		...
	}

	#nodeTypeCloudifyAzureNodesNetworkVirtualNetworkProperties: {
		api_version?:         #cloudifyStringOrGetInput
		name?:                #cloudifyStringOrGetInput
		resource_group_name?: #cloudifyStringOrGetInput
		location?:            #cloudifyStringOrGetInput

		// Specifies a dictionary of one or more name and value pairs that
		// describe a tag
		tags?: {
			...
		}
		resource_config?:       #cloudifyDatatypesAzureNetworkVirtualNetworkConfig
		use_external_resource?: #cloudifyBooleanOrGetInput
		retry_after?:           #cloudifyIntegerOrGetInput
		azure_config?:          #cloudifyDatatypesAzureConfig
		client_config?:         #cloudifyDatatypesAzureConfig
		...
	}

	#nodeTypeCloudifyAzureNodesPlanInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "azure.cloudify_azure.resources.app_service.plan.create"
				inputs?: {
					name?:           #cloudifyStringOrGetInput
					resource_group?: #cloudifyStringOrGetInput
					sku?:            #cloudifyStringOrGetInput
					azure_config?:   #cloudifyDatatypesAzureConfig
					client_config?:  #cloudifyDatatypesAzureConfig
					...
				}
				...
			}
			delete?: {
				implementation?: "azure.cloudify_azure.resources.app_service.plan.delete"
				...
			}
			...
		}
		...
	}

	#nodeTypeCloudifyAzureNodesPlanProperties: {
		name!:           #cloudifyStringOrGetInput
		resource_group!: #cloudifyStringOrGetInput
		sku?:            #cloudifyStringOrGetInput
		azure_config?:   #cloudifyDatatypesAzureConfig
		client_config?:  #cloudifyDatatypesAzureConfig

		// Indicate whether the resource exists or if Cloudify should
		// create the resource
		use_external_resource?: bool
		...
	}

	#nodeTypeCloudifyAzureNodesPublishingUserInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "azure.cloudify_azure.resources.app_service.publishing_user.set_user"
				inputs?: {
					user_details?: {
						...
					}
					azure_config?:  #cloudifyDatatypesAzureConfig
					client_config?: #cloudifyDatatypesAzureConfig
					...
				}
				...
			}
			...
		}
		...
	}

	#nodeTypeCloudifyAzureNodesPublishingUserProperties: {
		// User details including location, name, kind, user_name,...
		user_details!: {
			...
		}
		azure_config?:  #cloudifyDatatypesAzureConfig
		client_config?: #cloudifyDatatypesAzureConfig
		...
	}

	#nodeTypeCloudifyAzureNodesResourceGroupInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: "azure.cloudify_azure.resources.resourcegroup.create"
			delete?: "azure.cloudify_azure.resources.resourcegroup.delete"
			...
		}
		...
	}

	#nodeTypeCloudifyAzureNodesResourceGroupProperties: {
		api_version?: #cloudifyStringOrGetInput
		name?:        #cloudifyStringOrGetInput
		location?:    #cloudifyStringOrGetInput

		// Specifies a dictionary of one or more name and value pairs that
		// describe a tag
		tags?: {
			...
		}
		use_external_resource?: #cloudifyBooleanOrGetInput
		retry_after?:           #cloudifyIntegerOrGetInput
		azure_config?:          #cloudifyDatatypesAzureConfig
		client_config?:         #cloudifyDatatypesAzureConfig
		...
	}

	#nodeTypeCloudifyAzureNodesStorageDataDiskProperties: {
		name?:                  #cloudifyStringOrGetInput
		location?:              #cloudifyStringOrGetInput
		use_external_resource?: #cloudifyBooleanOrGetInput
		retry_after?:           #cloudifyIntegerOrGetInput
		resource_config?:       #cloudifyDatatypesAzureStorageDataDiskConfig
		azure_config?:          #cloudifyDatatypesAzureConfig
		client_config?:         #cloudifyDatatypesAzureConfig
		...
	}

	#nodeTypeCloudifyAzureNodesStorageDataDisktInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: "azure.cloudify_azure.resources.storage.disk.create_data_disk"
			delete?: "azure.cloudify_azure.resources.storage.disk.delete_data_disk"
			...
		}
		...
	}

	#nodeTypeCloudifyAzureNodesStorageFileShareInterfaces: {
		"cloudify.interfaces.lifecycle"?: _
		...
	}

	#nodeTypeCloudifyAzureNodesStorageFileShareProperties: {
		name?:                  #cloudifyStringOrGetInput
		location?:              #cloudifyStringOrGetInput
		use_external_resource?: #cloudifyBooleanOrGetInput
		retry_after?:           #cloudifyIntegerOrGetInput
		resource_config?:       #cloudifyDatatypesAzureStorageFileShareConfig
		azure_config?:          #cloudifyDatatypesAzureConfig
		client_config?:         #cloudifyDatatypesAzureConfig
		...
	}

	#nodeTypeCloudifyAzureNodesStorageStorageAccountInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: "azure.cloudify_azure.resources.storage.storageaccount.create"
			...
		}
		...
	}

	#nodeTypeCloudifyAzureNodesStorageStorageAccountProperties: {
		api_version?:         #cloudifyStringOrGetInput
		name?:                #cloudifyStringOrGetInput
		resource_group_name?: #cloudifyStringOrGetInput
		location?:            #cloudifyStringOrGetInput

		// Specifies a dictionary of one or more name and value pairs that
		// describe a tag
		tags?: {
			...
		}
		sku?:                   #cloudifyStringOrGetInput
		resource_config?:       #cloudifyDatatypesAzureStorageStorageAccountConfig
		use_external_resource?: #cloudifyBooleanOrGetInput
		retry_after?:           #cloudifyIntegerOrGetInput
		azure_config?:          #cloudifyDatatypesAzureConfig
		client_config?:         #cloudifyDatatypesAzureConfig
		...
	}

	#nodeTypeCloudifyAzureNodesWebAppInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "azure.cloudify_azure.resources.app_service.webapp.create"
				inputs?:         _
				...
			}
			delete?: {
				implementation?: "azure.cloudify_azure.resources.app_service.webapp.delete"
				...
			}
			...
		}
		...
	}

	#nodeTypeCloudifyAzureNodesWebAppProperties: {
		name!:           #cloudifyStringOrGetInput
		resource_group!: #cloudifyStringOrGetInput
		app_config?:     #cloudifyStringOrGetInput
		azure_config?:   #cloudifyDatatypesAzureConfig
		client_config?:  #cloudifyDatatypesAzureConfig
		...
	}

	#nodeTypeCloudifyGCPNodesInstanceInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			configure?: {
				implementation?: "gcp_plugin.cloudify_gcp.compute.instance.create"
				inputs?: {
					startup_script?: string
					external_ip?:    bool
					instance_type?:  string
					image_id?:       string
					name?:           string
					zone?:           string
					scopes?: [...string]
					tags?:           string
					can_ip_forward?: bool
					additional_settings?: {
						...
					}
					...
				}
				...
			}
			start?: {
				implementation?: "gcp_plugin.cloudify_gcp.compute.instance.start"
				inputs?: {
					name?: string
					...
				}
				...
			}
			delete?: {
				implementation?: "gcp_plugin.cloudify_gcp.compute.instance.delete"
				inputs?: {
					name?: string
					zone?: string
					...
				}
				...
			}
			...
		}
		...
	}

	#nodeTypeCloudifyGCPNodesInstanceProperties: matchN(3, [#gcpExternalResource & {
		...
	}, #gcpResourceId & {
		...
	}, {
		// A dictionary of values to pass to authenticate with the GCP
		// API.
		gcp_config?: {
			...
		}

		// Tells the deployment to use the public IP (if available) of the
		// resource
		// for Cloudify Agent connections
		use_public_ip?: bool

		// The ID of the image in your GCP account.
		image_id?: string

		// The instance's type. All available instance types can be found
		// here:
		// https://cloud.google.com/compute/docs/machine-types
		instance_type?: string

		// Optional instance name. By default it will be instance id.
		name?: string

		// Optional zone name. If not given, this instance will be
		// deployedin default zone.
		zone?: string

		// Optional tags. If not given, this instance will have a tag only
		// with
		// its name.
		tags?: string

		// Disable project-wide ssh keys for this Instance
		block_project_ssh_keys?: bool

		// Is the VM allowed to send packets with source address different
		// to its own?
		can_ip_forward?: bool

		// Optional scopes. If not will set by default:
		// 'https://www.googleapis.com/auth/devstorage.read_write',
		// 'https://www.googleapis.com/auth/logging.write'
		scopes?: [...string]

		// A script which will be run when the Instance is first started
		// example:
		// type: string
		// script: |
		// yum install some stuff
		// systemctl start it
		// or:
		// type: file
		// script: <path to script file>
		startup_script?: string

		// Should the Instance be created with an externally-accessible
		// IP address. This will be an ephemeral IP.
		// If you would like to use an IP address which can be transferred
		// to another Instance then connect this Instance to an `Address`
		// node using the
		// `cloudify.gcp.relationships.instance_connected_to_ip`
		// relationship.
		external_ip?: bool

		// Additional instance settings.
		additional_settings?: {
			...
		}
		...
	}])

	#nodeTypeCloudifyGCPProjectInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "gcp_plugin.cloudify_gcp.admin.projects.create"
				...
			}
			delete?: {
				implementation?: "gcp_plugin.cloudify_gcp.admin.projects.delete"
				...
			}
			...
		}
		...
	}

	#nodeTypeCloudifyGCPProjectProperties: matchN(3, [#gcpExternalResource & {
		...
	}, #gcpResourceId & {
		...
	}, {
		// A dictionary of values to pass to authenticate with the GCP
		// API.
		gcp_config?: {
			...
		}

		// Optional project name. By default it will be instance id.
		name?: string
		...
	}])

	#nodeTypeCloudifyNodesCloudInitCloudConfigInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "cloudinit.cloudify_cloudinit.tasks.update"
				...
			}
			configure?: {
				implementation?: "cloudinit.cloudify_cloudinit.tasks.update"
				...
			}
			start?: {
				implementation?: "cloudinit.cloudify_cloudinit.tasks.update"
				...
			}
			stop?: {
				implementation?: "cloudinit.cloudify_cloudinit.tasks.update"
				...
			}
			delete?: {
				implementation?: "cloudinit.cloudify_cloudinit.tasks.delete"
				...
			}
			...
		}
		...
	}

	#nodeTypeCloudifyNodesCloudInitCloudConfigProperties: {
		header?:        #cloudifyStringOrGetInput
		encode_base64?: #cloudifyBooleanOrGetInput
		resource_config?: {
			...
		}
		...
	}

	#nodeTypeCloudifyNodesDeploymentProxyInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "cfy_util.cloudify_deployment_proxy.tasks.upload_blueprint"
				...
			}
			configure?: {
				implementation?: _|_
				...
			}
			start?: {
				implementation?: "cfy_util.cloudify_deployment_proxy.tasks.execute_start"
				inputs?: {
					workflow_id?: string

					// How long (in seconds) to wait for execution to finish before
					// timing out
					timeout?: int

					// Polling interval (seconds)
					interval?: int
					...
				}
				...
			}
			stop?: {
				implementation?: "cfy_util.cloudify_deployment_proxy.tasks.execute_start"
				inputs?: {
					workflow_id?:     string
					resource_config?: #cloudifyDatatypesDeploymentProxy
					...
				}
				...
			}
			delete?: {
				implementation?: "cfy_util.cloudify_deployment_proxy.tasks.delete_deployment"
				...
			}
			...
		}
		...
	}

	#nodeTypeCloudifyNodesDeploymentProxyProperties: {
		resource_config?: #cloudifyDatatypesDeploymentProxy

		// Client configuration, if empty will be reused manager client:
		// host: Host of Cloudify's management machine.
		// port: Port of REST API service on management machine.
		// protocol: Protocol of REST API service on management machine,
		// defaults to http.
		// api_version: version of REST API service on management machine.
		// headers: Headers to be added to request.
		// query_params: Query parameters to be added to the request.
		// cert: Path to a copy of the server's self-signed certificate.
		// trust_all: if `False`, the server's certificate
		// (self-signed or not) will be verified.
		// username: Cloudify User username.
		// password: Cloudify User password.
		// token: Cloudify User token.
		// tenant: Cloudify Tenant name.
		client?: {
			host?:     string
			username?: string
			password?: string
			tenant?:   string
			...
		}

		// Optional, list of plugins for upload.
		// wagon_path: Url for plugin wagon file.
		// plugin_yaml_path: Url for plugin yaml file.
		plugins?: [...string]

		// Optional, dictionary of secrets for set before run deployments.
		secrets?: {
			...
		}
		...
	}

	#nodeTypeCloudifyNodesFTPInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "cfy_ftp.cloudify_ftp.tasks.create"
				inputs?: {
					resource_config?: #cloudifyDatatypesFtpAuth

					// list files from blueprint to upload
					raw_files?: {
						...
					}

					// list files with content from blueprint to upload
					files?: {
						...
					}
					...
				}
				...
			}
			delete?: {
				implementation?: "cfy_ftp.cloudify_ftp.tasks.delete"
				inputs?:         _
				...
			}
			...
		}
		...
	}

	#nodeTypeCloudifyNodesFTPProperties: {
		resource_config?: #cloudifyDatatypesFtpAuth

		// list files from blueprint to upload
		raw_files?: {
			...
		}

		// list files with content from blueprint to upload
		files?: {
			...
		}
		...
	}

	#nodeTypeCloudifyNodesFileInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "cfy_files.cloudify_files.tasks.create"
				...
			}
			delete?: {
				implementation?: "cfy_files.cloudify_files.tasks.delete"
				...
			}
			...
		}
		...
	}

	#nodeTypeCloudifyNodesFileProperties: {
		resource_config?: #cloudifyDatatypesFile
		...
	}

	#nodeTypeCloudifyNodesNodeInstanceProxyProperties: matchN(2, [#nodeTypeCloudifyNodesDeploymentProxyProperties & {
		...
	}, {
		resource_config?: #cloudifyDatatypesNodeInstanceProxy
		...
	}])

	#nodeTypeCloudifyNodesRSAKeyInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "keys.cloudify_ssh_key.operations.create"
				inputs?:         _
				...
			}
			delete?: {
				implementation?: "keys.cloudify_ssh_key.operations.delete"
				...
			}
			...
		}
		...
	}

	#nodeTypeCloudifyNodesRSAKeyProperties: {
		use_secret_store?:     #cloudifyBooleanOrGetInput
		use_secrets_if_exist?: #cloudifyBooleanOrGetInput
		key_name?:             #cloudifyStringOrGetInput
		resource_config?:      #cloudifyDatatypesKey
		...
	}

	#nodeTypeCloudifyNodesSecretsReaderInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "secrets.cloudify_secrets.tasks.read"
				...
			}
			...
		}
		"cloudify.interfaces.operations"?: {
			update?: {
				implementation?: "secrets.cloudify_secrets.tasks.read"
				...
			}
			...
		}
		...
	}

	#nodeTypeCloudifyNodesSecretsReaderProperties: {
		keys?: [...string]
		variant?:   #cloudifyStringOrGetInput
		separator?: #cloudifyStringOrGetInput
		...
	}

	#nodeTypeCloudifyNodesSecretsWriterInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "secrets.cloudify_secrets.tasks.create"
				...
			}
			delete?: {
				implementation?: "secrets.cloudify_secrets.tasks.delete"
				...
			}
			...
		}
		"cloudify.interfaces.operations"?: {
			update?: {
				implementation?: "secrets.cloudify_secrets.tasks.update"
				...
			}
			...
		}
		...
	}

	#nodeTypeCloudifyNodesSecretsWriterProperties: {
		entries?: {
			...
		}
		do_not_delete?: #cloudifyBooleanOrGetInput
		variant?:       #cloudifyStringOrGetInput
		separator?:     #cloudifyStringOrGetInput
		...
	}

	#nodeTypeCloudifyRestBunchRequestsInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "rest.cloudify_rest.tasks.bunch_execute"
				inputs?: {
					auth?: {
						...
					}
					templates?: {
						...
					}
					...
				}
				...
			}
			configure?: {
				implementation?: "rest.cloudify_rest.tasks.bunch_execute"
				inputs?: {
					auth?: {
						...
					}
					templates?: {
						...
					}
					...
				}
				...
			}
			start?: {
				implementation?: "rest.cloudify_rest.tasks.bunch_execute"
				inputs?: {
					auth?: {
						...
					}
					templates?: {
						...
					}
					...
				}
				...
			}
			stop?: {
				implementation?: "rest.cloudify_rest.tasks.bunch_execute"
				inputs?: {
					auth?: {
						...
					}
					templates?: {
						...
					}
					...
				}
				...
			}
			delete?: {
				implementation?: "rest.cloudify_rest.tasks.bunch_execute"
				inputs?: {
					auth?: {
						...
					}
					templates?: {
						...
					}
					...
				}
				...
			}
			...
		}
		...
	}

	#nodeTypeCloudifyRestBunchRequestsProperties: {
		// list of hosts name or IP addresses of Rest Servers
		hosts?: [...string]

		// host name or IP addresses of Rest Servers
		// if list of hosts is not needed single host can be provided by
		// this
		// property. NOTE: the 'hosts' property overwrite the 'host'
		// property
		host?: [...string]
		port?:    #cloudifyIntegerOrGetInput
		ssl?:     #cloudifyBooleanOrGetInput
		verify?:  #cloudifyBooleanOrGetInput
		cert?:    #cloudifyStringOrGetInput
		timeout?: #cloudifyIntegerOrGetInput

		// List of proxies.
		proxies?: {
			...
		}

		// Template parameters. Default is empty dictionary.
		params?: {
			...
		}
		...
	}

	#nodeTypeCloudifyRestRequestsInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "rest.cloudify_rest.tasks.execute"
				inputs?:         #restTemplateInputs
				...
			}
			configure?: {
				implementation?: "rest.cloudify_rest.tasks.execute"
				inputs?:         #restTemplateInputs
				...
			}
			start?: {
				implementation?: "rest.cloudify_rest.tasks.execute"
				inputs?:         #restTemplateInputs
				...
			}
			stop?: {
				implementation?: "rest.cloudify_rest.tasks.execute"
				inputs?:         #restTemplateInputs
				...
			}
			delete?: {
				implementation?: "rest.cloudify_rest.tasks.execute"
				inputs?:         #restTemplateInputs
				...
			}
			...
		}
		...
	}

	#nodeTypeCloudifyRestRequestsProperties: {
		// list of hosts name or IP addresses of Rest Servers
		hosts?: [...string]

		// host name or IP addresses of Rest Servers
		// if list of hosts is not needed single host can be provided by
		// this
		// property. NOTE: the 'hosts' property overwrite the 'host'
		// property
		host?: [...string]
		port?:    #cloudifyIntegerOrGetInput
		ssl?:     #cloudifyBooleanOrGetInput
		verify?:  #cloudifyBooleanOrGetInput
		cert?:    #cloudifyStringOrGetInput
		timeout?: #cloudifyIntegerOrGetInput

		// List of proxies.
		proxies?: {
			...
		}

		// Template parameters. Default is empty dictionary.
		params?: {
			...
		}
		...
	}

	#nodeTypeCloudifyTerminalRawInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "terminal.cloudify_terminal.tasks.run"
				inputs?: {
					...
				}
				...
			}
			configure?: {
				implementation?: "terminal.cloudify_terminal.tasks.run"
				inputs?: {
					...
				}
				...
			}
			start?: {
				implementation?: "terminal.cloudify_terminal.tasks.run"
				inputs?: {
					...
				}
				...
			}
			stop?: {
				implementation?: "terminal.cloudify_terminal.tasks.run"
				inputs?: {
					...
				}
				...
			}
			delete?: {
				implementation?: "terminal.cloudify_terminal.tasks.run"
				inputs?: {
					...
				}
				...
			}
			...
		}
		...
	}

	#nodeTypeCloudifyTerminalRawProperties: {
		terminal_auth?: #cloudifyDatatypesTerminalAuth
		...
	}

	#nodeTypeDockerAnsiblePlaybookInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			precreate?: {
				implementation?: "docker.cloudify_docker.ansible.set_playbook_config"
				inputs?: {
					ansible_playbook_executable_path?: string
					playbook_source_path?:             string
					playbook_path?:                    string
					site_yaml_path?:                   string
					save_playbook?:                    bool
					remerge_sources?:                  bool
					sources?: {
						...
					}
					run_data?: {
						...
					}
					sensitive_keys?: [...string]
					options_config?: {
						...
					}
					ansible_env_vars?: {
						...
					}
					debug_level?:     int
					additional_args?: string
					...
				}
				...
			}
			create?: {
				implementation?: "docker.cloudify_docker.ansible.create_ansible_playbook"
				...
			}
			delete?: {
				implementation?: "docker.cloudify_docker.ansible.remove_ansible_playbook"
				...
			}
			...
		}
		...
	}

	#nodeTypeDockerAnsiblePlaybookProperties: {
		// A full path to your ansible_playbook executable if user don't
		// want to
		// use the included version of executable in the plugin
		ansible_playbook_executable_path?: string

		// A full path/URL that contain playbook specified in
		// playbook_path
		// or site_yaml_path.
		playbook_source_path?: string

		// A path to your `site.yaml` or `main.yaml` in your
		// Ansible Playbook relative to blueprint or playbook_source_path
		// if playbook_source_path is URL to archive File relative inside
		// the archive.
		playbook_path?: string

		// DEPRECATED.
		// A path to your `site.yaml` or `main.yaml` in your
		// Ansible Playbook relative to blueprint or playbook_source_path
		// if playbook_source_path is URL to archive File relative inside
		// the archive.
		site_yaml_path?: string

		// A list of string paths blueprint resources that you
		// would like to download to the playbook directory.
		// If you use this variable, you must list all of the paths
		// that you expect to download.
		additional_playbook_files?: [...string]

		// Your Inventory sources. Either YAML or a path to a file.
		// If not provided the inventory will be take from the `sources`
		// runtime property.
		sources?: {
			...
		}

		// Variable values.
		run_data?: {
			...
		}

		// keys that you want us to obscure
		sensitive_keys?: [...string]

		// Command-line options, such as `tags` or `skip_tags`.
		options_config?: {
			...
		}

		// A dictionary of environment variables to set.
		ansible_env_vars?: {
			ANSIBLE_HOST_KEY_CHECKING?:             "True" | "False"
			ANSIBLE_INVALID_TASK_ATTRIBUTE_FAILED?: "True" | "False"
			...
		}

		// Debug level
		debug_level?: int

		// Additional args that you want to use, for example, '-c local'.
		additional_args?: string

		// Save playbook after action
		save_playbook?: bool

		// update sources on target node
		remerge_sources?: bool

		// A boolean value, `true` or `false` whether
		// to assume the user privileges.
		ansible_become?: bool
		docker_machine?: #dockerMachine
		...
	}

	#nodeTypeDockerContainerFilesInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "docker.cloudify_docker.tasks.prepare_container_files"
				...
			}
			delete?: {
				implementation?: "docker.cloudify_docker.tasks.remove_container_files"
				...
			}
			...
		}
		...
	}

	#nodeTypeDockerContainerFilesProperties: {
		// Docker Container Files type
		resource_config?: null | bool | number | string | [...] | {
			// Docker Machine IP,User,Private_key
			docker_machine?: {
				docker_machine?: #dockerMachine

				// Files location that will be mapped to container
				source?: string

				// Location to extract the files into,
				// that will be mapped to container volume later
				destination?: string

				// More files to add to source before it goes to destination
				extra_files?: string

				// special case for ansible sources
				ansible_sources?: {
					...
				}

				// special case for terraform sources
				terraform_sources?: {
					...
				}
				...
			}

			// Files location that will be mapped to container
			source?: string

			// Location to extract the files into,
			// that will be mapped to container volume later
			destination?: string

			// More files to add to source before it goes to destination
			extra_files?: [...string]

			// special case for ansible sources
			ansible_sources?: {
				...
			}

			// special case for terraform sources
			terraform_sources?: {
				...
			}
			...
		}
		...
	}

	#nodeTypeDockerContainerInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "docker.cloudify_docker.tasks.create_container"
				...
			}
			stop?: {
				implementation?: "docker.cloudify_docker.tasks.remove_container"
				inputs?: {
					stop_command?: string | {
						...
					}
					...
				}
				...
			}
			delete?: {
				implementation?: "docker.cloudify_docker.tasks.remove_container"
				...
			}
			...
		}
		...
	}

	#nodeTypeDockerContainerProperties: {
		client_config?: #dockerClientConfig

		// Docker Container type
		resource_config?: {
			image_tag?: #cloudifyStringOrGetInput

			// dict of arguments to pass to container when run
			// check this URL for details: https://tinyurl.com/v8url54
			container_args?: {
				...
			}
			...
		}
		...
	}

	#nodeTypeDockerContainersInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "docker.cloudify_docker.tasks.list_containers"
				...
			}
			...
		}
		...
	}

	#nodeTypeDockerContainersProperties: {
		client_config?: #dockerClientConfig
		...
	}

	#nodeTypeDockerHostDetailsInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "docker.cloudify_docker.tasks.list_host_details"
				...
			}
			...
		}
		...
	}

	#nodeTypeDockerHostDetailsProperties: {
		client_config?: #dockerClientConfig
		...
	}

	#nodeTypeDockerHostInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "docker.cloudify_docker.tasks.install_docker"
				...
			}
			delete?: {
				implementation?: "docker.cloudify_docker.tasks.uninstall_docker"
				...
			}
			...
		}
		...
	}

	#nodeTypeDockerHostProperties: {
		docker_machine?:  #dockerMachine
		resource_config?: #dockerInstallationConfig
		...
	}

	#nodeTypeDockerImageInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "docker.cloudify_docker.tasks.build_image"
				...
			}
			delete?: {
				implementation?: "docker.cloudify_docker.tasks.remove_image"
				...
			}
			...
		}
		...
	}

	#nodeTypeDockerImageProperties: {
		client_config?: #dockerClientConfig

		// Docker Image type
		resource_config?: {
			image_content?: #cloudifyStringOrGetInput
			tag?:           #cloudifyStringOrGetInput
			...
		}
		...
	}

	#nodeTypeDockerImagesInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "docker.cloudify_docker.tasks.list_images"
				...
			}
			...
		}
		...
	}

	#nodeTypeDockerImagesProperties: {
		client_config?: #dockerClientConfig
		...
	}

	#nodeTypeDockerTerraformModuleInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "docker.cloudify_docker.terraform.prepare_terraform_files"
				...
			}
			delete?: {
				implementation?: "docker.cloudify_docker.terraform.remove_terraform_files"
				...
			}
			...
		}
		...
	}

	#nodeTypeDockerTerraformModuleProperties: {
		docker_machine?: #dockerMachine

		// Terraform Plugins to install
		terraform_plugins!: [...string]
		resource_config!: {
			source!: matchN(1, [string, {
				// A path, or the URL of a ZIP or Git repository. If this is a
				// path, then it must be relative to the blueprint's root.
				location!: string

				// The username to authenticate with basic auth.
				username?: string

				// The username to authenticate with basic auth.
				password?: string
				...
			}])

			// If a backend is not defined in source,
			// and you want to use a specific backend, define that here.
			backend?: {
				// Some name.
				name?: string

				// Should be a dictionary of key/values.
				options?: {
					...
				}
				...
			}

			// A dictionary of variables.
			variables?: {
				...
			}

			// A dictionary of environment variables.
			environment_variables?: {
				...
			}
			...
		}
		...
	}

	#nodeTypeHelmBinaryProperties: {
		helm_config?:           #cloudifyDatatypesHelmConfig
		use_existing_resource?: #cloudifyBooleanOrGetInput
		installation_source?:   #cloudifyStringOrGetInput
		...
	}

	#nodeTypeHelmReleaseInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			start?: {
				implementation?: "helm.cloudify_helm.tasks.install_release"
				inputs?: {
					flags?: #cloudifyDatatypesHelmSetFlagsList
					...
				}
				...
			}
			delete?: {
				implementation?: "helm.cloudify_helm.tasks.uninstall_release"
				inputs?: {
					flags?: #cloudifyDatatypesHelmSetFlagsList
					...
				}
				...
			}
			...
		}
		...
	}

	#nodeTypeHelmReleaseProperties: {
		helm_config?:           #cloudifyDatatypesHelmConfig
		use_external_resource?: #cloudifyBooleanOrGetInput
		client_config!:         #cloudifyDatatypesHelmClientConfig
		resource_config!:       #cloudifyDatatypesHelmReleaseConfig
		...
	}

	#nodeTypeHelmRepoInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			start?: {
				implementation?: "helm.cloudify_helm.tasks.add_repo"
				inputs?: {
					flags?: #cloudifyDatatypesHelmSetFlagsList
					...
				}
				...
			}
			delete?: {
				implementation?: "helm.cloudify_helm.tasks.remove_repo"
				inputs?: {
					flags?: #cloudifyDatatypesHelmSetFlagsList
					...
				}
				...
			}
			...
		}
		...
	}

	#nodeTypeHelmRepoProperties: {
		helm_config?:           #cloudifyDatatypesHelmConfig
		use_external_resource?: #cloudifyBooleanOrGetInput
		resource_config?:       #cloudifyDatatypesHelmRepoConfig
		...
	}

	#nodeTypeKubernetesNodesMasterProperties: {
		configuration?:  #kubernetesTypesConfigurationVariant
		authentication?: #kubernetesTypesAuthenticationVariant
		...
	}

	#nodeTypeKubernetesResourcesBlueprintDefinedResource: matchN(2, [#nodeTypeKubernetesResourcesResourceWithValidateStatus & {
		...
	}, {
		use_external_resource?: #cloudifyBooleanOrGetInput
		definition?:            #kubernetesTypesResourceDefinition

		// API options depending on API operations execution
		options?: {
			...
		}
		...
	}])

	#nodeTypeKubernetesResourcesBlueprintDefinedResourceInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: #cloudifyStringOrGetInput
				...
			}
			poststart?: {
				implementation?: #cloudifyStringOrGetInput
				...
			}
			update?: {
				implementation?: #cloudifyStringOrGetInput
				...
			}
			delete?: {
				implementation?: #cloudifyStringOrGetInput
				...
			}
			...
		}
		...
	}

	#nodeTypeKubernetesResourcesClusterRoleBindingProperties: matchN(2, [#nodeTypeKubernetesResourcesBlueprintDefinedResource & {
		...
	}, {
		definition?: #kubernetesTypesRoleBindingDefinitio
		...
	}])

	// Definition of cluster role using native Kubernetes YAML spec
	#nodeTypeKubernetesResourcesClusterRoleProperties: matchN(2, [#nodeTypeKubernetesResourcesRoleProperties & {
		...
	}, {
		definition?: #kubernetesTypesClusterRoleDefinitio
		...
	}])

	#nodeTypeKubernetesResourcesConfigMapProperties: matchN(2, [#nodeTypeKubernetesResourcesBlueprintDefinedResource & {
		...
	}, {
		definition?: #kubernetesTypesConfigClassResourceDefinition
		...
	}])

	#nodeTypeKubernetesResourcesCustomBlueprintDefinedResourceInterfaces: matchN(2, [#nodeTypeKubernetesResourcesBlueprintDefinedResourceInterfaces & {
		...
	}, {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: #cloudifyStringOrGetInput
				...
			}
			delete?: {
				implementation?: #cloudifyStringOrGetInput
				...
			}
			...
		}
		...
	}])

	#nodeTypeKubernetesResourcesCustomBlueprintDefinedResourceProperties: matchN(2, [#nodeTypeKubernetesResourcesBlueprintDefinedResource & {
		...
	}, {
		api_mapping?: #kubernetesTypesApiMapping
		...
	}])

	#nodeTypeKubernetesResourcesCustomResourceDefinitionProperties: #nodeTypeKubernetesResourcesBlueprintDefinedResource & {
		...
	}

	#nodeTypeKubernetesResourcesDaemonSetProperties: #nodeTypeKubernetesResourcesBlueprintDefinedResource & {
		...
	}

	#nodeTypeKubernetesResourcesDeploymentProperties: matchN(2, [#nodeTypeKubernetesResourcesBlueprintDefinedResource & {
		...
	}, {
		validate_resource_status?: #cloudifyBooleanOrGetInput
		...
	}])

	#nodeTypeKubernetesResourcesFileDefinedResourceInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: #cloudifyStringOrGetInput
				...
			}
			poststart?: {
				implementation?: #cloudifyStringOrGetInput
				...
			}
			delete?: {
				implementation?: #cloudifyStringOrGetInput
				...
			}
			...
		}
		...
	}

	#nodeTypeKubernetesResourcesFileDefinedResourceProperties: matchN(2, [#nodeTypeKubernetesResourcesResourceWithValidateStatus & {
		...
	}, {
		file?:                    #kubernetesTypesFileResource
		allow_node_redefinition?: #cloudifyBooleanOrGetInput
		...
	}])

	#nodeTypeKubernetesResourcesIngressProperties: matchN(2, [#nodeTypeKubernetesResourcesBlueprintDefinedResource & {
		...
	}, {
		// Definition of resource object using native Kubernetes YAML spec
		definition?: {
			...
		}
		...
	}])

	#nodeTypeKubernetesResourcesMultipleFileDefinedResourcesInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "kubernetes.cloudify_kubernetes.tasks.multiple_file_resource_create"
				...
			}
			poststart?: {
				implementation?: "kubernetes.cloudify_kubernetes.tasks.multiple_file_resource_delete"
				...
			}
			delete?: {
				implementation?: "kubernetes.cloudify_kubernetes.tasks.custom_resource_delete"
				...
			}
			...
		}
		...
	}

	#nodeTypeKubernetesResourcesMultipleFileDefinedResourcesProperties: matchN(2, [#nodeTypeKubernetesResourcesResourceWithValidateStatus & {
		...
	}, {
		files?:                   #cloudifyStringOrGetInput
		allow_node_redefinition?: #cloudifyBooleanOrGetInput
		...
	}])

	#nodeTypeKubernetesResourcesNamespaceProperties: matchN(2, [#nodeTypeKubernetesResourcesBlueprintDefinedResource & {
		...
	}, {
		use_external_resource?: #cloudifyBooleanOrGetInput
		...
	}])

	#nodeTypeKubernetesResourcesNetworkPolicyProperties: matchN(2, [#nodeTypeKubernetesResourcesBlueprintDefinedResource & {
		...
	}, {
		// Definition of resource object using native Kubernetes YAML spec
		definition?: {
			...
		}
		...
	}])

	#nodeTypeKubernetesResourcesNodeProperties: matchN(2, [#nodeTypeKubernetesResourcesBlueprintDefinedResource & {
		...
	}, {
		use_external_resource?: #cloudifyBooleanOrGetInput
		...
	}])

	#nodeTypeKubernetesResourcesPersistentVolumeClaimProperties: matchN(2, [#nodeTypeKubernetesResourcesBlueprintDefinedResource & {
		...
	}, {
		// Definition of resource object using native Kubernetes YAML spec
		definition?: {
			...
		}
		...
	}])

	#nodeTypeKubernetesResourcesPersistentVolumeProperties: matchN(2, [#nodeTypeKubernetesResourcesBlueprintDefinedResource & {
		...
	}, {
		validate_resource_status?: #cloudifyBooleanOrGetInput
		...
	}])

	#nodeTypeKubernetesResourcesPodProperties: matchN(2, [#nodeTypeKubernetesResourcesBlueprintDefinedResource & {
		...
	}, {
		use_external_resource?: #cloudifyBooleanOrGetInput
		...
	}])

	#nodeTypeKubernetesResourcesPodSecurityPolicyProperties: matchN(2, [#nodeTypeKubernetesResourcesBlueprintDefinedResource & {
		...
	}, {
		// Definition of resource object using native Kubernetes YAML spec
		definition?: {
			...
		}
		...
	}])

	#nodeTypeKubernetesResourcesReplicaSetProperties: matchN(2, [#nodeTypeKubernetesResourcesBlueprintDefinedResource & {
		...
	}, {
		use_external_resource?: #cloudifyBooleanOrGetInput
		...
	}])

	#nodeTypeKubernetesResourcesReplicationControllerProperties: matchN(2, [#nodeTypeKubernetesResourcesBlueprintDefinedResource & {
		...
	}, {
		use_external_resource?: #cloudifyBooleanOrGetInput
		...
	}])

	#nodeTypeKubernetesResourcesResourceBase: {
		client_config?:           #kubernetesTypesClientConfig
		allow_node_redefinition?: #cloudifyBooleanOrGetInput
		...
	}

	#nodeTypeKubernetesResourcesResourceWithValidateStatus: matchN(2, [#nodeTypeKubernetesResourcesResourceBase & {
		...
	}, {
		validate_resource_status?: #cloudifyBooleanOrGetInput
		...
	}])

	#nodeTypeKubernetesResourcesRoleBinding: matchN(2, [#nodeTypeKubernetesResourcesBlueprintDefinedResource & {
		...
	}, {
		definition?: #kubernetesTypesRoleBindingDefinitio
		...
	}])

	#nodeTypeKubernetesResourcesRoleProperties: matchN(2, [#nodeTypeKubernetesResourcesBlueprintDefinedResource & {
		...
	}, {
		definition?: #kubernetesTypesRoleDefinitio
		...
	}])

	#nodeTypeKubernetesResourcesSecretProperties: matchN(2, [#nodeTypeKubernetesResourcesBlueprintDefinedResource & {
		...
	}, {
		definitions?: #kubernetesTypesSecretDefinition
		...
	}])

	#nodeTypeKubernetesResourcesServiceAccountProperties: matchN(2, [#nodeTypeKubernetesResourcesBlueprintDefinedResource & {
		...
	}, {
		definitions?: #kubernetesTypesServiceAccountDefinition
		...
	}])

	#nodeTypeKubernetesResourcesServiceProperties: matchN(2, [#nodeTypeKubernetesResourcesBlueprintDefinedResource & {
		...
	}, {
		validate_resource_status?: #cloudifyBooleanOrGetInput
		...
	}])

	#nodeTypeKubernetesResourcesStatefulSetProperties: matchN(2, [#nodeTypeKubernetesResourcesBlueprintDefinedResource & {
		...
	}, {
		// Definition of resource object using native Kubernetes YAML spec
		definition?: {
			...
		}
		...
	}])

	#nodeTypeKubernetesResourcesStorageClassProperties: matchN(2, [#nodeTypeKubernetesResourcesBlueprintDefinedResource & {
		...
	}, {
		definition?: #kubernetesTypesStorageClassResourceDefinition
		...
	}])

	#nodeTypeOpenstackFlavorInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "openstack.openstack_plugin.resources.compute.flavor.create"
				...
			}
			delete?: {
				implementation?: "openstack.openstack_plugin.resources.compute.flavor.delete"
				...
			}
			...
		}
		"cloudify.interfaces.operations"?: {
			update?: {
				implementation?: "openstack.openstack_plugin.resources.compute.flavor.update"
				inputs?: {
					args?: {
						...
					}
					...
				}
				...
			}
			list?: {
				implementation?: "openstack.openstack_plugin.resources.compute.flavor.list_flavors"
				inputs?: {
					query?: {
						...
					}
					details?: bool
					...
				}
				...
			}
			...
		}
		...
	}

	#nodeTypeOpenstackFlavorProperties: matchN(4, [#openstackExternalResource & {
		...
	}, #openstackCreateIfMissing & {
		...
	}, #openstackClientConfig & {
		...
	}, {
		resource_config?: #openstackTypesFlavor

		// key-value user configuration, according to:
		// https://developer.openstack.org/api-ref/compute/#create-extra-specs-for-a-flavor
		extra_specs?: {
			...
		}

		// List of tenants to add to flavor access
		tenants?: [...string]
		...
	}])

	#nodeTypeOpenstackFloatingIPInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "openstack.openstack_plugin.resources.network.floating_ip.create"
				...
			}
			delete?: {
				implementation?: "openstack.openstack_plugin.resources.network.floating_ip.delete"
				...
			}
			...
		}
		"cloudify.interfaces.validation"?: {
			creation?: {
				implementation?: "openstack.openstack_plugin.resources.network.floating_ip.creation_validation"
				...
			}
			...
		}
		"cloudify.interfaces.operations"?: {
			update?: {
				implementation?: "openstack.openstack_plugin.resources.network.floating_ip.update"
				inputs?: {
					args?: {
						...
					}
					...
				}
				...
			}
			list?: {
				implementation?: "openstack.openstack_plugin.resources.network.floating_ip.list_floating_ips"
				inputs?: {
					query?: {
						...
					}
					...
				}
				...
			}
			...
		}
		...
	}

	#nodeTypeOpenstackFloatingIPProperties: matchN(4, [#openstackExternalResource & {
		...
	}, #openstackCreateIfMissing & {
		...
	}, #openstackClientConfig & {
		...
	}, {
		allow_reallocation?: #cloudifyBooleanOrGetInput
		resource_config?:    #openstackTypesFloatingIP
		...
	}])

	#nodeTypeOpenstackGroupInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "openstack.openstack_plugin.resources.identity.group.create"
				...
			}
			delete?: {
				implementation?: "openstack.openstack_plugin.resources.identity.group.delete"
				...
			}
			...
		}
		"cloudify.interfaces.operations"?: {
			update?: {
				implementation?: "openstack.openstack_plugin.resources.identity.group.update"
				inputs?: {
					args?: {
						...
					}
					...
				}
				...
			}
			list?: {
				implementation?: "openstack.openstack_plugin.resources.identity.group.list_groups"
				inputs?: {
					query?: {
						...
					}
					...
				}
				...
			}
			...
		}
		...
	}

	#nodeTypeOpenstackGroupProperties: matchN(4, [#openstackExternalResource & {
		...
	}, #openstackCreateIfMissing & {
		...
	}, #openstackClientConfig & {
		...
	}, {
		resource_config?: #openstackTypesGroup
		...
	}])

	#nodeTypeOpenstackHostAggregateInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "openstack.openstack_plugin.resources.compute.host_aggregate.create"
				...
			}
			configure?: {
				implementation?: "openstack.openstack_plugin.resources.compute.host_aggregate.configure"
				...
			}
			delete?: {
				implementation?: "openstack.openstack_plugin.resources.compute.host_aggregate.delete"
				...
			}
			...
		}
		"cloudify.interfaces.operations"?: {
			update?: {
				implementation?: _|_
				inputs?: {
					args?: {
						...
					}
					...
				}
				...
			}
			list?: {
				implementation?: "openstack.openstack_plugin.resources.compute.host_aggregate.list_aggregates"
				...
			}
			add_hosts?: {
				implementation?: "openstack.openstack_plugin.resources.compute.host_aggregate.add_hosts"
				inputs?: {
					hosts?: [...string]
					...
				}
				...
			}
			remove_hosts?: {
				implementation?: "openstack.openstack_plugin.resources.compute.host_aggregate.remove_hosts"
				inputs?: {
					hosts?: [...string]
					...
				}
				...
			}
			...
		}
		...
	}

	#nodeTypeOpenstackHostAggregateProperties: matchN(4, [#openstackExternalResource & {
		...
	}, #openstackCreateIfMissing & {
		...
	}, #openstackClientConfig & {
		...
	}, {
		// Metadata key and value pairs. The maximum size for each
		// metadata key and value pair is 255 bytes
		// All keys values should be provided as string
		// Example
		// metadata:
		// ssd: 'True'
		// max_number: '1233'
		metadata?: {
			...
		}

		// list of hosts IDs, which will be a members of host aggregate
		hosts?: [...string]
		resource_config?: #openstackTypesHostAggregate
		...
	}])

	#nodeTypeOpenstackImageInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "openstack.openstack_plugin.resources.compute.image.create"
				...
			}
			start?: {
				implementation?: "openstack.openstack_plugin.resources.compute.image.start"
				...
			}
			delete?: {
				implementation?: "openstack.openstack_plugin.resources.compute.image.delete"
				...
			}
			...
		}
		"cloudify.interfaces.validation"?: {
			creation?: {
				implementation?: "openstack.openstack_plugin.resources.compute.image.creation_validation"
				...
			}
			...
		}
		"cloudify.interfaces.operations"?: {
			update?: {
				implementation?: "openstack.openstack_plugin.resources.compute.image.update"
				inputs?: {
					args?: {
						...
					}
					...
				}
				...
			}
			list?: {
				implementation?: "openstack.openstack_plugin.resources.compute.image.list_images"
				inputs?: {
					query?: {
						...
					}
					...
				}
				...
			}
			...
		}
		...
	}

	#nodeTypeOpenstackImageProperties: matchN(4, [#openstackExternalResource & {
		...
	}, #openstackCreateIfMissing & {
		...
	}, #openstackClientConfig & {
		...
	}, {
		image_url?:       #cloudifyStringOrGetInput
		resource_config?: #openstackTypesImage
		...
	}])

	#nodeTypeOpenstackKeyPairInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "openstack.openstack_plugin.resources.compute.keypair.create"
				...
			}
			delete?: {
				implementation?: "openstack.openstack_plugin.resources.compute.keypair.delete"
				...
			}
			...
		}
		"cloudify.interfaces.validation"?: {
			creation?: {
				implementation?: "openstack.openstack_plugin.resources.compute.keypair.creation_validation"
				...
			}
			...
		}
		"cloudify.interfaces.operations"?: {
			list?: {
				implementation?: "openstack.openstack_plugin.resources.compute.keypair.list_keypairs"
				...
			}
			...
		}
		...
	}

	#nodeTypeOpenstackKeyPairProperties: matchN(4, [#openstackExternalResource & {
		...
	}, #openstackCreateIfMissing & {
		...
	}, #openstackClientConfig & {
		...
	}, {
		resource_config?: #openstackTypesKeyPair
		...
	}])

	#nodeTypeOpenstackNetworkBaseProperties: matchN(3, [#openstackExternalResource & {
		...
	}, #openstackCreateIfMissing & {
		...
	}, #openstackClientConfig & {
		...
	}])

	#nodeTypeOpenstackNetworkInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "openstack.openstack_plugin.resources.network.network.create"
				...
			}
			delete?: {
				implementation?: "openstack.openstack_plugin.resources.network.network.delete"
				...
			}
			...
		}
		"cloudify.interfaces.validation"?: {
			creation?: {
				implementation?: "openstack.openstack_plugin.resources.network.network.creation_validation"
				...
			}
			...
		}
		"cloudify.interfaces.operations"?: {
			update?: {
				implementation?: "openstack.openstack_plugin.resources.network.network.update"
				inputs?: {
					args?: {
						...
					}
					...
				}
				...
			}
			list?: {
				implementation?: "openstack.openstack_plugin.resources.network.network.list_networks"
				inputs?: {
					query?: {
						...
					}
					...
				}
				...
			}
			...
		}
		...
	}

	#nodeTypeOpenstackNetworkProperties: matchN(2, [#nodeTypeOpenstackNetworkBaseProperties & {
		...
	}, {
		resource_config?: #openstackTypesNetwork
		...
	}])

	#nodeTypeOpenstackPortInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "openstack.openstack_plugin.resources.network.port.create"
				...
			}
			delete?: {
				implementation?: "openstack.openstack_plugin.resources.network.port.delete"
				...
			}
			...
		}
		"cloudify.interfaces.validation"?: {
			creation?: {
				implementation?: "openstack.openstack_plugin.resources.network.port.creation_validation"
				...
			}
			...
		}
		"cloudify.interfaces.operations"?: {
			update?: {
				implementation?: "openstack.openstack_plugin.resources.network.port.update"
				inputs?: {
					args?: {
						...
					}
					...
				}
				...
			}
			list?: {
				implementation?: "openstack.openstack_plugin.resources.network.port.list_ports"
				inputs?: {
					query?: {
						...
					}
					...
				}
				...
			}
			...
		}
		...
	}

	#nodeTypeOpenstackPortProperties: matchN(4, [#openstackExternalResource & {
		...
	}, #openstackCreateIfMissing & {
		...
	}, #openstackClientConfig & {
		...
	}, {
		fixed_ip?:        #cloudifyStringOrGetInput
		resource_config?: #openstackTypesPort
		...
	}])

	#nodeTypeOpenstackProjectInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "openstack.openstack_plugin.resources.identity.project.create"
				...
			}
			start?: {
				implementation?: "openstack.openstack_plugin.resources.identity.project.start"
				inputs?: {
					quota_dict?: {
						...
					}
					...
				}
				...
			}
			delete?: {
				implementation?: "openstack.openstack_plugin.resources.identity.project.delete"
				...
			}
			...
		}
		"cloudify.interfaces.operations"?: {
			update_project?: {
				implementation?: "openstack.openstack_plugin.resources.identity.project.update"
				inputs?: {
					args?: {
						...
					}
					...
				}
				...
			}
			get_quota?: {
				implementation?: "openstack.openstack_plugin.resources.identity.project.get_project_quota"
				...
			}
			update_quota?: {
				implementation?: "openstack.openstack_plugin.resources.identity.project.update_project_quota"
				inputs?: {
					quota?: {
						...
					}
					...
				}
				...
			}
			list?: {
				implementation?: "openstack.openstack_plugin.resources.identity.project.list_projects"
				inputs?: {
					query?: {
						...
					}
					...
				}
				...
			}
			...
		}
		"cloudify.interfaces.validation"?: {
			creation?: "openstack.openstack_plugin.resources.identity.project.creation_validation"
			...
		}
		...
	}

	#nodeTypeOpenstackProjectProperties: matchN(4, [#openstackExternalResource & {
		...
	}, #openstackCreateIfMissing & {
		...
	}, #openstackClientConfig & {
		...
	}, {
		// List of groups assigned to this project in the following
		// format:
		// { name: string, roles: [string] }
		groups?: [...string]

		// List of users assigned to this project in the following format:
		// { name: string, roles: [string] }
		users?: [...string]

		// A dictionary mapping service names to quota definitions for a
		// project
		// e.g:
		// quota:
		// compute: <quota>
		// network: <quota>
		// volume: <quota>
		quota?: {
			...
		}
		resource_config?: #openstackTypesProject
		...
	}])

	#nodeTypeOpenstackRBACPolicyProperties: matchN(2, [#openstackDataTypeId & {
		...
	}, {
		target_tenant?: #cloudifyStringOrGetInput
		object_type?:   #cloudifyStringOrGetInput
		object_id?:     #cloudifyStringOrGetInput
		action?:        #cloudifyStringOrGetInput
		...
	}])

	#nodeTypeOpenstackRecordSetInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "openstack.openstack_plugin.resources.dns_service.record_set.create"
				...
			}
			delete?: {
				implementation?: "openstack.openstack_plugin.resources.dns_service.record_set.delete"
				...
			}
			...
		}
		...
	}

	#nodeTypeOpenstackRecordSetProperties: matchN(2, [#openstackClientConfig & {
		...
	}, {
		resource_config?: #openstackRecordSetType
		...
	}])

	#nodeTypeOpenstackRoleInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "openstack.openstack_plugin.resources.identity.role.create"
				...
			}
			delete?: {
				implementation?: "openstack.openstack_plugin.resources.identity.role.delete"
				...
			}
			...
		}
		"cloudify.interfaces.operations"?: {
			update?: {
				implementation?: "openstack.openstack_plugin.resources.identity.role.update"
				inputs?: {
					args?: {
						...
					}
					...
				}
				...
			}
			list?: {
				implementation?: "openstack.openstack_plugin.resources.identity.role.list_roles"
				inputs?: {
					query?: {
						...
					}
					...
				}
				...
			}
			...
		}
		...
	}

	#nodeTypeOpenstackRoleProperties: matchN(4, [#openstackExternalResource & {
		...
	}, #openstackCreateIfMissing & {
		...
	}, #openstackClientConfig & {
		...
	}, {
		resource_config?: #openstackTypesRole
		...
	}])

	#nodeTypeOpenstackRouterInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "openstack.openstack_plugin.resources.network.router.create"
				...
			}
			start?: {
				implementation?: "openstack.openstack_plugin.resources.network.router.start"
				inputs?: {
					routes?: {
						...
					}
					...
				}
				...
			}
			stop?: {
				implementation?: "openstack.openstack_plugin.resources.network.router.stop"
				...
			}
			delete?: {
				implementation?: "openstack.openstack_plugin.resources.network.router.delete"
				...
			}
			...
		}
		"cloudify.interfaces.validation"?: {
			creation?: {
				implementation?: "openstack.openstack_plugin.resources.network.router.creation_validation"
				...
			}
			...
		}
		"cloudify.interfaces.operations"?: {
			update?: {
				implementation?: "openstack.openstack_plugin.resources.network.router.update"
				inputs?: {
					args?: {
						...
					}
					...
				}
				...
			}
			list?: {
				implementation?: "openstack.openstack_plugin.resources.network.router.list_routers"
				inputs?: {
					query?: {
						...
					}
					...
				}
				...
			}
			...
		}
		...
	}

	#nodeTypeOpenstackRouterProperties: matchN(4, [#openstackExternalResource & {
		...
	}, #openstackCreateIfMissing & {
		...
	}, #openstackClientConfig & {
		...
	}, {
		resource_config?:  #openstackTypesRouter
		external_network?: #cloudifyStringOrGetInput
		...
	}])

	#nodeTypeOpenstackSecurityGroupInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "openstack.openstack_plugin.resources.network.security_group.create"
				...
			}
			configure?: {
				implementation?: "openstack.openstack_plugin.resources.network.security_group.configure"
				inputs?: {
					security_group_rules?: [...] | {
						...
					}
					...
				}
				...
			}
			delete?: {
				implementation?: "openstack.openstack_plugin.resources.network.security_group.delete"
				...
			}
			...
		}
		"cloudify.interfaces.validation"?: {
			creation?: {
				implementation?: "openstack.openstack_plugin.resources.network.security_group.creation_validation"
				...
			}
			...
		}
		"cloudify.interfaces.operations"?: {
			update?: {
				implementation?: "openstack.openstack_plugin.resources.network.security_group.update"
				inputs?: {
					args?: {
						...
					}
					...
				}
				...
			}
			list?: {
				implementation?: "openstack.openstack_plugin.resources.network.security_group.list_security_groups"
				inputs?: {
					query?: {
						...
					}
					...
				}
				...
			}
			...
		}
		...
	}

	#nodeTypeOpenstackSecurityGroupProperties: matchN(4, [#openstackExternalResource & {
		...
	}, #openstackCreateIfMissing & {
		...
	}, #openstackClientConfig & {
		...
	}, {
		disable_default_egress_rules?: #cloudifyBooleanOrGetInput

		// List of security groups rule.
		security_group_rules?: [...string]
		resource_config?: #openstackTypesSecurityGroup
		...
	}])

	#nodeTypeOpenstackSecurityGroupRuleInterfaces: matchN(2, [#nodeTypeOpenstackSecurityGroupInterfaces & {
		...
	}, {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "openstack.openstack_plugin.resources.network.security_group_rule.create"
				...
			}
			delete?: {
				implementation?: "openstack.openstack_plugin.resources.network.security_group_rule.delete"
				...
			}
			...
		}
		"cloudify.interfaces.validation"?: {
			creation?: {
				implementation?: "openstack.openstack_plugin.resources.network.security_group_rule.creation_validation"
				...
			}
			...
		}
		"cloudify.interfaces.operations"?: {
			list?: {
				implementation?: "openstack.openstack_plugin.resources.network.security_group_rule.list_security_group_rules"
				inputs?: {
					query?: {
						...
					}
					...
				}
				...
			}
			...
		}
		...
	}])

	#nodeTypeOpenstackSecurityGroupRuleProperties: matchN(5, [#nodeTypeOpenstackSecurityGroupProperties & {
		...
	}, #openstackExternalResource & {
		...
	}, #openstackCreateIfMissing & {
		...
	}, #openstackClientConfig & {
		...
	}, {
		resource_config?: #openstackTypesSecurityGroupRule
		...
	}])

	#nodeTypeOpenstackServerProperties: matchN(5, [#openstackDataTypeKwargs & {
		...
	}, #openstackDataTypeName & {
		...
	}, #openstackDataTypeId & {
		...
	}, #openstackDataTypeDescription & {
		...
	}, {
		image_id?:          #cloudifyStringOrGetInput
		flavor_id?:         #cloudifyStringOrGetInput
		availability_zone?: #cloudifyStringOrGetInput
		user_data?:         #cloudifyStringOrGetInput

		// Metadata key and value pairs.
		// The maximum size of the metadata key and value is 255 bytes
		// each.
		metadata?: {
			...
		}

		// One or more security groups.
		// Specify the name of the security group in the name attribute.
		// If you omit this attribute, the API creates the server
		// in the default security group. Requested security groups are
		// not
		// applied to pre-existing ports
		security_groups?: [...string]

		// A list of network object.
		// Required parameter when there are multiple networks
		// defined for the tenant. When you do not specify the networks
		// parameter,
		// the server attaches to the only network created for the current
		// tenant.
		networks?: [...string]
		key_name?: #cloudifyStringOrGetInput
		...
	}])

	#nodeTypeOpenstackSubnetInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "openstack.openstack_plugin.resources.network.subnet.create"
				...
			}
			delete?: {
				implementation?: "openstack.openstack_plugin.resources.network.subnet.delete"
				...
			}
			...
		}
		"cloudify.interfaces.validation"?: {
			creation?: {
				implementation?: "openstack.openstack_plugin.resources.network.subnet.creation_validation"
				inputs?: {
					args?: {
						...
					}
					...
				}
				...
			}
			...
		}
		"cloudify.interfaces.operations"?: {
			update?: {
				implementation?: "openstack.openstack_plugin.resources.network.subnet.update"
				inputs?: {
					args?: {
						...
					}
					...
				}
				...
			}
			list?: {
				implementation?: "openstack.openstack_plugin.resources.network.subnet.list_subnets"
				inputs?: {
					query?: {
						...
					}
					...
				}
				...
			}
			...
		}
		...
	}

	#nodeTypeOpenstackSubnetProperties: matchN(2, [#nodeTypeOpenstackNetworkBaseProperties & {
		...
	}, {
		resource_config?: #openstackTypesSubnet
		...
	}])

	#nodeTypeOpenstackUserInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "openstack.openstack_plugin.resources.identity.user.create"
				...
			}
			delete?: {
				implementation?: "openstack.openstack_plugin.resources.identity.user.delete"
				...
			}
			...
		}
		"cloudify.interfaces.operations"?: {
			update?: {
				implementation?: "openstack.openstack_plugin.resources.identity.user.update"
				inputs?: {
					args?: {
						...
					}
					...
				}
				...
			}
			list?: {
				implementation?: "openstack.openstack_plugin.resources.identity.user.list_users"
				inputs?: {
					query?: {
						...
					}
					...
				}
				...
			}
			...
		}
		...
	}

	#nodeTypeOpenstackUserProperties: matchN(4, [#openstackExternalResource & {
		...
	}, #openstackCreateIfMissing & {
		...
	}, #openstackClientConfig & {
		...
	}, {
		resource_config?: #openstackTypesUser
		...
	}])

	#nodeTypeOpenstackVolumeInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "openstack.openstack_plugin.resources.volume.volume.create"
				inputs?: {
					args?: {
						...
					}
					...
				}
				...
			}
			start?: {
				implementation?: "openstack.openstack_plugin.resources.volume.volume.start"
				inputs?: {
					...
				}
				...
			}
			delete?: {
				implementation?: "openstack.openstack_plugin.resources.volume.volume.delete"
				...
			}
			...
		}
		"cloudify.interfaces.snapshot"?: {
			create?: {
				implementation?: "openstack.openstack_plugin.resources.volume.volume.snapshot_create"
				inputs?: {
					...
				}
				...
			}
			apply?: {
				implementation?: "openstack.openstack_plugin.resources.volume.volume.snapshot_apply"
				inputs?: {
					...
				}
				...
			}
			delete?: {
				implementation?: "openstack.openstack_plugin.resources.volume.volume.snapshot_delete"
				inputs?: {
					...
				}
				...
			}
			...
		}
		"cloudify.interfaces.validation"?: {
			creation?: {
				implementation?: "openstack.openstack_plugin.resources.volume.volume.creation_validation"
				...
			}
			...
		}
		"cloudify.interfaces.operations"?: {
			list?: {
				implementation?: "openstack.openstack_plugin.resources.volume.volume.list_volumes"
				inputs?: {
					query?: {
						...
					}
					...
				}
				...
			}
			...
		}
		...
	}

	#nodeTypeOpenstackVolumeProperties: matchN(4, [#openstackExternalResource & {
		...
	}, #openstackCreateIfMissing & {
		...
	}, #openstackClientConfig & {
		...
	}, {
		device_name?:     #cloudifyStringOrGetInput
		resource_config?: #openstackTypesVolume
		...
	}])

	#nodeTypeOpenstackVolumeTypeInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "openstack.openstack_plugin.resources.volume.volume_type.create"
				...
			}
			delete?: {
				implementation?: "openstack.openstack_plugin.resources.volume.volume_type.delete"
				...
			}
			...
		}
		...
	}

	#nodeTypeOpenstackVolumeTypeProperties: matchN(4, [#openstackExternalResource & {
		...
	}, #openstackCreateIfMissing & {
		...
	}, #openstackClientConfig & {
		...
	}, {
		resource_config?: #openstackTypesVolumeType
		...
	}])

	#nodeTypeOpenstackWindowsServerProperties: matchN(2, [#nodeTypeOpenstackServerProperties & {
		...
	}, {
		os_family?:    #cloudifyStringOrGetInput
		agent_config?: #cloudifyDataTypesAgentConfig
		...
	}])

	#nodeTypeOpenstackZoneInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "openstack.openstack_plugin.resources.dns_service.zone.create"
				...
			}
			delete?: {
				implementation?: "openstack.openstack_plugin.resources.dns_service.zone.delete"
				...
			}
			...
		}
		...
	}

	#nodeTypeOpenstackZoneProperties: matchN(2, [#openstackClientConfig & {
		...
	}, {
		resource_config?: #openstackTypesZoneType
		...
	}])

	#nodeTypeTerraformDirectoryConfig: {
		executable_path?: #cloudifyStringOrGetInput
		storage_path?:    #cloudifyStringOrGetInput
		plugins_dir?:     #cloudifyStringOrGetInput
		...
	}

	#nodeTypeTerraformInstallConfig: {
		use_existing_resource!: #cloudifyBooleanOrGetInput
		installation_source?:   #cloudifyStringOrGetInput

		// List of plugins to download and install.
		plugins?: [...string]
		...
	}

	#nodeTypeTerraformInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			create?: {
				implementation?: "tf.cloudify_tf.tasks.install"
				...
			}
			delete?: {
				implementation?: "tf.cloudify_tf.tasks.uninstall"
				...
			}
			...
		}
		...
	}

	#nodeTypeTerraformModuleInterfaces: {
		"cloudify.interfaces.lifecycle"?: {
			start?: {
				implementation?: "tf.cloudify_tf.tasks.apply"
				...
			}
			delete?: {
				implementation?: "tf.cloudify_tf.tasks.destroy"
				...
			}
			...
		}
		terraform?: {
			reload?: {
				implementation?: "tf.cloudify_tf.tasks.reload_template"
				inputs?: {
					// URL or path to a ZIP/tar.gz file or a Git repository to obtain
					// new module source from. If omitted, then the module is reloaded
					// from its last location.
					source?: string

					// If true, then the plugin destroys the existing Terraform
					// topology before applying the new one.
					destroy_previous?: bool
					...
				}
				...
			}
			refresh?: {
				implementation?: "tf.cloudify_tf.tasks.state_pull"
				...
			}
			...
		}
		...
	}

	#nodeTypeTerraformModuleProperties: {
		resource_config?: #terraformTypesRootModule
		...
	}

	#nodeTypeTerraformProperties: matchN(2, [#terraformConfig & {
		...
	}, {
		resource_config?: #nodeTypeTerraformInstallConfig
		...
	}])

	#nodeTypes: {
		{[=~""]: #nodeType}
		...
	}

	#openstackClientConfig: {
		client_config?: #openstackTypeClientConfig
		...
	}

	#openstackCreateIfMissing: {
		create_if_missing?: #cloudifyIntegerOrGetInput
		...
	}

	#openstackDataTypeDescription: {
		description?: #cloudifyStringOrGetInput
		...
	}

	#openstackDataTypeId: {
		id?: #cloudifyStringOrGetInput
		...
	}

	#openstackDataTypeKwargs: {
		// A dictionary of keys and values that is not validated but will
		// override other values in the resource config.
		"kwargs:"?: {
			...
		}
		...
	}

	#openstackDataTypeName: {
		name?: #cloudifyStringOrGetInput
		...
	}

	#openstackExternalResource: {
		use_external_resource?: #cloudifyIntegerOrGetInput
		...
	}

	#openstackRecordSetType: matchN(4, [#openstackDataTypeKwargs & {
		...
	}, #openstackDataTypeName & {
		...
	}, #openstackDataTypeDescription & {
		...
	}, {
		ttl?:     #cloudifyIntegerOrGetInput
		zone_id!: #cloudifyStringOrGetInput
		type?:    #cloudifyStringOrGetInput

		// A list of data for this recordset.
		// Each item will be a separate record in Designate
		// These items should conform to the DNS spec for
		// the record type - e.g. A records must be IPv4 addresses,
		// CNAME records must be a hostname.
		records!: [...string]
		...
	}])

	#openstackTypeClientConfig: {
		auth_url?:            #cloudifyStringOrGetInput
		username?:            #cloudifyStringOrGetInput
		password?:            #cloudifyStringOrGetInput
		project_name?:        #cloudifyStringOrGetInput
		tenant_name?:         #cloudifyStringOrGetInput
		region_name?:         #cloudifyStringOrGetInput
		user_domain_id?:      #cloudifyStringOrGetInput
		project_domain_id?:   #cloudifyStringOrGetInput
		user_domain_name?:    #cloudifyStringOrGetInput
		project_domain_name?: #cloudifyStringOrGetInput
		logging?:             #openstackTypesLogging
		insecure?:            #cloudifyIntegerOrGetInput
		ca_cert?:             #cloudifyStringOrGetInput

		// A dictionary of keys and values that is not validated
		// but will override other values in the client config.
		kwargs?: {
			...
		}
		...
	}

	#openstackTypesFlavor: matchN(4, [#openstackDataTypeKwargs & {
		...
	}, #openstackDataTypeName & {
		...
	}, #openstackDataTypeId & {
		...
	}, {
		ram?:   #cloudifyIntegerOrGetInput
		disk?:  #cloudifyIntegerOrGetInput
		vcpus?: #cloudifyIntegerOrGetInput
		...
	}])

	#openstackTypesFloatingIP: matchN(4, [#openstackDataTypeKwargs & {
		...
	}, #openstackDataTypeName & {
		...
	}, #openstackDataTypeId & {
		...
	}, {
		floating_network_id?:   #cloudifyStringOrGetInput
		floating_network_name?: #cloudifyStringOrGetInput
		fixed_ip_address?:      #cloudifyStringOrGetInput
		floating_ip_address?:   #cloudifyStringOrGetInput
		port_id?:               #cloudifyStringOrGetInput
		subnet_id?:             #cloudifyStringOrGetInput
		dns_domain?:            #cloudifyStringOrGetInput
		dns_name?:              #cloudifyStringOrGetInput
		...
	}])

	#openstackTypesGroup: matchN(5, [#openstackDataTypeKwargs & {
		...
	}, #openstackDataTypeName & {
		...
	}, #openstackDataTypeId & {
		...
	}, #openstackDataTypeDescription & {
		...
	}, {
		domain_id?: #cloudifyStringOrGetInput
		...
	}])

	#openstackTypesHostAggregate: matchN(3, [#openstackDataTypeName & {
		...
	}, #openstackDataTypeId & {
		...
	}, {
		availability_zone?: #cloudifyStringOrGetInput
		...
	}])

	#openstackTypesImage: matchN(4, [#openstackDataTypeKwargs & {
		...
	}, #openstackDataTypeName & {
		...
	}, #openstackDataTypeId & {
		...
	}, {
		container_format?: #cloudifyStringOrGetInput
		disk_format?:      #cloudifyStringOrGetInput

		// List of tags for this image. Each tag is a string of at most
		// 255 chars.
		// The maximum number of tags allowed on an image is set by the
		// operator.
		tags?: [...string]
		...
	}])

	#openstackTypesKeyPair: matchN(4, [#openstackDataTypeKwargs & {
		...
	}, #openstackDataTypeName & {
		...
	}, #openstackDataTypeId & {
		...
	}, {
		public_key?: #cloudifyStringOrGetInput
		...
	}])

	// For logging groups' configuration. Each level can be one of the
	// following values:
	// critical/error/warning/info/debug/notset
	#openstackTypesLogging: null | bool | number | string | [...] | {
		openstack?: #cloudifyStringOrGetInput
		...
	}

	#openstackTypesNetwork: matchN(4, [#openstackDataTypeKwargs & {
		...
	}, #openstackDataTypeName & {
		...
	}, #openstackDataTypeId & {
		...
	}, {
		admin_state_up?: #cloudifyBooleanOrGetInput
		...
	}])

	#openstackTypesPort: matchN(4, [#openstackDataTypeKwargs & {
		...
	}, #openstackDataTypeName & {
		...
	}, #openstackDataTypeId & {
		...
	}, {
		// A set of zero or more allowed address pair objects each where
		// address pair object contains an ip_address and mac_address.
		// While the ip_address is required, the mac_address will be
		// taken from the port if not specified. The value of ip_address
		// can be an IP Address or a CIDR (if supported by the underlying
		// extension plugin). A server connected to the port can send a
		// packet with source address which matches one of the specified
		// allowed address pairs.
		allowed_address_pairs?: [...string]
		device_id?:    #cloudifyStringOrGetInput
		device_owner?: #cloudifyStringOrGetInput

		// list.
		// The IP addresses for the port. If you would like to assign
		// multiple IP addresses for the port, specify multiple entries
		// in this field. Each entry consists of IP address (ip_address)
		// and the subnet ID from which the IP address is assigned
		// (subnet_id).
		// - If you specify both a subnet ID and an IP address, OpenStack
		// Networking tries to allocate the IP address on that subnet to
		// the port.
		// - If you specify only a subnet ID, OpenStack Networking
		// allocates an available IP from that subnet to the port.
		// - If you specify only an IP address, OpenStack Networking tries
		// to allocate the IP address if the address is a valid IP for
		// any of the subnets on the specified network.
		fixed_ips?: [...string]
		network_id?: #cloudifyStringOrGetInput

		// list. The IDs of security groups applied to the port.
		security_groups?: [...string]
		...
	}])

	#openstackTypesProject: matchN(5, [#openstackDataTypeKwargs & {
		...
	}, #openstackDataTypeName & {
		...
	}, #openstackDataTypeId & {
		...
	}, #openstackDataTypeDescription & {
		...
	}, {
		is_domain?: #cloudifyBooleanOrGetInput
		domain_id?: #cloudifyStringOrGetInput
		parent_id?: #cloudifyStringOrGetInput

		// A list of simple strings assigned to a project. Tags can be
		// used to classify projects into groups.
		tags?: {
			...
		}
		...
	}])

	#openstackTypesRole: matchN(5, [#openstackDataTypeKwargs & {
		...
	}, #openstackDataTypeName & {
		...
	}, #openstackDataTypeId & {
		...
	}, #openstackDataTypeDescription & {
		...
	}, {
		domain_id?: #cloudifyStringOrGetInput
		...
	}])

	#openstackTypesRouter: matchN(3, [#openstackDataTypeKwargs & {
		...
	}, #openstackDataTypeName & {
		...
	}, #openstackDataTypeId & {
		...
	}])

	#openstackTypesSecurityGroup: matchN(4, [#openstackDataTypeKwargs & {
		...
	}, #openstackDataTypeName & {
		...
	}, #openstackDataTypeId & {
		...
	}, #openstackDataTypeDescription & {
		...
	}])

	#openstackTypesSecurityGroupRule: matchN(3, [#openstackDataTypeKwargs & {
		...
	}, #openstackDataTypeId & {
		...
	}, {
		remote_group_id?:   #cloudifyStringOrGetInput
		protocol?:          #cloudifyStringOrGetInput
		direction?:         #cloudifyStringOrGetInput
		port_range_min?:    #cloudifyIntegerOrGetInput
		port_range_max?:    #cloudifyIntegerOrGetInput
		security_group_id?: #cloudifyStringOrGetInput
		remote_ip_prefix?:  #cloudifyStringOrGetInput
		...
	}])

	#openstackTypesSubnet: matchN(4, [#openstackDataTypeKwargs & {
		...
	}, #openstackDataTypeName & {
		...
	}, #openstackDataTypeId & {
		...
	}, {
		enable_dhcp?: #cloudifyBooleanOrGetInput
		network_id?:  #cloudifyStringOrGetInput

		// List of dns name servers associated with the subnet. Default is
		// an empty list.
		dns_nameservers?: [...string]

		// Allocation pools with start and end IP addresses for this
		// subnet. If allocation_pools are not specified, OpenStack
		// Networking automatically allocates pools for covering all IP
		// addresses in the CIDR, excluding the address reserved for the
		// subnet gateway by default.
		allocation_pools?: [...string]

		// Additional routes for the subnet. A list of dictionaries with
		// destination and nexthop parameters. Default value is an empty
		// list.
		host_routes?: [...string]
		ip_version?:        #cloudifyStringOrGetInput
		gateway_ip?:        #cloudifyStringOrGetInput
		cidr?:              #cloudifyStringOrGetInput
		prefixlen?:         #cloudifyIntegerOrGetInput
		ipv6_address_mode?: #cloudifyStringOrGetInput
		ipv6_ra_mode?:      #cloudifyStringOrGetInput
		...
	}])

	#openstackTypesUser: matchN(4, [#openstackDataTypeKwargs & {
		...
	}, #openstackDataTypeName & {
		...
	}, #openstackDataTypeId & {
		...
	}, {
		default_project_id?: #cloudifyStringOrGetInput
		domain_id?:          #cloudifyStringOrGetInput
		enabled?:            #cloudifyBooleanOrGetInput
		password?:           #cloudifyStringOrGetInput
		email?:              #cloudifyStringOrGetInput
		...
	}])

	#openstackTypesVolume: matchN(5, [#openstackDataTypeKwargs & {
		...
	}, #openstackDataTypeName & {
		...
	}, #openstackDataTypeId & {
		...
	}, #openstackDataTypeDescription & {
		...
	}, {
		project_id?:        #cloudifyStringOrGetInput
		size?:              #cloudifyIntegerOrGetInput
		availability_zone?: #cloudifyStringOrGetInput
		imageRef?:          #cloudifyStringOrGetInput
		snapshot_id?:       #cloudifyStringOrGetInput
		volume_type?:       #cloudifyStringOrGetInput
		...
	}])

	#openstackTypesVolumeType: matchN(5, [#openstackDataTypeKwargs & {
		...
	}, #openstackDataTypeName & {
		...
	}, #openstackDataTypeId & {
		...
	}, #openstackDataTypeDescription & {
		...
	}, {
		project_id?: #cloudifyStringOrGetInput

		// A key and value pair that contains additional specifications
		// that are associated with the volume type.
		// Examples include capabilities, capacity, compression,
		// and so on, depending on the storage driver in use.
		extra_specs?: {
			...
		}
		...
	}])

	#openstackTypesZoneType: matchN(4, [#openstackDataTypeKwargs & {
		...
	}, #openstackDataTypeName & {
		...
	}, #openstackDataTypeDescription & {
		...
	}, {
		ttl?:     #cloudifyIntegerOrGetInput
		email?:   #cloudifyStringOrGetInput
		type?:    #cloudifyStringOrGetInput
		masters?: #cloudifyStringOrGetInput

		// Key:Value pairs of information about this zone,nand the pool
		// the user would like to place the zone in.
		// This information can be used by the scheduler to placenzones on
		// the correct pool.
		attributes?: {
			...
		}
		...
	}])

	#restTemplateInputs: {
		// Template parameters. Default is empty dictionary. Merged
		// with params from node properties and has 'ctx' key for
		// current action context.
		params?: {
			...
		}
		template_file?: #cloudifyStringOrGetInput
		save_path?:     #cloudifyBooleanOrGetInput
		prerender?:     #cloudifyBooleanOrGetInput
		remove_calls?:  #cloudifyBooleanOrGetInput
		force_rerun?:   #cloudifyBooleanOrGetInput
		retry_count?:   #cloudifyIntegerOrGetInput
		retry_sleep?:   #cloudifyIntegerOrGetInput
		...
	}

	// Tags to add to an EC2 resource
	#tags: [...{
		Key?:   #cloudifyStringOrGetInput
		Value?: #cloudifyStringOrGetInput
		...
	}]

	#terraformConfig: #nodeTypeTerraformDirectoryConfig

	#terraformTypesBackend: {
		name?: #cloudifyStringOrGetInput

		// Should be a dictionary of key/values.
		options?: {
			...
		}
		...
	}

	#terraformTypesRootModule: {
		source!:  #cloudifyStringOrGetInput
		backend?: #terraformTypesBackend

		// A dictionary of variables.
		variables?: {
			...
		}

		// A dictionary of environment variables.
		environment_variables?: {
			...
		}
		...
	}
	...
}

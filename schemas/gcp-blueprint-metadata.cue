package mypackage

#Gcp_blueprint_metadata: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")

	#BlueprintMetadata

	#BlueprintActuationTool: close({
		flavor?:  string
		version?: string
	})

	#BlueprintArchitecture: close({
		diagramUrl!: string
		description!: [...string]
	})

	#BlueprintAuthor: close({
		title!:       string
		description?: string
		url?:         string
	})

	#BlueprintCloudProduct: close({
		productId?:  string
		pageUrl!:    string
		label?:      string
		isExternal?: bool
	})

	#BlueprintContent: close({
		architecture?: #BlueprintArchitecture
		diagrams?: [...#BlueprintDiagram]
		documentation?: [...#BlueprintListContent]
		subBlueprints?: [...#BlueprintMiscContent]
		examples?: [...#BlueprintMiscContent]
	})

	#BlueprintCostEstimate: close({
		description!: string
		url!:         string
	})

	#BlueprintDescription: close({
		tagline?:   string
		detailed?:  string
		preDeploy?: string
		html?:      string
		eulaUrls?: [...string]
		architecture?: [...string]
	})

	#BlueprintDiagram: close({
		name!:        string
		altText?:     string
		description?: string
	})

	#BlueprintInfo: close({
		title!:              string
		source?:             #BlueprintRepoDetail
		version?:            string
		actuationTool?:      #BlueprintActuationTool
		description?:        #BlueprintDescription
		icon?:               string
		deploymentDuration?: #BlueprintTimeEstimate
		costEstimate?:       #BlueprintCostEstimate
		cloudProducts?: [...#BlueprintCloudProduct]
		quotaDetails?: [...#BlueprintQuotaDetail]
		author?: #BlueprintAuthor
		softwareGroups?: [...#BlueprintSoftwareGroup]
		supportInfo?: #BlueprintSupport
		orgPolicyChecks?: [...#BlueprintOrgPolicyCheck]
		singleDeployment?: bool
	})

	#BlueprintInterface: close({
		variables?: [...#BlueprintVariable]
		variableGroups?: [...#BlueprintVariableGroup]
		outputs?: [...#BlueprintOutput]
	})

	#BlueprintListContent: close({
		title!: string
		url?:   string
	})

	#BlueprintMetadata: close({
		apiVersion?: string
		kind?:       string
		metadata?:   #ResourceTypeMeta
		spec!:       #BlueprintMetadataSpec
	})

	#BlueprintMetadataSpec: close({
		info?:         #BlueprintInfo
		content?:      #BlueprintContent
		interfaces?:   #BlueprintInterface
		requirements?: #BlueprintRequirements
		ui?:           #BlueprintUI
	})

	#BlueprintMiscContent: close({
		name!:     string
		location?: string
	})

	#BlueprintOrgPolicyCheck: close({
		policyId!: string
		requiredValues?: [...string]
	})

	#BlueprintOutput: close({
		name!:        string
		description?: string
	})

	#BlueprintQuotaDetail: close({
		dynamicVariable?: string
		resourceType!: matchN(1, [string, int])
		quotaType!: [string]: string
	})

	#BlueprintRepoDetail: close({
		repo!:       string
		sourceType!: string
		dir?:        string
	})

	#BlueprintRequirements: close({
		roles?: [...#BlueprintRoles]
		services?: [...string]
	})

	#BlueprintRoles: close({
		level!: string
		roles!: [...string]
	})

	#BlueprintSoftware: close({
		title!:      string
		version?:    string
		url?:        string
		licenseUrl?: string
	})

	#BlueprintSoftwareGroup: close({
		type?: matchN(1, [string, int])
		software?: [...#BlueprintSoftware]
	})

	#BlueprintSupport: close({
		description!:   string
		url?:           string
		entity?:        string
		showSupportId?: bool
	})

	#BlueprintTimeEstimate: close({
		configurationSecs?: int
		deploymentSecs?:    int
	})

	#BlueprintUI: close({
		input?:   #BlueprintUIInput
		runtime?: #BlueprintUIOutput
	})

	#BlueprintUIInput: close({
		variables?: [string]: #DisplayVariable
		sections?: [...#DisplaySection]
	})

	#BlueprintUIOutput: close({
		outputMessage?: string
		suggestedActions?: [...#UIActionItem]
		outputs?: [string]: #DisplayOutput
	})

	#BlueprintVariable: close({
		name?:         string
		description?:  string
		varType?:      string
		defaultValue?: _
		required?:     bool
	})

	#BlueprintVariableGroup: close({
		name!:        string
		description?: string
		variables?: [...string]
	})

	#DisplayOutput: close({
		openInNewTab?:       bool
		showInNotification?: bool
	})

	#DisplaySection: close({
		name!:    string
		title?:   string
		tooltip?: string
		subtext?: string
		parent?:  string
	})

	#DisplayVariable: close({
		name!:            string
		title!:           string
		invisible?:       bool
		tooltip?:         string
		placeholder?:     string
		regexValidation?: string
		minItems?:        int
		maxItems?:        int
		minLength?:       int
		maxLength?:       int
		min?:             number
		max?:             number
		section?:         string
		xGoogleProperty?: #GooglePropertyExtension
		validation?:      string
		subtext?:         string
		enumValueLabels?: [...#ValueLabel]
	})

	#GCEDiskSizeExtension: close({
		diskTypeVariable!: string
	})

	#GCEDiskTypeExtension: close({
		machineTypeVariable!: string
	})

	#GCEExternalIPExtension: close({
		networkVariable!: string
		type?: matchN(1, [string, int])
		notConfigurable?: bool
		allowStaticIPs?:  bool
	})

	#GCEFirewallExtension: close({
		networkVariable!: string
	})

	#GCEFirewallRangeExtension: close({
		firewallVariable!: string
	})

	#GCEGPUCountExtension: close({
		machineTypeVariable!: string
	})

	#GCEGPUTypeExtension: close({
		machineType!: string
		gpuType?: [...string]
	})

	#GCEGenericResourceExtension: close({
		resourceVariable!: string
	})

	#GCEIPForwardingExtension: close({
		networkVariable!: string
		notConfigurable?: bool
	})

	#GCELocationExtension: close({
		allowlistedZones?: [...string]
		allowlistedRegions?: [...string]
	})

	#GCEMachineTypeExtension: close({
		minCpu?:                     int
		minRamGb?:                   number
		disallowCustomMachineTypes?: bool
		diskImageProperty?:          string
	})

	#GCENetworkExtension: close({
		allowSharedVpcs?:     bool
		machineTypeVariable!: string
		labels?: [...string]
	})

	#GCESubnetworkExtension: close({
		networkVariable!: string
	})

	#GooglePropertyExtension: close({
		type!: matchN(1, [string, int])
		zoneProperty?:      string
		gceMachineType?:    #GCEMachineTypeExtension
		gceDiskSize?:       #GCEDiskSizeExtension
		gceSubnetwork?:     #GCESubnetworkExtension
		gceResource?:       #GCEGenericResourceExtension
		gceGpuType?:        #GCEGPUTypeExtension
		gceGpuCount?:       #GCEGPUCountExtension
		gceNetwork?:        #GCENetworkExtension
		gceExternalIp?:     #GCEExternalIPExtension
		gceIpForwarding?:   #GCEIPForwardingExtension
		gceFirewall?:       #GCEFirewallExtension
		gceFirewallRange?:  #GCEFirewallRangeExtension
		gceZone?:           #GCELocationExtension
		gceRegion?:         #GCELocationExtension
		iamServiceAccount?: #IAMServiceAccountExtension
		gceDiskType?:       #GCEDiskTypeExtension
	})

	#IAMServiceAccountExtension: close({
		roles!: [...string]
	})

	#ResourceTypeMeta: close({
		name?: string
		labels?: [string]:      string
		annotations?: [string]: string
	})

	#UIActionItem: close({
		heading!:     string
		description?: string
		snippet?:     string
		showIf?:      string
	})

	#ValueLabel: close({
		label?: string
		value?: string
	})
}

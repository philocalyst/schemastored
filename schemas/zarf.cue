// ZarfPackage the top-level structure of a Zarf config file.
package mypackage

#Zarf: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/zarf-dev/zarf/src/api/v1alpha1/zarf-package")
	close({
		// The API version of the Zarf package.
		apiVersion?: "zarf.dev/v1alpha1"

		// The kind of Zarf package.
		kind!: "ZarfInitConfig" | "ZarfPackageConfig"

		// Package metadata.
		metadata?: #ZarfMetadata

		// Zarf-generated package build data.
		build?: #ZarfBuildData

		// List of components to deploy in this package.
		components!: [...#ZarfComponent] & [_, ...]

		// Constant template values applied on deploy for K8s resources.
		constants?: [...#Constant]

		// Variable template values applied on deploy for K8s resources.
		variables?: [...#InteractiveVariable]

		{[=~"^x-" & !~"^(apiVersion|kind|metadata|build|components|constants|variables)$"]: _}
	})

	// Constant are constants that can be used to dynamically template
	// K8s resources or run in actions.
	#Constant: close({
		// The name to be used for the constant
		name!: =~"^[A-Z0-9_]+$"

		// The value to set for the constant during deploy
		value!: string

		// A description of the constant to explain its purpose on package
		// create or deploy confirmation prompts
		description?: string

		// Whether to automatically indent the variable's value (if
		// multiline) when templating. Based on the number of chars
		// before the start of ###ZARF_CONST_.
		autoIndent?: bool

		// An optional regex pattern that a constant value must match
		// before a package can be created.
		pattern?: string

		{[=~"^x-" & !~"^(name|value|description|autoIndent|pattern)$"]: _}
	})

	// DeprecatedZarfComponentScripts are scripts that run before or
	// after a component is deployed.
	#DeprecatedZarfComponentScripts: close({
		// Show the output of the script during package deployment.
		showOutput?: bool

		// Timeout in seconds for the script.
		timeoutSeconds?: int

		// Retry the script if it fails.
		retry?: bool

		// Scripts to run before the component is added during package
		// create.
		prepare?: [...string]

		// Scripts to run before the component is deployed.
		before?: [...string]

		// Scripts to run after the component successfully deploys.
		after?: [...string]

		{[=~"^x-" & !~"^(showOutput|timeoutSeconds|retry|prepare|before|after)$"]: _}
	})

	// InteractiveVariable is a variable that can be used to prompt a
	// user for more information
	#InteractiveVariable: close({
		// The name to be used for the variable
		name!: =~"^[A-Z0-9_]+$"

		// Whether to mark this variable as sensitive to not print it in
		// the log
		sensitive?: bool

		// Whether to automatically indent the variable's value (if
		// multiline) when templating. Based on the number of chars
		// before the start of ###ZARF_VAR_.
		autoIndent?: bool

		// An optional regex pattern that a variable value must match
		// before a package deployment can continue.
		pattern?: string

		// Changes the handling of a variable to load contents differently
		// (i.e. from a file rather than as a raw variable - templated
		// files should be kept below 1 MiB)
		type?: "raw" | "file"

		// A description of the variable to be used when prompting the
		// user a value
		description?: string

		// The default value to use for the variable
		default?: string

		// Whether to prompt the user for input for this variable
		prompt?: bool

		{[=~"^x-" & !~"^(name|sensitive|autoIndent|pattern|type|description|default|prompt)$"]: _}
	})

	// NamespacedObjectKindReference is a reference to a specific
	// resource in a namespace using its kind and API version.
	#NamespacedObjectKindReference: close({
		// API Version of the resource
		apiVersion!: string

		// Kind of the resource
		kind!: string

		// Namespace of the resource
		namespace!: string

		// Name of the resource
		name!: string

		{[=~"^x-" & !~"^(apiVersion|kind|namespace|name)$"]: _}
	})

	// Shell represents the desired shell to use for a given command
	#Shell: close({
		// (default 'powershell') Indicates a preference for the shell to
		// use on Windows systems (note that choosing 'cmd' will turn off
		// migrations like touch -> New-Item)
		windows?: string

		// (default 'sh') Indicates a preference for the shell to use on
		// Linux systems
		linux?: string

		// (default 'sh') Indicates a preference for the shell to use on
		// macOS systems
		darwin?: string

		{[=~"^x-" & !~"^(windows|linux|darwin)$"]: _}
	})

	// Variable represents a variable that has a value set
	// programmatically
	#Variable: close({
		// The name to be used for the variable
		name!: =~"^[A-Z0-9_]+$"

		// Whether to mark this variable as sensitive to not print it in
		// the log
		sensitive?: bool

		// Whether to automatically indent the variable's value (if
		// multiline) when templating. Based on the number of chars
		// before the start of ###ZARF_VAR_.
		autoIndent?: bool

		// An optional regex pattern that a variable value must match
		// before a package deployment can continue.
		pattern?: string

		// Changes the handling of a variable to load contents differently
		// (i.e. from a file rather than as a raw variable - templated
		// files should be kept below 1 MiB)
		type?: "raw" | "file"

		{[=~"^x-" & !~"^(name|sensitive|autoIndent|pattern|type)$"]: _}
	})

	// ZarfBuildData is written during the packager.Create() operation
	// to track details of the created package.
	#ZarfBuildData: close({
		// The machine name that created this package.
		terminal!: string

		// The username who created this package.
		user!: string

		// The architecture this package was created on.
		architecture!: string

		// The timestamp when this package was created.
		timestamp!: string

		// The version of Zarf used to build this package.
		version!: string

		// Any migrations that have been run on this package.
		migrations?: [...string]

		// Any registry domains that were overridden on package create
		// when pulling images.
		registryOverrides?: [string]: string

		// Whether this package was created with differential components.
		differential?: bool

		// Version of a previously built package used as the basis for
		// creating this differential package.
		differentialPackageVersion?: string

		// List of components that were not included in this package due
		// to differential packaging.
		differentialMissing?: [...string]

		// The minimum version of Zarf that does not have breaking package
		// structure changes.
		lastNonBreakingVersion?: string

		// The flavor of Zarf used to build this package.
		flavor?: string

		{[=~"^x-" & !~"^(terminal|user|architecture|timestamp|version|migrations|registryOverrides|differential|differentialPackageVersion|differentialMissing|lastNonBreakingVersion|flavor)$"]: _}
	})

	// ZarfChart defines a helm chart to be deployed.
	#ZarfChart: close({
		// The name of the chart within Zarf; note that this must be
		// unique and does not need to be the same as the name in the
		// chart repo.
		name!: string

		// The version of the chart to deploy; for git-based charts this
		// is also the tag of the git repo by default (when not using the
		// '@' syntax for 'repos').
		version?: string

		// The URL of the OCI registry, chart repository, or git repo
		// where the helm chart is stored.
		url?: string

		// The name of a chart within a Helm repository (defaults to the
		// Zarf name of the chart).
		repoName?: string

		// (git repo only) The sub directory to the chart within a git
		// repo.
		gitPath?: string

		// The path to a local chart's folder or .tgz archive.
		localPath?: string

		// The namespace to deploy the chart to.
		namespace?: string

		// The name of the Helm release to create (defaults to the Zarf
		// name of the chart).
		releaseName?: string

		// Whether to not wait for chart resources to be ready before
		// continuing.
		noWait?: bool

		// List of local values file paths or remote URLs to include in
		// the package; these will be merged together when deployed.
		valuesFiles?: [...string]

		// [alpha] List of variables to set in the Helm chart.
		variables?: [...#ZarfChartVariable]

		// Whether or not to validate the values.yaml schema, defaults to
		// true. Necessary in the air-gap when the JSON Schema references
		// resources on the internet.
		schemaValidation?: bool

		{[=~"^x-" & !~"^(name|version|url|repoName|gitPath|localPath|namespace|releaseName|noWait|valuesFiles|variables|schemaValidation)$"]: _}
	})

	// ZarfChartVariable represents a variable that can be set for a
	// Helm chart overrides.
	#ZarfChartVariable: close({
		// The name of the variable.
		name!: =~"^[A-Z0-9_]+$"

		// A brief description of what the variable controls.
		description!: string

		// The path within the Helm chart values where this variable
		// applies.
		path!: string

		{[=~"^x-" & !~"^(name|description|path)$"]: _}
	})

	// ZarfComponent is the primary functional grouping of assets to
	// deploy by Zarf.
	#ZarfComponent: close({
		// The name of the component.
		name!: =~"^[a-z0-9][a-z0-9\\-]*$"

		// Message to include during package deploy describing the purpose
		// of this component.
		description?: string

		// Determines the default Y/N state for installing this component
		// on package deploy.
		default?: bool

		// Do not prompt user to install this component.
		required?: bool

		// Filter when this component is included in package creation or
		// deployment.
		only?: #ZarfComponentOnlyTarget

		// [Deprecated] Create a user selector field based on all
		// components in the same group. This will be removed in Zarf
		// v1.0.0. Consider using 'only.flavor' instead.
		group?: string

		// Import a component from another Zarf package.
		import?: #ZarfComponentImport

		// Kubernetes manifests to be included in a generated Helm chart
		// on package deploy.
		manifests?: [...#ZarfManifest]

		// Helm charts to install during package deploy.
		charts?: [...#ZarfChart]

		// Datasets to inject into a container in the target cluster.
		dataInjections?: [...#ZarfDataInjection]

		// Files or folders to place on disk during package deployment.
		files?: [...#ZarfFile]

		// List of OCI images to include in the package.
		images?: [...string]

		// List of git repos to include in the package.
		repos?: [...string]

		// [Deprecated] (replaced by actions) Custom commands to run
		// before or after package deployment. This will be removed in
		// Zarf v1.0.0.
		scripts?: #DeprecatedZarfComponentScripts

		// Custom commands to run at various stages of a package
		// lifecycle.
		actions?: #ZarfComponentActions

		// List of resources to health check after deployment
		healthChecks?: [...#NamespacedObjectKindReference]

		{[=~"^x-" & !~"^(name|description|default|required|only|group|import|manifests|charts|dataInjections|files|images|repos|scripts|actions|healthChecks)$"]: _}
	})

	// ZarfComponentAction represents a single action to run during a
	// zarf package operation.
	#ZarfComponentAction: close({
		// Hide the output of the command during package deployment
		// (default false).
		mute?: bool

		// Timeout in seconds for the command (default to 0, no timeout
		// for cmd actions and 300, 5 minutes for wait actions).
		maxTotalSeconds?: int

		// Retry the command if it fails up to given number of times
		// (default 0).
		maxRetries?: int

		// The working directory to run the command in (default is CWD).
		dir?: string

		// Additional environment variables to set for the command.
		env?: [...string]

		// The command to run. Must specify either cmd or wait for the
		// action to do anything.
		cmd?: string

		// (cmd only) Indicates a preference for a shell for the provided
		// cmd to be executed in on supported operating systems.
		shell?: #Shell

		// [Deprecated] (replaced by setVariables) (onDeploy/cmd only) The
		// name of a variable to update with the output of the command.
		// This variable will be available to all remaining actions and
		// components in the package. This will be removed in Zarf
		// v1.0.0.
		setVariable?: =~"^[A-Z0-9_]+$"

		// (onDeploy/cmd only) An array of variables to update with the
		// output of the command. These variables will be available to
		// all remaining actions and components in the package.
		setVariables?: [...#Variable]

		// Description of the action to be displayed during package
		// execution instead of the command.
		description?: string

		// Wait for a condition to be met before continuing. Must specify
		// either cmd or wait for the action. See the 'zarf tools
		// wait-for' command for more info.
		wait?: #ZarfComponentActionWait

		{[=~"^x-" & !~"^(mute|maxTotalSeconds|maxRetries|dir|env|cmd|shell|setVariable|setVariables|description|wait)$"]: _}
	})

	// ZarfComponentActionDefaults sets the default configs for child
	// actions.
	#ZarfComponentActionDefaults: close({
		// Hide the output of commands during execution (default false).
		mute?: bool

		// Default timeout in seconds for commands (default to 0, no
		// timeout).
		maxTotalSeconds?: int

		// Retry commands given number of times if they fail (default 0).
		maxRetries?: int

		// Working directory for commands (default CWD).
		dir?: string

		// Additional environment variables for commands.
		env?: [...string]

		// (cmd only) Indicates a preference for a shell for the provided
		// cmd to be executed in on supported operating systems.
		shell?: #Shell

		{[=~"^x-" & !~"^(mute|maxTotalSeconds|maxRetries|dir|env|shell)$"]: _}
	})

	// ZarfComponentActionSet is a set of actions to run during a zarf
	// package operation.
	#ZarfComponentActionSet: close({
		// Default configuration for all actions in this set.
		defaults?: #ZarfComponentActionDefaults

		// Actions to run at the start of an operation.
		before?: [...#ZarfComponentAction]

		// Actions to run at the end of an operation.
		after?: [...#ZarfComponentAction]

		// Actions to run if all operations succeed.
		onSuccess?: [...#ZarfComponentAction]

		// Actions to run if all operations fail.
		onFailure?: [...#ZarfComponentAction]

		{[=~"^x-" & !~"^(defaults|before|after|onSuccess|onFailure)$"]: _}
	})

	// ZarfComponentActionWait specifies a condition to wait for
	// before continuing
	#ZarfComponentActionWait: close({
		// Wait for a condition to be met in the cluster before
		// continuing. Only one of cluster or network can be specified.
		cluster?: #ZarfComponentActionWaitCluster

		// Wait for a condition to be met on the network before
		// continuing. Only one of cluster or network can be specified.
		network?: #ZarfComponentActionWaitNetwork

		{[=~"^x-" & !~"^(cluster|network)$"]: _}
	})

	// ZarfComponentActionWaitCluster specifies a condition to wait
	// for before continuing
	#ZarfComponentActionWaitCluster: close({
		// The kind of resource to wait for.
		kind!: string

		// The name of the resource or selector to wait for.
		name!: string

		// The namespace of the resource to wait for.
		namespace?: string

		// The condition or jsonpath state to wait for; defaults to exist,
		// a special condition that will wait for the resource to exist.
		condition?: string

		{[=~"^x-" & !~"^(kind|name|namespace|condition)$"]: _}
	})

	// ZarfComponentActionWaitNetwork specifies a condition to wait
	// for before continuing
	#ZarfComponentActionWaitNetwork: close({
		// The protocol to wait for.
		protocol!: "tcp" | "http" | "https"

		// The address to wait for.
		address!: string

		// The HTTP status code to wait for if using http or https.
		code?: int

		{[=~"^x-" & !~"^(protocol|address|code)$"]: _}
	})

	// ZarfComponentActions are ActionSets that map to different zarf
	// package operations.
	#ZarfComponentActions: close({
		// Actions to run during package creation.
		onCreate?: #ZarfComponentActionSet

		// Actions to run during package deployment.
		onDeploy?: #ZarfComponentActionSet

		// Actions to run during package removal.
		onRemove?: #ZarfComponentActionSet

		{[=~"^x-" & !~"^(onCreate|onDeploy|onRemove)$"]: _}
	})

	// ZarfComponentImport structure for including imported Zarf
	// components.
	#ZarfComponentImport: close({
		// The name of the component to import from the referenced
		// zarf.yaml.
		name?: string

		// The path to the directory containing the zarf.yaml to import.
		path?: string

		// [beta] The URL to a Zarf package to import via OCI.
		url?: =~"^oci://.*$"

		{[=~"^x-" & !~"^(name|path|url)$"]: _}
	})

	// ZarfComponentOnlyCluster represents the architecture and K8s
	// cluster distribution to filter on.
	#ZarfComponentOnlyCluster: close({
		// Only create and deploy to clusters of the given architecture.
		architecture?: "amd64" | "arm64"

		// A list of kubernetes distros this package works with (Reserved
		// for future use).
		distros?: [...string]

		{[=~"^x-" & !~"^(architecture|distros)$"]: _}
	})

	// ZarfComponentOnlyTarget filters a component to only show it for
	// a given local OS and cluster.
	#ZarfComponentOnlyTarget: close({
		// Only deploy component to specified OS.
		localOS?: "linux" | "darwin" | "windows"

		// Only deploy component to specified clusters.
		cluster?: #ZarfComponentOnlyCluster

		// Only include this component when a matching '--flavor' is
		// specified on 'zarf package create'.
		flavor?: string

		{[=~"^x-" & !~"^(localOS|cluster|flavor)$"]: _}
	})

	// ZarfContainerTarget defines the destination info for a ZarfData
	// target
	#ZarfContainerTarget: close({
		// The namespace to target for data injection.
		namespace!: string

		// The K8s selector to target for data injection.
		selector!: string

		// The container name to target for data injection.
		container!: string

		// The path within the container to copy the data into.
		path!: string

		{[=~"^x-" & !~"^(namespace|selector|container|path)$"]: _}
	})

	// ZarfDataInjection is a data-injection definition.
	#ZarfDataInjection: close({
		// Either a path to a local folder/file or a remote URL of a file
		// to inject into the given target pod + container.
		source!: string

		// The target pod + container to inject the data into.
		target!: #ZarfContainerTarget

		// Compress the data before transmitting using gzip. Note: this
		// requires support for tar/gzip locally and in the target image.
		compress?: bool

		{[=~"^x-" & !~"^(source|target|compress)$"]: _}
	})

	// ZarfFile defines a file to deploy.
	#ZarfFile: close({
		// Local folder or file path or remote URL to pull into the
		// package.
		source!: string

		// (files only) Optional SHA256 checksum of the file.
		shasum?: string

		// The absolute or relative path where the file or folder should
		// be copied to during package deploy.
		target!: string

		// (files only) Determines if the file should be made executable
		// during package deploy.
		executable?: bool

		// List of symlinks to create during package deploy.
		symlinks?: [...string]

		// Local folder or file to be extracted from a 'source' archive.
		extractPath?: string

		{[=~"^x-" & !~"^(source|shasum|target|executable|symlinks|extractPath)$"]: _}
	})

	// ZarfManifest defines raw manifests Zarf will deploy as a helm
	// chart.
	#ZarfManifest: close({
		// A name to give this collection of manifests; this will become
		// the name of the dynamically-created helm chart.
		name!: string

		// The namespace to deploy the manifests to.
		namespace?: string

		// List of local K8s YAML files or remote URLs to deploy (in
		// order).
		files?: [...string]

		// Allow traversing directory above the current directory if
		// needed for kustomization.
		kustomizeAllowAnyDirectory?: bool

		// List of local kustomization paths or remote URLs to include in
		// the package.
		kustomizations?: [...string]

		// Whether to not wait for manifest resources to be ready before
		// continuing.
		noWait?: bool

		{[=~"^x-" & !~"^(name|namespace|files|kustomizeAllowAnyDirectory|kustomizations|noWait)$"]: _}
	})

	// ZarfMetadata lists information about the current ZarfPackage.
	#ZarfMetadata: close({
		// Name to identify this Zarf package.
		name!: =~"^[a-z0-9][a-z0-9\\-]*$"

		// Additional information about this package.
		description?: string

		// Generic string set by a package author to track the package
		// version (Note: ZarfInitConfigs will always be versioned to the
		// CLIVersion they were created with).
		version?: string

		// Link to package information when online.
		url?: string

		// An image URL to embed in this package (Reserved for future use
		// in Zarf UI).
		image?: string

		// Disable compression of this package.
		uncompressed?: bool

		// The target cluster architecture for this package.
		architecture?: string

		// Yaml OnLy Online (YOLO): True enables deploying a Zarf package
		// without first running zarf init against the cluster. This is
		// ideal for connected environments where you want to use
		// existing VCS and container registries.
		yolo?: bool

		// Comma-separated list of package authors (including contact
		// info).
		authors?: string

		// Link to package documentation when online.
		documentation?: string

		// Link to package source code when online.
		source?: string

		// Name of the distributing entity, organization or individual.
		vendor?: string

		// Checksum of a checksums.txt file that contains checksums all
		// the layers within the package.
		aggregateChecksum?: string

		// Annotations contains arbitrary metadata about the package.
		// Users are encouraged to follow OCI image-spec
		// https://github.com/opencontainers/image-spec/blob/main/annotations.md
		annotations?: [string]: string

		// AllowNamespaceOverride controls whether a package's namespace
		// may be overridden.
		allowNamespaceOverride?: bool

		{[=~"^x-" & !~"^(name|description|version|url|image|uncompressed|architecture|yolo|authors|documentation|source|vendor|aggregateChecksum|annotations|allowNamespaceOverride)$"]: _}
	})
}

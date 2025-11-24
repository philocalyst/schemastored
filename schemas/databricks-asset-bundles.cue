package mypackage

#Databricks_asset_bundles: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/databricks-asset-bundles.json")
	artifacts?:    _#defs."/$defs/map/github.com/databricks/cli/bundle/config.Artifact"
	bundle?:       _#defs."/$defs/github.com/databricks/cli/bundle/config.Bundle"
	environments?: _#defs."/$defs/map/github.com/databricks/cli/bundle/config.Target"
	experimental?: _#defs."/$defs/github.com/databricks/cli/bundle/config.Experimental"
	include?:      _#defs."/$defs/slice/string"
	permissions?:  _#defs."/$defs/slice/github.com/databricks/cli/bundle/config/resources.Permission"
	presets?:      _#defs."/$defs/github.com/databricks/cli/bundle/config.Presets"
	resources?:    _#defs."/$defs/github.com/databricks/cli/bundle/config.Resources"
	run_as?:       _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.JobRunAs"
	scripts?:      _#defs."/$defs/map/github.com/databricks/cli/bundle/config.Script"
	sync?:         _#defs."/$defs/github.com/databricks/cli/bundle/config.Sync"
	targets?:      _#defs."/$defs/map/github.com/databricks/cli/bundle/config.Target"
	variables?:    _#defs."/$defs/map/github.com/databricks/cli/bundle/config/variable.Variable"
	workspace?:    _#defs."/$defs/github.com/databricks/cli/bundle/config.Workspace"
	{[!~"^(artifacts|bundle|environments|experimental|include|permissions|presets|resources|run_as|scripts|sync|targets|variables|workspace)$"]: _}

	#: "github.com": _

	#bool: matchN(1, [bool, =~"\\$\\{(resources(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}", =~"\\$\\{(bundle(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}", =~"\\$\\{(workspace(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}", =~"\\$\\{(artifacts(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	#float64: matchN(1, [number, =~"\\$\\{(resources(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}", =~"\\$\\{(bundle(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}", =~"\\$\\{(workspace(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}", =~"\\$\\{(artifacts(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	#int: matchN(1, [int, =~"\\$\\{(resources(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}", =~"\\$\\{(bundle(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}", =~"\\$\\{(workspace(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}", =~"\\$\\{(artifacts(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	#int64: matchN(1, [int, =~"\\$\\{(resources(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}", =~"\\$\\{(bundle(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}", =~"\\$\\{(workspace(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}", =~"\\$\\{(artifacts(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	#interface: _

	#map: _

	#slice: _

	#string: string

	_#defs: "/$defs/github.com/databricks/cli/bundle/config.Artifact": matchN(1, [close({
		// An optional set of build commands to run locally before
		// deployment.
		build?: #string

		// Whether to patch the wheel version dynamically based on the
		// timestamp of the whl file. If this is set to `true`, new code
		// can be deployed without having to update the version in
		// `setup.py` or `pyproject.toml`. This setting is only valid
		// when `type` is set to `whl`. See
		// [\_](/dev-tools/bundles/settings.md#bundle-syntax-mappings-artifacts).
		dynamic_version?: #bool

		// The executable type. Valid values are `bash`, `sh`, and `cmd`.
		executable?: _#defs."/$defs/github.com/databricks/cli/libs/exec.ExecutableType"

		// The relative or absolute path to the built artifact files.
		files?: _#defs."/$defs/slice/github.com/databricks/cli/bundle/config.ArtifactFile"

		// The local path of the directory for the artifact.
		path?: #string

		// Required if the artifact is a Python wheel. The type of the
		// artifact. Valid values are `whl` and `jar`.
		type?: _#defs."/$defs/github.com/databricks/cli/bundle/config.ArtifactType"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config.ArtifactFile": matchN(1, [close({
		// Required. The artifact source file.
		source!: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config.ArtifactType": string

	_#defs: "/$defs/github.com/databricks/cli/bundle/config.Bundle": matchN(1, [close({
		// The ID of a cluster to use to run the bundle.
		cluster_id?: #string

		// Deprecated. The ID of the compute to use to run the bundle.
		compute_id?: #string

		// The Databricks CLI version to use for the bundle.
		databricks_cli_version?: #string

		// The definition of the bundle deployment
		deployment?: _#defs."/$defs/github.com/databricks/cli/bundle/config.Deployment"

		// The Git version control details that are associated with your
		// bundle.
		git?: _#defs."/$defs/github.com/databricks/cli/bundle/config.Git"

		// The name of the bundle.
		name!: #string

		// Reserved. A Universally Unique Identifier (UUID) for the bundle
		// that uniquely identifies the bundle in internal Databricks
		// systems. This is generated when a bundle project is
		// initialized using a Databricks template (using the `databricks
		// bundle init` command).
		uuid?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config.Command": string

	_#defs: "/$defs/github.com/databricks/cli/bundle/config.Deployment": matchN(1, [close({
		// Whether to fail on active runs. If this is set to true a
		// deployment that is running can be interrupted.
		fail_on_active_runs?: #bool

		// The deployment lock attributes.
		lock?: _#defs."/$defs/github.com/databricks/cli/bundle/config.Lock"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config.Experimental": matchN(1, [close({
		// The PyDABs configuration.
		pydabs?: _#defs."/$defs/github.com/databricks/cli/bundle/config.PyDABs" @deprecated()

		// Configures loading of Python code defined with
		// 'databricks-bundles' package.
		python?: _#defs."/$defs/github.com/databricks/cli/bundle/config.Python"

		// Whether to use a Python wheel wrapper.
		python_wheel_wrapper?: #bool

		// The commands to run.
		scripts?: _#defs."/$defs/map/github.com/databricks/cli/bundle/config.Command"

		// Determines whether to skip cleaning up the .internal folder
		skip_artifact_cleanup?: #bool

		// Skip adding the prefix that is either set in
		// `presets.name_prefix` or computed when `mode: development`
		// is set, to the names of UC schemas defined in the bundle.
		skip_name_prefix_for_schema?: #bool

		// Whether to use the legacy run_as behavior.
		use_legacy_run_as?: #bool
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config.Git": matchN(1, [close({
		// The Git branch name.
		branch?: #string

		// The origin URL of the repository.
		origin_url?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config.Lock": matchN(1, [close({
		// Whether this lock is enabled.
		enabled?: #bool

		// Whether to force this lock if it is enabled.
		force?: #bool
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config.Mode": string

	_#defs: "/$defs/github.com/databricks/cli/bundle/config.Presets": matchN(1, [close({
		// Whether to enable dynamic_version on all artifacts.
		artifacts_dynamic_version?: #bool

		// The maximum concurrent runs for a job.
		jobs_max_concurrent_runs?: #int

		// The prefix for job runs of the bundle.
		name_prefix?: #string

		// Whether pipeline deployments should be locked in development
		// mode.
		pipelines_development?: #bool

		// Whether to link the deployment to the bundle source.
		source_linked_deployment?: #bool

		// The tags for the bundle deployment.
		tags?: _#defs."/$defs/map/string"

		// A pause status to apply to all job triggers and schedules.
		// Valid values are PAUSED or UNPAUSED.
		trigger_pause_status?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config.PyDABs": matchN(1, [close({
		// Whether or not PyDABs (Private Preview) is enabled
		enabled?: #bool
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config.Python": matchN(1, [close({
		// Mutators contains a list of fully qualified function paths to
		// mutator functions.
		//
		// Example: ["my_project.mutators:add_default_cluster"]
		mutators?: _#defs."/$defs/slice/string"

		// Resources contains a list of fully qualified function paths to
		// load resources
		// defined in Python code.
		//
		// Example: ["my_project.resources:load_resources"]
		resources?: _#defs."/$defs/slice/string"

		// VEnvPath is path to the virtual environment.
		//
		// If enabled, Python code will execute within this environment.
		// If disabled,
		// it defaults to using the Python interpreter available in the
		// current shell.
		venv_path?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config.Resources": matchN(1, [close({
		// The app resource defines a Databricks app.
		apps?: _#defs."/$defs/map/github.com/databricks/cli/bundle/config/resources.App"

		// The cluster definitions for the bundle, where each key is the
		// name of a cluster.
		clusters?: _#defs."/$defs/map/github.com/databricks/cli/bundle/config/resources.Cluster"

		// The dashboard definitions for the bundle, where each key is the
		// name of the dashboard.
		dashboards?:         _#defs."/$defs/map/github.com/databricks/cli/bundle/config/resources.Dashboard"
		database_catalogs?:  _#defs."/$defs/map/github.com/databricks/cli/bundle/config/resources.DatabaseCatalog"
		database_instances?: _#defs."/$defs/map/github.com/databricks/cli/bundle/config/resources.DatabaseInstance"

		// The experiment definitions for the bundle, where each key is
		// the name of the experiment.
		experiments?: _#defs."/$defs/map/github.com/databricks/cli/bundle/config/resources.MlflowExperiment"

		// The job definitions for the bundle, where each key is the name
		// of the job.
		jobs?: _#defs."/$defs/map/github.com/databricks/cli/bundle/config/resources.Job"

		// The model serving endpoint definitions for the bundle, where
		// each key is the name of the model serving endpoint.
		model_serving_endpoints?: _#defs."/$defs/map/github.com/databricks/cli/bundle/config/resources.ModelServingEndpoint"

		// The model definitions for the bundle, where each key is the
		// name of the model.
		models?: _#defs."/$defs/map/github.com/databricks/cli/bundle/config/resources.MlflowModel"

		// The pipeline definitions for the bundle, where each key is the
		// name of the pipeline.
		pipelines?: _#defs."/$defs/map/github.com/databricks/cli/bundle/config/resources.Pipeline"

		// The quality monitor definitions for the bundle, where each key
		// is the name of the quality monitor.
		quality_monitors?: _#defs."/$defs/map/github.com/databricks/cli/bundle/config/resources.QualityMonitor"

		// The registered model definitions for the bundle, where each key
		// is the name of the Unity Catalog registered model.
		registered_models?: _#defs."/$defs/map/github.com/databricks/cli/bundle/config/resources.RegisteredModel"

		// The schema definitions for the bundle, where each key is the
		// name of the schema.
		schemas?: _#defs."/$defs/map/github.com/databricks/cli/bundle/config/resources.Schema"

		// The secret scope definitions for the bundle, where each key is
		// the name of the secret scope.
		secret_scopes?: _#defs."/$defs/map/github.com/databricks/cli/bundle/config/resources.SecretScope"

		// The SQL warehouse definitions for the bundle, where each key is
		// the name of the warehouse.
		sql_warehouses?:         _#defs."/$defs/map/github.com/databricks/cli/bundle/config/resources.SqlWarehouse"
		synced_database_tables?: _#defs."/$defs/map/github.com/databricks/cli/bundle/config/resources.SyncedDatabaseTable"

		// The volume definitions for the bundle, where each key is the
		// name of the volume.
		volumes?: _#defs."/$defs/map/github.com/databricks/cli/bundle/config/resources.Volume"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config.Script": matchN(1, [close({
		content!: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config.Sync": matchN(1, [close({
		// A list of files or folders to exclude from the bundle.
		exclude?: _#defs."/$defs/slice/string"

		// A list of files or folders to include in the bundle.
		include?: _#defs."/$defs/slice/string"

		// The local folder paths, which can be outside the bundle root,
		// to synchronize to the workspace when the bundle is deployed.
		paths?: _#defs."/$defs/slice/string"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config.Target": matchN(1, [close({
		// The artifacts to include in the target deployment.
		artifacts?: _#defs."/$defs/map/github.com/databricks/cli/bundle/config.Artifact"

		// The bundle attributes when deploying to this target.
		bundle?: _#defs."/$defs/github.com/databricks/cli/bundle/config.Bundle"

		// The ID of the cluster to use for this target.
		cluster_id?: #string

		// Deprecated. The ID of the compute to use for this target.
		compute_id?: #string @deprecated()

		// Whether this target is the default target.
		default?: #bool

		// The Git version control settings for the target.
		git?: _#defs."/$defs/github.com/databricks/cli/bundle/config.Git"

		// The deployment mode for the target.
		mode?: _#defs."/$defs/github.com/databricks/cli/bundle/config.Mode"

		// The permissions for deploying and running the bundle in the
		// target.
		permissions?: _#defs."/$defs/slice/github.com/databricks/cli/bundle/config/resources.Permission"

		// The deployment presets for the target.
		presets?: _#defs."/$defs/github.com/databricks/cli/bundle/config.Presets"

		// The resource definitions for the target.
		resources?: _#defs."/$defs/github.com/databricks/cli/bundle/config.Resources"

		// The identity to use to run the bundle.
		run_as?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.JobRunAs"

		// The local paths to sync to the target workspace when a bundle
		// is run or deployed.
		sync?: _#defs."/$defs/github.com/databricks/cli/bundle/config.Sync"

		// The custom variable definitions for the target.
		variables?: _#defs."/$defs/map/github.com/databricks/cli/bundle/config/variable.TargetVariable"

		// The Databricks workspace for the target.
		workspace?: _#defs."/$defs/github.com/databricks/cli/bundle/config.Workspace"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config.Workspace": matchN(1, [close({
		// The artifact path to use within the workspace for both
		// deployments and workflow runs
		artifact_path?: #string

		// The authentication type.
		auth_type?: #string

		// The Azure client ID
		azure_client_id?: #string

		// The Azure environment
		azure_environment?: #string

		// The Azure login app ID
		azure_login_app_id?: #string

		// The Azure tenant ID
		azure_tenant_id?: #string

		// Whether to use MSI for Azure
		azure_use_msi?: #bool

		// The Azure workspace resource ID
		azure_workspace_resource_id?: #string

		// The client ID for the workspace
		client_id?: #string

		// The file path to use within the workspace for both deployments
		// and workflow runs
		file_path?: #string

		// The Google service account name
		google_service_account?: #string

		// The Databricks workspace host URL
		host?: #string

		// The Databricks workspace profile name
		profile?: #string

		// The workspace resource path
		resource_path?: #string

		// The Databricks workspace root path
		root_path?: #string

		// The workspace state path
		state_path?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.App": matchN(1, [close({
		// The active deployment of the app. A deployment is considered
		// active when it has been deployed
		// to the app compute.
		active_deployment?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppDeployment"
		app_status?:        _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/apps.ApplicationStatus"
		budget_policy_id?:  #string
		compute_status?:    _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/apps.ComputeStatus"
		config?:            _#defs."/$defs/map/interface"

		// The creation time of the app. Formatted timestamp in ISO 6801.
		create_time?: #string

		// The email of the user that created the app.
		creator?: #string

		// The default workspace file system path of the source code from
		// which app deployment are
		// created. This field tracks the workspace source code path of
		// the last active deployment.
		default_source_code_path?: #string

		// The description of the app.
		description?:                #string
		effective_budget_policy_id?: #string

		// The effective api scopes granted to the user access token.
		effective_user_api_scopes?: _#defs."/$defs/slice/string"

		// The unique identifier of the app.
		id?: #string

		// Lifecycle is a struct that contains the lifecycle settings for
		// a resource. It controls the behavior of the resource when it
		// is deployed or destroyed.
		lifecycle?: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.Lifecycle"

		// The name of the app. The name must contain only lowercase
		// alphanumeric characters and hyphens.
		// It must be unique within the workspace.
		name!:                      #string
		oauth2_app_client_id?:      #string
		oauth2_app_integration_id?: #string

		// The pending deployment of the app. A deployment is considered
		// pending when it is being prepared
		// for deployment to the app compute.
		pending_deployment?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppDeployment"
		permissions?:        _#defs."/$defs/slice/github.com/databricks/cli/bundle/config/resources.AppPermission"

		// Resources for the app.
		resources?:                   _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/apps.AppResource"
		service_principal_client_id?: #string
		service_principal_id?:        #int64
		service_principal_name?:      #string
		source_code_path!:            #string

		// The update time of the app. Formatted timestamp in ISO 6801.
		update_time?: #string

		// The email of the user that last updated the app.
		updater?: #string

		// The URL of the app once it is deployed.
		url?:             #string
		user_api_scopes?: _#defs."/$defs/slice/string"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.AppPermission": matchN(1, [close({
		group_name?:             #string
		level!:                  _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.AppPermissionLevel"
		service_principal_name?: #string
		user_name?:              #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.AppPermissionLevel": matchN(1, ["CAN_MANAGE" | "CAN_USE", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.Cluster": matchN(1, [close({
		// When set to true, fixed and default values from the policy will
		// be used for fields that are omitted. When set to false, only
		// fixed values from the policy will be applied.
		apply_policy_default_values?: #bool

		// Parameters needed in order to automatically scale clusters up
		// and down based on load.
		// Note: autoscaling works best with DB runtime versions 3.0 or
		// later.
		autoscale?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.AutoScale"

		// Automatically terminates the cluster after it is inactive for
		// this time in minutes. If not set,
		// this cluster will not be automatically terminated. If
		// specified, the threshold must be between
		// 10 and 10000 minutes.
		// Users can also set this value to 0 to explicitly disable
		// automatic termination.
		autotermination_minutes?: #int

		// Attributes related to clusters running on Amazon Web Services.
		// If not specified at cluster creation, a set of default values
		// will be used.
		aws_attributes?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.AwsAttributes"

		// Attributes related to clusters running on Microsoft Azure.
		// If not specified at cluster creation, a set of default values
		// will be used.
		azure_attributes?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.AzureAttributes"

		// The configuration for delivering spark logs to a long-term
		// storage destination.
		// Three kinds of destinations (DBFS, S3 and Unity Catalog
		// volumes) are supported. Only one destination can be specified
		// for one cluster. If the conf is given, the logs will be
		// delivered to the destination every
		// `5 mins`. The destination of driver logs is
		// `$destination/$clusterId/driver`, while
		// the destination of executor logs is
		// `$destination/$clusterId/executor`.
		cluster_log_conf?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.ClusterLogConf"

		// Cluster name requested by the user. This doesn't have to be
		// unique.
		// If not specified at creation, the cluster name will be an empty
		// string.
		// For job clusters, the cluster name is automatically set based
		// on the job and job run IDs.
		cluster_name?: #string

		// Additional tags for cluster resources. Databricks will tag all
		// cluster resources (e.g., AWS
		// instances and EBS volumes) with these tags in addition to
		// `default_tags`. Notes:
		//
		// - Currently, Databricks allows at most 45 custom tags
		//
		// - Clusters can only reuse cloud resources if the resources'
		// tags are a subset of the cluster tags
		custom_tags?:        _#defs."/$defs/map/string"
		data_security_mode?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.DataSecurityMode"
		docker_image?:       _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.DockerImage"

		// The optional ID of the instance pool for the driver of the
		// cluster belongs.
		// The pool cluster uses the instance pool with id
		// (instance_pool_id) if the driver pool is not
		// assigned.
		driver_instance_pool_id?: #string

		// The node type of the Spark driver.
		// Note that this field is optional; if unset, the driver node
		// type will be set as the same value
		// as `node_type_id` defined above.
		//
		// This field, along with node_type_id, should not be set if
		// virtual_cluster_size is set.
		// If both driver_node_type_id, node_type_id, and
		// virtual_cluster_size are specified, driver_node_type_id and
		// node_type_id take precedence.
		driver_node_type_id?: #string

		// Autoscaling Local Storage: when enabled, this cluster will
		// dynamically acquire additional disk
		// space when its Spark workers are running low on disk space.
		// This feature requires specific AWS
		// permissions to function correctly - refer to the User Guide for
		// more details.
		enable_elastic_disk?: #bool

		// Whether to enable LUKS on cluster VMs' local disks
		enable_local_disk_encryption?: #bool

		// Attributes related to clusters running on Google Cloud
		// Platform.
		// If not specified at cluster creation, a set of default values
		// will be used.
		gcp_attributes?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.GcpAttributes"

		// The configuration for storing init scripts. Any number of
		// destinations can be specified.
		// The scripts are executed sequentially in the order provided.
		// If `cluster_log_conf` is specified, init script logs are sent
		// to `<destination>/<cluster-ID>/init_scripts`.
		init_scripts?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/compute.InitScriptInfo"

		// The optional ID of the instance pool to which the cluster
		// belongs.
		instance_pool_id?: #string

		// This field can only be used when `kind = CLASSIC_PREVIEW`.
		//
		// When set to true, Databricks will automatically set single node
		// related `custom_tags`, `spark_conf`, and `num_workers`
		is_single_node?: #bool
		kind?:           _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.Kind"

		// Lifecycle is a struct that contains the lifecycle settings for
		// a resource. It controls the behavior of the resource when it
		// is deployed or destroyed.
		lifecycle?: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.Lifecycle"

		// This field encodes, through a single value, the resources
		// available to each of
		// the Spark nodes in this cluster. For example, the Spark nodes
		// can be provisioned
		// and optimized for memory or compute intensive workloads. A list
		// of available node
		// types can be retrieved by using the
		// :method:clusters/listNodeTypes API call.
		node_type_id?: #string

		// Number of worker nodes that this cluster should have. A cluster
		// has one Spark Driver
		// and `num_workers` Executors for a total of `num_workers` + 1
		// Spark nodes.
		//
		// Note: When reading the properties of a cluster, this field
		// reflects the desired number
		// of workers rather than the actual current number of workers.
		// For instance, if a cluster
		// is resized from 5 to 10 workers, this field will immediately be
		// updated to reflect
		// the target size of 10 workers, whereas the workers listed in
		// `spark_info` will gradually
		// increase from 5 to 10 as the new nodes are provisioned.
		num_workers?: #int
		permissions?: _#defs."/$defs/slice/github.com/databricks/cli/bundle/config/resources.ClusterPermission"

		// The ID of the cluster policy used to create the cluster if
		// applicable.
		policy_id?: #string

		// If set, what the configurable throughput (in Mb/s) for the
		// remote disk is. Currently only supported for GCP
		// HYPERDISK_BALANCED disks.
		remote_disk_throughput?: #int
		runtime_engine?:         _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.RuntimeEngine"

		// Single user name if data_security_mode is `SINGLE_USER`
		single_user_name?: #string

		// An object containing a set of optional, user-specified Spark
		// configuration key-value pairs.
		// Users can also pass in a string of extra JVM options to the
		// driver and the executors via
		// `spark.driver.extraJavaOptions` and
		// `spark.executor.extraJavaOptions` respectively.
		spark_conf?: _#defs."/$defs/map/string"

		// An object containing a set of optional, user-specified
		// environment variable key-value pairs.
		// Please note that key-value pair of the form (X,Y) will be
		// exported as is (i.e.,
		// `export X='Y'`) while launching the driver and workers.
		//
		// In order to specify an additional set of
		// `SPARK_DAEMON_JAVA_OPTS`, we recommend appending
		// them to `$SPARK_DAEMON_JAVA_OPTS` as shown in the example
		// below. This ensures that all
		// default databricks managed environmental variables are included
		// as well.
		//
		// Example Spark environment variables:
		// `{"SPARK_WORKER_MEMORY": "28000m", "SPARK_LOCAL_DIRS":
		// "/local_disk0"}` or
		// `{"SPARK_DAEMON_JAVA_OPTS": "$SPARK_DAEMON_JAVA_OPTS
		// -Dspark.shuffle.service.enabled=true"}`
		spark_env_vars?: _#defs."/$defs/map/string"

		// The Spark version of the cluster, e.g. `3.3.x-scala2.11`.
		// A list of available Spark versions can be retrieved by using
		// the :method:clusters/sparkVersions API call.
		spark_version?: #string

		// SSH public key contents that will be added to each Spark node
		// in this cluster. The
		// corresponding private keys can be used to login with the user
		// name `ubuntu` on port `2200`.
		// Up to 10 keys can be specified.
		ssh_public_keys?: _#defs."/$defs/slice/string"

		// If set, what the total initial volume size (in GB) of the
		// remote disks should be. Currently only supported for GCP
		// HYPERDISK_BALANCED disks.
		total_initial_remote_disk_size?: #int

		// This field can only be used when `kind = CLASSIC_PREVIEW`.
		//
		// `effective_spark_version` is determined by `spark_version` (DBR
		// release), this field `use_ml_runtime`, and whether
		// `node_type_id` is gpu node or not.
		use_ml_runtime?: #bool
		workload_type?:  _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.WorkloadType"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.ClusterPermission": matchN(1, [close({
		group_name?:             #string
		level!:                  _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.ClusterPermissionLevel"
		service_principal_name?: #string
		user_name?:              #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.ClusterPermissionLevel": matchN(1, ["CAN_MANAGE" | "CAN_RESTART" | "CAN_ATTACH_TO", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.Dashboard": matchN(1, [close({
		// The timestamp of when the dashboard was created.
		create_time?: #string

		// UUID identifying the dashboard.
		dashboard_id?: #string

		// The display name of the dashboard.
		display_name?:      #string
		embed_credentials?: #bool

		// The etag for the dashboard. Can be optionally provided on
		// updates to ensure that the dashboard
		// has not been modified since the last read.
		// This field is excluded in List Dashboards responses.
		etag?:      #string
		file_path?: #string

		// Lifecycle is a struct that contains the lifecycle settings for
		// a resource. It controls the behavior of the resource when it
		// is deployed or destroyed.
		lifecycle?: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.Lifecycle"

		// The state of the dashboard resource. Used for tracking trashed
		// status.
		lifecycle_state?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/dashboards.LifecycleState"

		// The workspace path of the folder containing the dashboard.
		// Includes leading slash and no
		// trailing slash.
		// This field is excluded in List Dashboards responses.
		parent_path?: #string

		// The workspace path of the dashboard asset, including the file
		// name.
		// Exported dashboards always have the file extension
		// `.lvdash.json`.
		// This field is excluded in List Dashboards responses.
		path?:        #string
		permissions?: _#defs."/$defs/slice/github.com/databricks/cli/bundle/config/resources.DashboardPermission"

		// The contents of the dashboard in serialized string form.
		// This field is excluded in List Dashboards responses.
		// Use the [get dashboard
		// API](https://docs.databricks.com/api/workspace/lakeview/get)
		// to retrieve an example response, which includes the
		// `serialized_dashboard` field.
		// This field provides the structure of the JSON string that
		// represents the dashboard's
		// layout and components.
		serialized_dashboard?: #interface

		// The timestamp of when the dashboard was last updated by the
		// user.
		// This field is excluded in List Dashboards responses.
		update_time?: #string

		// The warehouse ID used to run the dashboard.
		warehouse_id?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.DashboardPermission": matchN(1, [close({
		group_name?:             #string
		level!:                  _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.DashboardPermissionLevel"
		service_principal_name?: #string
		user_name?:              #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.DashboardPermissionLevel": matchN(1, ["CAN_READ" | "CAN_RUN" | "CAN_EDIT" | "CAN_MANAGE", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.DatabaseCatalog": matchN(1, [close({
		create_database_if_not_exists?: #bool

		// The name of the DatabaseInstance housing the database.
		database_instance_name!: #string

		// The name of the database (in a instance) associated with the
		// catalog.
		database_name!: #string

		// Lifecycle is a struct that contains the lifecycle settings for
		// a resource. It controls the behavior of the resource when it
		// is deployed or destroyed.
		lifecycle?: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.Lifecycle"

		// The name of the catalog in UC.
		name!: #string
		uid?:  #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.DatabaseInstance": matchN(1, [close({
		// The sku of the instance. Valid values are "CU_1", "CU_2",
		// "CU_4", "CU_8".
		capacity?: #string

		// The refs of the child instances. This is only available if the
		// instance is
		// parent instance.
		child_instance_refs?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/database.DatabaseInstanceRef"

		// The timestamp when the instance was created.
		creation_time?: #string

		// The email of the creator of the instance.
		creator?: #string

		// xref AIP-129. `enable_pg_native_login` is owned by the client,
		// while `effective_enable_pg_native_login` is owned by the
		// server.
		// `enable_pg_native_login` will only be set in Create/Update
		// response messages if and only if the user provides the field
		// via the request.
		// `effective_enable_pg_native_login` on the other hand will
		// always bet set in all response messages
		// (Create/Update/Get/List).
		effective_enable_pg_native_login?: #bool

		// xref AIP-129. `enable_readable_secondaries` is owned by the
		// client, while `effective_enable_readable_secondaries` is owned
		// by the server.
		// `enable_readable_secondaries` will only be set in Create/Update
		// response messages if and only if the user provides the field
		// via the request.
		// `effective_enable_readable_secondaries` on the other hand will
		// always bet set in all response messages
		// (Create/Update/Get/List).
		effective_enable_readable_secondaries?: #bool

		// xref AIP-129. `node_count` is owned by the client, while
		// `effective_node_count` is owned by the server.
		// `node_count` will only be set in Create/Update response
		// messages if and only if the user provides the field via the
		// request.
		// `effective_node_count` on the other hand will always bet set in
		// all response messages (Create/Update/Get/List).
		effective_node_count?: #int

		// xref AIP-129. `retention_window_in_days` is owned by the
		// client, while `effective_retention_window_in_days` is owned by
		// the server.
		// `retention_window_in_days` will only be set in Create/Update
		// response messages if and only if the user provides the field
		// via the request.
		// `effective_retention_window_in_days` on the other hand will
		// always bet set in all response messages
		// (Create/Update/Get/List).
		effective_retention_window_in_days?: #int

		// xref AIP-129. `stopped` is owned by the client, while
		// `effective_stopped` is owned by the server.
		// `stopped` will only be set in Create/Update response messages
		// if and only if the user provides the field via the request.
		// `effective_stopped` on the other hand will always bet set in
		// all response messages (Create/Update/Get/List).
		effective_stopped?: #bool

		// Whether the instance has PG native password login enabled.
		// Defaults to true.
		enable_pg_native_login?: #bool

		// Whether to enable secondaries to serve read-only traffic.
		// Defaults to false.
		enable_readable_secondaries?: #bool

		// Lifecycle is a struct that contains the lifecycle settings for
		// a resource. It controls the behavior of the resource when it
		// is deployed or destroyed.
		lifecycle?: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.Lifecycle"

		// The name of the instance. This is the unique identifier for the
		// instance.
		name!: #string

		// The number of nodes in the instance, composed of 1 primary and
		// 0 or more secondaries. Defaults to
		// 1 primary and 0 secondaries.
		node_count?: #int

		// The ref of the parent instance. This is only available if the
		// instance is
		// child instance.
		// Input: For specifying the parent instance to create a child
		// instance. Optional.
		// Output: Only populated if provided as input to create a child
		// instance.
		parent_instance_ref?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/database.DatabaseInstanceRef"
		permissions?:         _#defs."/$defs/slice/github.com/databricks/cli/bundle/config/resources.DatabaseInstancePermission"

		// The version of Postgres running on the instance.
		pg_version?: #string

		// The DNS endpoint to connect to the instance for read only
		// access. This is only available if
		// enable_readable_secondaries is true.
		read_only_dns?: #string

		// The DNS endpoint to connect to the instance for read+write
		// access.
		read_write_dns?: #string

		// The retention window for the instance. This is the time window
		// in days
		// for which the historical data is retained. The default value is
		// 7 days.
		// Valid values are 2 to 35 days.
		retention_window_in_days?: #int

		// The current state of the instance.
		state?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/database.DatabaseInstanceState"

		// Whether the instance is stopped.
		stopped?: #bool

		// An immutable UUID identifier for the instance.
		uid?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.DatabaseInstancePermission": matchN(1, [close({
		group_name?:             #string
		level!:                  _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.DatabaseInstancePermissionLevel"
		service_principal_name?: #string
		user_name?:              #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.DatabaseInstancePermissionLevel": matchN(1, ["CAN_CREATE" | "CAN_USE" | "CAN_MANAGE", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.Grant": matchN(1, [close({
		// The name of the principal that will be granted privileges
		principal!: #string

		// The privileges to grant to the specified entity
		privileges!: _#defs."/$defs/slice/string"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.Job": matchN(1, [close({
		// The id of the user specified budget policy to use for this job.
		// If not specified, a default budget policy may be applied when
		// creating or modifying the job.
		// See `effective_budget_policy_id` for the budget policy used by
		// this workload.
		budget_policy_id?: #string

		// An optional continuous property for this job. The continuous
		// property will ensure that there is always one run executing.
		// Only one of `schedule` and `continuous` can be used.
		continuous?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.Continuous"

		// An optional description for the job. The maximum length is
		// 27700 characters in UTF-8 encoding.
		description?: #string

		// An optional set of email addresses that is notified when runs
		// of this job begin or complete as well as when this job is
		// deleted.
		email_notifications?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.JobEmailNotifications"

		// A list of task execution environment specifications that can be
		// referenced by serverless tasks of this job.
		// An environment is required to be present for serverless tasks.
		// For serverless notebook tasks, the environment is accessible in
		// the notebook environment panel.
		// For other serverless tasks, the task environment is required to
		// be specified using environment_key in the task settings.
		environments?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/jobs.JobEnvironment"

		// An optional specification for a remote Git repository
		// containing the source code used by tasks. Version-controlled
		// source code is supported by notebook, dbt, Python script, and
		// SQL File tasks.
		//
		// If `git_source` is set, these tasks retrieve the file from the
		// remote repository by default. However, this behavior can be
		// overridden by setting `source` to `WORKSPACE` on the task.
		//
		// Note: dbt and SQL File tasks support only version-controlled
		// sources. If dbt or SQL File tasks are used, `git_source` must
		// be defined on the job.
		git_source?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.GitSource"
		health?:     _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.JobsHealthRules"

		// A list of job cluster specifications that can be shared and
		// reused by tasks of this job. Libraries cannot be declared in a
		// shared job cluster. You must declare dependent libraries in
		// task settings.
		job_clusters?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/jobs.JobCluster"

		// Lifecycle is a struct that contains the lifecycle settings for
		// a resource. It controls the behavior of the resource when it
		// is deployed or destroyed.
		lifecycle?: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.Lifecycle"

		// An optional maximum allowed number of concurrent runs of the
		// job.
		// Set this value if you want to be able to execute multiple runs
		// of the same job concurrently.
		// This is useful for example if you trigger your job on a
		// frequent schedule and want to allow consecutive runs to
		// overlap with each other, or if you want to trigger multiple
		// runs which differ by their input parameters.
		// This setting affects only new runs. For example, suppose the
		// job’s concurrency is 4 and there are 4 concurrent active runs.
		// Then setting the concurrency to 3 won’t kill any of the active
		// runs.
		// However, from then on, new runs are skipped unless there are
		// fewer than 3 active runs.
		// This value cannot exceed 1000. Setting this value to `0` causes
		// all new runs to be skipped.
		max_concurrent_runs?: #int

		// An optional name for the job. The maximum length is 4096 bytes
		// in UTF-8 encoding.
		name?: #string

		// Optional notification settings that are used when sending
		// notifications to each of the `email_notifications` and
		// `webhook_notifications` for this job.
		notification_settings?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.JobNotificationSettings"

		// Job-level parameter definitions
		parameters?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/jobs.JobParameterDefinition"

		// The performance mode on a serverless job. This field determines
		// the level of compute performance or cost-efficiency for the
		// run.
		//
		// * `STANDARD`: Enables cost-efficient execution of serverless
		// workloads.
		// * `PERFORMANCE_OPTIMIZED`: Prioritizes fast startup and
		// execution times through rapid scaling and optimized cluster
		// performance.
		performance_target?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.PerformanceTarget"
		permissions?:        _#defs."/$defs/slice/github.com/databricks/cli/bundle/config/resources.JobPermission"

		// The queue settings of the job.
		queue?:  _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.QueueSettings"
		run_as?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.JobRunAs"

		// An optional periodic schedule for this job. The default
		// behavior is that the job only runs when triggered by clicking
		// “Run Now” in the Jobs UI or sending an API request to
		// `runNow`.
		schedule?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.CronSchedule"

		// A map of tags associated with the job. These are forwarded to
		// the cluster as cluster tags for jobs clusters, and are subject
		// to the same limitations as cluster tags. A maximum of 25 tags
		// can be added to the job.
		tags?: _#defs."/$defs/map/string"

		// A list of task specifications to be executed by this job.
		// It supports up to 1000 elements in write endpoints
		// (:method:jobs/create, :method:jobs/reset, :method:jobs/update,
		// :method:jobs/submit).
		// Read endpoints return only 100 tasks. If more than 100 tasks
		// are available, you can paginate through them using
		// :method:jobs/get. Use the `next_page_token` field at the
		// object root to determine if more results are available.
		tasks?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/jobs.Task"

		// An optional timeout applied to each run of this job. A value of
		// `0` means no timeout.
		timeout_seconds?: #int

		// A configuration to trigger a run when certain conditions are
		// met. The default behavior is that the job runs only when
		// triggered by clicking “Run Now” in the Jobs UI or sending an
		// API request to `runNow`.
		trigger?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.TriggerSettings"

		// The id of the user specified usage policy to use for this job.
		// If not specified, a default usage policy may be applied when
		// creating or modifying the job.
		// See `effective_usage_policy_id` for the usage policy used by
		// this workload.
		usage_policy_id?: #string

		// A collection of system notification IDs to notify when runs of
		// this job begin or complete.
		webhook_notifications?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.WebhookNotifications"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.JobPermission": matchN(1, [close({
		group_name?:             #string
		level!:                  _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.JobPermissionLevel"
		service_principal_name?: #string
		user_name?:              #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.JobPermissionLevel": matchN(1, ["CAN_MANAGE" | "CAN_MANAGE_RUN" | "CAN_VIEW" | "IS_OWNER", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.Lifecycle": matchN(1, [close({
		// Lifecycle setting to prevent the resource from being destroyed.
		prevent_destroy?: #bool
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.MlflowExperiment": matchN(1, [close({
		// Location where artifacts for the experiment are stored.
		artifact_location?: #string

		// Creation time
		creation_time?: #int64

		// Unique identifier for the experiment.
		experiment_id?: #string

		// Last update time
		last_update_time?: #int64

		// Lifecycle is a struct that contains the lifecycle settings for
		// a resource. It controls the behavior of the resource when it
		// is deployed or destroyed.
		lifecycle?: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.Lifecycle"

		// Current life cycle stage of the experiment: "active" or
		// "deleted".
		// Deleted experiments are not returned by APIs.
		lifecycle_stage?: #string

		// Human readable name that identifies the experiment.
		name?:        #string
		permissions?: _#defs."/$defs/slice/github.com/databricks/cli/bundle/config/resources.MlflowExperimentPermission"

		// Tags: Additional metadata key-value pairs.
		tags?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/ml.ExperimentTag"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.MlflowExperimentPermission": matchN(1, [close({
		group_name?:             #string
		level!:                  _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.MlflowExperimentPermissionLevel"
		service_principal_name?: #string
		user_name?:              #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.MlflowExperimentPermissionLevel": matchN(1, ["CAN_MANAGE" | "CAN_EDIT" | "CAN_READ", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.MlflowModel": matchN(1, [close({
		// Optional description for registered model.
		description?: #string

		// Lifecycle is a struct that contains the lifecycle settings for
		// a resource. It controls the behavior of the resource when it
		// is deployed or destroyed.
		lifecycle?: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.Lifecycle"

		// Register models under this name
		name!:        #string
		permissions?: _#defs."/$defs/slice/github.com/databricks/cli/bundle/config/resources.MlflowModelPermission"

		// Additional metadata for registered model.
		tags?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/ml.ModelTag"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.MlflowModelPermission": matchN(1, [close({
		group_name?:             #string
		level!:                  _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.MlflowModelPermissionLevel"
		service_principal_name?: #string
		user_name?:              #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.MlflowModelPermissionLevel": matchN(1, ["CAN_EDIT" | "CAN_MANAGE" | "CAN_MANAGE_STAGING_VERSIONS" | "CAN_MANAGE_PRODUCTION_VERSIONS" | "CAN_READ", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.ModelServingEndpoint": matchN(1, [close({
		// The AI Gateway configuration for the serving endpoint. NOTE:
		// External model, provisioned throughput, and pay-per-token
		// endpoints are fully supported; agent endpoints currently only
		// support inference tables.
		ai_gateway?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.AiGatewayConfig"

		// The budget policy to be applied to the serving endpoint.
		budget_policy_id?: #string

		// The core config of the serving endpoint.
		config?:      _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.EndpointCoreConfigInput"
		description?: #string

		// Email notification settings.
		email_notifications?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.EmailNotifications"

		// Lifecycle is a struct that contains the lifecycle settings for
		// a resource. It controls the behavior of the resource when it
		// is deployed or destroyed.
		lifecycle?: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.Lifecycle"

		// The name of the serving endpoint. This field is required and
		// must be unique across a Databricks workspace.
		// An endpoint name can consist of alphanumeric characters,
		// dashes, and underscores.
		name!:        #string
		permissions?: _#defs."/$defs/slice/github.com/databricks/cli/bundle/config/resources.ModelServingEndpointPermission"

		// Rate limits to be applied to the serving endpoint. NOTE: this
		// field is deprecated, please use AI Gateway to manage rate
		// limits.
		rate_limits?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/serving.RateLimit" @deprecated()

		// Enable route optimization for the serving endpoint.
		route_optimized?: #bool

		// Tags to be attached to the serving endpoint and automatically
		// propagated to billing logs.
		tags?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/serving.EndpointTag"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.ModelServingEndpointPermission": matchN(1, [close({
		group_name?:             #string
		level!:                  _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.ModelServingEndpointPermissionLevel"
		service_principal_name?: #string
		user_name?:              #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.ModelServingEndpointPermissionLevel": matchN(1, ["CAN_MANAGE" | "CAN_QUERY" | "CAN_VIEW", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.Permission": matchN(1, [close({
		// The name of the group that has the permission set in level.
		group_name?: #string

		// The allowed permission for user, group, service principal
		// defined for this permission.
		level!: #string

		// The name of the service principal that has the permission set
		// in level.
		service_principal_name?: #string

		// The name of the user that has the permission set in level.
		user_name?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.Pipeline": matchN(1, [close({
		// If false, deployment will fail if name conflicts with that of
		// another pipeline.
		allow_duplicate_names?: #bool

		// Budget policy of this pipeline.
		budget_policy_id?: #string

		// A catalog in Unity Catalog to publish data from this pipeline
		// to. If `target` is specified, tables in this pipeline are
		// published to a `target` schema inside `catalog` (for example,
		// `catalog`.`target`.`table`). If `target` is not specified, no
		// data is published to Unity Catalog.
		catalog?: #string

		// DLT Release Channel that specifies which version to use.
		channel?: #string

		// Cluster settings for this pipeline deployment.
		clusters?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/pipelines.PipelineCluster"

		// String-String configuration for this pipeline execution.
		configuration?: _#defs."/$defs/map/string"

		// Whether the pipeline is continuous or triggered. This replaces
		// `trigger`.
		continuous?: #bool

		// Whether the pipeline is in Development mode. Defaults to false.
		development?: #bool

		// Pipeline product edition.
		edition?: #string

		// Environment specification for this pipeline used to install
		// dependencies.
		environment?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.PipelinesEnvironment"

		// Event log configuration for this pipeline
		event_log?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.EventLogSpec"

		// Filters on which Pipeline packages to include in the deployed
		// graph.
		filters?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.Filters"

		// The definition of a gateway pipeline to support change data
		// capture.
		gateway_definition?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.IngestionGatewayPipelineDefinition"

		// Unique identifier for this pipeline.
		id?: #string

		// The configuration for a managed ingestion pipeline. These
		// settings cannot be used with the 'libraries', 'schema',
		// 'target', or 'catalog' settings.
		ingestion_definition?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.IngestionPipelineDefinition"

		// Libraries or code needed by this deployment.
		libraries?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/pipelines.PipelineLibrary"

		// Lifecycle is a struct that contains the lifecycle settings for
		// a resource. It controls the behavior of the resource when it
		// is deployed or destroyed.
		lifecycle?: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.Lifecycle"

		// Friendly identifier for this pipeline.
		name?: #string

		// List of notification settings for this pipeline.
		notifications?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/pipelines.Notifications"
		permissions?:   _#defs."/$defs/slice/github.com/databricks/cli/bundle/config/resources.PipelinePermission"

		// Whether Photon is enabled for this pipeline.
		photon?: #bool

		// Restart window of this pipeline.
		restart_window?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.RestartWindow"

		// Root path for this pipeline.
		// This is used as the root directory when editing the pipeline in
		// the Databricks user interface and it is
		// added to sys.path when executing Python sources during pipeline
		// execution.
		root_path?: #string
		run_as?:    _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.RunAs"

		// The default schema (database) where tables are read from or
		// published to.
		schema?: #string

		// Whether serverless compute is enabled for this pipeline.
		serverless?: #bool

		// DBFS root directory for storing checkpoints and tables.
		storage?: #string

		// A map of tags associated with the pipeline.
		// These are forwarded to the cluster as cluster tags, and are
		// therefore subject to the same limitations.
		// A maximum of 25 tags can be added to the pipeline.
		tags?: _#defs."/$defs/map/string"

		// Target schema (database) to add tables in this pipeline to.
		// Exactly one of `schema` or `target` must be specified. To
		// publish to Unity Catalog, also specify `catalog`. This legacy
		// field is deprecated for pipeline creation in favor of the
		// `schema` field.
		target?: #string @deprecated()

		// Which pipeline trigger to use. Deprecated: Use `continuous`
		// instead.
		trigger?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.PipelineTrigger" @deprecated()
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.PipelinePermission": matchN(1, [close({
		group_name?:             #string
		level!:                  _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.PipelinePermissionLevel"
		service_principal_name?: #string
		user_name?:              #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.PipelinePermissionLevel": matchN(1, ["CAN_MANAGE" | "IS_OWNER" | "CAN_RUN" | "CAN_VIEW", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.QualityMonitor": matchN(1, [close({
		// [Create:REQ Update:IGN] Field for specifying the absolute path
		// to a custom directory to store data-monitoring
		// assets. Normally prepopulated to a default user location via UI
		// and Python APIs.
		assets_dir!: #string

		// [Create:OPT Update:OPT] Baseline table name.
		// Baseline data is used to compute drift from the data in the
		// monitored `table_name`.
		// The baseline table and the monitored table shall have the same
		// schema.
		baseline_table_name?: #string

		// [Create:OPT Update:OPT] Custom metrics.
		custom_metrics?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/catalog.MonitorMetric"

		// [Create:OPT Update:OPT] Data classification related config.
		data_classification_config?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/catalog.MonitorDataClassificationConfig"
		inference_log?:              _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/catalog.MonitorInferenceLog"

		// [Create:ERR Update:IGN] The latest error message for a monitor
		// failure.
		latest_monitor_failure_msg?: #string

		// Lifecycle is a struct that contains the lifecycle settings for
		// a resource. It controls the behavior of the resource when it
		// is deployed or destroyed.
		lifecycle?: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.Lifecycle"

		// [Create:OPT Update:OPT] Field for specifying notification
		// settings.
		notifications?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/catalog.MonitorNotifications"

		// [Create:REQ Update:REQ] Schema where output tables are created.
		// Needs to be in 2-level format {catalog}.{schema}
		output_schema_name!: #string

		// [Create:OPT Update:OPT] The monitor schedule.
		schedule?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/catalog.MonitorCronSchedule"

		// Whether to skip creating a default dashboard summarizing data
		// quality metrics.
		skip_builtin_dashboard?: #bool

		// [Create:OPT Update:OPT] List of column expressions to slice
		// data with for targeted analysis. The data is grouped by
		// each expression independently, resulting in a separate slice
		// for each predicate and its
		// complements. For example `slicing_exprs=[“col_1”, “col_2 >
		// 10”]` will generate the following
		// slices: two slices for `col_2 > 10` (True and False), and one
		// slice per unique value in
		// `col1`. For high-cardinality columns, only the top 100 unique
		// values by frequency will
		// generate slices.
		slicing_exprs?: _#defs."/$defs/slice/string"

		// Configuration for monitoring snapshot tables.
		snapshot?:   _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/catalog.MonitorSnapshot"
		table_name!: #string

		// Configuration for monitoring time series tables.
		time_series?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/catalog.MonitorTimeSeries"

		// Optional argument to specify the warehouse for dashboard
		// creation. If not specified, the first running
		// warehouse will be used.
		warehouse_id?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.RegisteredModel": matchN(1, [close({
		// The name of the catalog where the schema and the registered
		// model reside
		catalog_name!: #string

		// The comment attached to the registered model
		comment?: #string
		grants?:  _#defs."/$defs/slice/github.com/databricks/cli/bundle/config/resources.Grant"

		// Lifecycle is a struct that contains the lifecycle settings for
		// a resource. It controls the behavior of the resource when it
		// is deployed or destroyed.
		lifecycle?: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.Lifecycle"

		// The name of the registered model
		name!: #string

		// The name of the schema where the registered model resides
		schema_name!: #string

		// The storage location on the cloud under which model version
		// data files are stored
		storage_location?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.Schema": matchN(1, [close({
		// Name of parent catalog.
		catalog_name!: #string

		// User-provided free-form text description.
		comment?: #string
		grants?:  _#defs."/$defs/slice/github.com/databricks/cli/bundle/config/resources.SchemaGrant"

		// Lifecycle is a struct that contains the lifecycle settings for
		// a resource. It controls the behavior of the resource when it
		// is deployed or destroyed.
		lifecycle?: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.Lifecycle"

		// Name of schema, relative to parent catalog.
		name!:       #string
		properties?: _#defs."/$defs/map/string"

		// Storage root URL for managed tables within schema.
		storage_root?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.SchemaGrant": matchN(1, [close({
		principal!:  #string
		privileges!: _#defs."/$defs/slice/github.com/databricks/cli/bundle/config/resources.SchemaGrantPrivilege"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.SchemaGrantPrivilege": matchN(1, ["ALL_PRIVILEGES" | "APPLY_TAG" | "CREATE_FUNCTION" | "CREATE_TABLE" | "CREATE_VOLUME" | "MANAGE" | "USE_SCHEMA" | "EXECUTE" | "MODIFY" | "REFRESH" | "SELECT" | "READ_VOLUME" | "WRITE_VOLUME", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.SecretScope": matchN(1, [close({
		// The backend type the scope will be created with. If not
		// specified, will default to `DATABRICKS`
		backend_type?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/workspace.ScopeBackendType"

		// The metadata for the secret scope if the `backend_type` is
		// `AZURE_KEYVAULT`
		keyvault_metadata?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/workspace.AzureKeyVaultSecretScopeMetadata"

		// Lifecycle is a struct that contains the lifecycle settings for
		// a resource. It controls the behavior of the resource when it
		// is deployed or destroyed.
		lifecycle?: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.Lifecycle"

		// Scope name requested by the user. Scope names are unique.
		name!: #string

		// The permissions to apply to the secret scope. Permissions are
		// managed via secret scope ACLs.
		permissions?: _#defs."/$defs/slice/github.com/databricks/cli/bundle/config/resources.SecretScopePermission"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.SecretScopePermission": matchN(1, [close({
		// The name of the group that has the permission set in level.
		// This field translates to a `principal` field in secret scope
		// ACL.
		group_name?: #string

		// The allowed permission for user, group, service principal
		// defined for this permission.
		level!: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.SecretScopePermissionLevel"

		// The application ID of an active service principal. This field
		// translates to a `principal` field in secret scope ACL.
		service_principal_name?: #string

		// The name of the user that has the permission set in level. This
		// field translates to a `principal` field in secret scope ACL.
		user_name?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.SecretScopePermissionLevel": matchN(1, ["READ" | "WRITE" | "MANAGE", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.SqlWarehouse": matchN(1, [close({
		// The amount of time in minutes that a SQL warehouse must be idle
		// (i.e., no RUNNING queries) before
		// it is automatically stopped.
		//
		// Supported values:
		// - Must be >= 0 mins for serverless warehouses
		// - Must be == 0 or >= 10 mins for non-serverless warehouses
		// - 0 indicates no autostop.
		//
		// Defaults to 120 mins
		auto_stop_mins?: #int

		// Channel Details
		channel?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/sql.Channel"

		// Size of the clusters allocated for this warehouse.
		// Increasing the size of a spark cluster allows you to run larger
		// queries on it.
		// If you want to increase the number of concurrent queries,
		// please tune max_num_clusters.
		//
		// Supported values:
		// - 2X-Small
		// - X-Small
		// - Small
		// - Medium
		// - Large
		// - X-Large
		// - 2X-Large
		// - 3X-Large
		// - 4X-Large
		cluster_size?: #string

		// warehouse creator name
		creator_name?: #string

		// Configures whether the warehouse should use Photon optimized
		// clusters.
		//
		// Defaults to true.
		enable_photon?: #bool

		// Configures whether the warehouse should use serverless compute
		enable_serverless_compute?: #bool

		// Deprecated. Instance profile used to pass IAM role to the
		// cluster
		instance_profile_arn?: #string @deprecated()

		// Lifecycle is a struct that contains the lifecycle settings for
		// a resource. It controls the behavior of the resource when it
		// is deployed or destroyed.
		lifecycle?: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.Lifecycle"

		// Maximum number of clusters that the autoscaler will create to
		// handle concurrent queries.
		//
		// Supported values:
		// - Must be >= min_num_clusters
		// - Must be <= 30.
		//
		// Defaults to min_clusters if unset.
		max_num_clusters?: #int

		// Minimum number of available clusters that will be maintained
		// for this SQL warehouse.
		// Increasing this will ensure that a larger number of clusters
		// are always running and therefore may reduce
		// the cold start time for new queries. This is similar to
		// reserved vs. revocable cores in a resource manager.
		//
		// Supported values:
		// - Must be > 0
		// - Must be <= min(max_num_clusters, 30)
		//
		// Defaults to 1
		min_num_clusters?: #int

		// Logical name for the cluster.
		//
		// Supported values:
		// - Must be unique within an org.
		// - Must be less than 100 characters.
		name?:                 #string
		permissions?:          _#defs."/$defs/slice/github.com/databricks/cli/bundle/config/resources.SqlWarehousePermission"
		spot_instance_policy?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/sql.SpotInstancePolicy"

		// A set of key-value pairs that will be tagged on all resources
		// (e.g., AWS instances and EBS volumes) associated
		// with this SQL warehouse.
		//
		// Supported values:
		// - Number of tags < 45.
		tags?:           _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/sql.EndpointTags"
		warehouse_type?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/sql.CreateWarehouseRequestWarehouseType"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.SqlWarehousePermission": matchN(1, [close({
		group_name?:             #string
		level!:                  _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.SqlWarehousePermissionLevel"
		service_principal_name?: #string
		user_name?:              #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.SqlWarehousePermissionLevel": matchN(1, ["CAN_MANAGE" | "CAN_USE" | "CAN_MONITOR" | "CAN_VIEW", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.SyncedDatabaseTable": matchN(1, [close({
		data_synchronization_status?:      _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/database.SyncedTableStatus"
		database_instance_name?:           #string
		effective_database_instance_name?: #string
		effective_logical_database_name?:  #string

		// Lifecycle is a struct that contains the lifecycle settings for
		// a resource. It controls the behavior of the resource when it
		// is deployed or destroyed.
		lifecycle?:                        _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.Lifecycle"
		logical_database_name?:            #string
		name!:                             #string
		spec?:                             _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/database.SyncedTableSpec"
		unity_catalog_provisioning_state?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/database.ProvisioningInfoState"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.Volume": matchN(1, [close({
		// The name of the catalog where the schema and the volume are
		catalog_name!: #string

		// The comment attached to the volume
		comment?: #string
		grants?:  _#defs."/$defs/slice/github.com/databricks/cli/bundle/config/resources.VolumeGrant"

		// Lifecycle is a struct that contains the lifecycle settings for
		// a resource. It controls the behavior of the resource when it
		// is deployed or destroyed.
		lifecycle?: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.Lifecycle"

		// The name of the volume
		name!: #string

		// The name of the schema where the volume is
		schema_name!: #string

		// The storage location on the cloud
		storage_location?: #string
		volume_type?:      _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/catalog.VolumeType"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.VolumeGrant": matchN(1, [close({
		principal!:  #string
		privileges!: _#defs."/$defs/slice/github.com/databricks/cli/bundle/config/resources.VolumeGrantPrivilege"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/resources.VolumeGrantPrivilege": matchN(1, ["ALL_PRIVILEGES" | "APPLY_TAG" | "MANAGE" | "READ_VOLUME" | "WRITE_VOLUME", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/variable.Lookup": matchN(1, [close({
		// The name of the alert for which to retrieve an ID.
		alert?: #string

		// The name of the cluster for which to retrieve an ID.
		cluster?: #string

		// The name of the cluster_policy for which to retrieve an ID.
		cluster_policy?: #string

		// The name of the dashboard for which to retrieve an ID.
		dashboard?: #string

		// The name of the instance_pool for which to retrieve an ID.
		instance_pool?: #string

		// The name of the job for which to retrieve an ID.
		job?: #string

		// The name of the metastore for which to retrieve an ID.
		metastore?: #string

		// The name of the notification_destination for which to retrieve
		// an ID.
		notification_destination?: #string

		// The name of the pipeline for which to retrieve an ID.
		pipeline?: #string

		// The name of the query for which to retrieve an ID.
		query?: #string

		// The name of the service_principal for which to retrieve an ID.
		service_principal?: #string

		// The name of the warehouse for which to retrieve an ID.
		warehouse?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/variable.TargetVariable": matchN(>=1, [close({
		// The default value for the variable.
		default?: #interface

		// The description of the variable.
		description?: #string

		// The name of the alert, cluster_policy, cluster, dashboard,
		// instance_pool, job, metastore, pipeline, query,
		// service_principal, or warehouse object for which to retrieve
		// an ID.
		lookup?: _#defs."/$defs/github.com/databricks/cli/bundle/config/variable.Lookup"

		// The type of the variable.
		type?: _#defs."/$defs/github.com/databricks/cli/bundle/config/variable.VariableType"
	}), _])

	// Defines a custom variable for the bundle.
	_#defs: "/$defs/github.com/databricks/cli/bundle/config/variable.Variable": close({
		// The default value for the variable.
		default?: #interface

		// The description of the variable
		description?: #string

		// The name of the alert, cluster_policy, cluster, dashboard,
		// instance_pool, job, metastore, pipeline, query,
		// service_principal, or warehouse object for which to retrieve
		// an ID.
		lookup?: _#defs."/$defs/github.com/databricks/cli/bundle/config/variable.Lookup"

		// The type of the variable.
		type?: _#defs."/$defs/github.com/databricks/cli/bundle/config/variable.VariableType"
	})

	_#defs: "/$defs/github.com/databricks/cli/bundle/config/variable.VariableType": string

	_#defs: "/$defs/github.com/databricks/cli/libs/exec.ExecutableType": string

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppDeployment": matchN(1, [close({
		create_time?:          #string
		creator?:              #string
		deployment_artifacts?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppDeploymentArtifacts"
		deployment_id?:        #string
		mode?:                 _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppDeploymentMode"
		source_code_path?:     #string
		status?:               _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppDeploymentStatus"
		update_time?:          #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppDeploymentArtifacts": matchN(1, [close({
		source_code_path?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppDeploymentMode": matchN(1, ["SNAPSHOT" | "AUTO_SYNC", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppDeploymentState": matchN(1, ["SUCCEEDED" | "FAILED" | "IN_PROGRESS" | "CANCELLED", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppDeploymentStatus": matchN(1, [close({
		message?: #string
		state?:   _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppDeploymentState"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResource": matchN(1, [close({
		database?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResourceDatabase"

		// Description of the App Resource.
		description?: #string
		job?:         _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResourceJob"

		// Name of the App Resource.
		name!:             #string
		secret?:           _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResourceSecret"
		serving_endpoint?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResourceServingEndpoint"
		sql_warehouse?:    _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResourceSqlWarehouse"
		uc_securable?:     _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResourceUcSecurable"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResourceDatabase": matchN(1, [close({
		database_name!: #string
		instance_name!: #string
		permission!:    _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResourceDatabaseDatabasePermission"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResourceDatabaseDatabasePermission": matchN(1, ["CAN_CONNECT_AND_CREATE", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResourceJob": matchN(1, [close({
		id!:         #string
		permission!: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResourceJobJobPermission"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResourceJobJobPermission": matchN(1, ["CAN_MANAGE" | "IS_OWNER" | "CAN_MANAGE_RUN" | "CAN_VIEW", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResourceSecret": matchN(1, [close({
		key!:        #string
		permission!: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResourceSecretSecretPermission"
		scope!:      #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResourceSecretSecretPermission": matchN(1, ["READ" | "WRITE" | "MANAGE", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResourceServingEndpoint": matchN(1, [close({
		name!:       #string
		permission!: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResourceServingEndpointServingEndpointPermission"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResourceServingEndpointServingEndpointPermission": matchN(1, ["CAN_MANAGE" | "CAN_QUERY" | "CAN_VIEW", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResourceSqlWarehouse": matchN(1, [close({
		id!:         #string
		permission!: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResourceSqlWarehouseSqlWarehousePermission"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResourceSqlWarehouseSqlWarehousePermission": matchN(1, ["CAN_MANAGE" | "CAN_USE" | "IS_OWNER", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResourceUcSecurable": matchN(1, [close({
		permission!:          _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResourceUcSecurableUcSecurablePermission"
		securable_full_name!: #string
		securable_type!:      _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResourceUcSecurableUcSecurableType"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResourceUcSecurableUcSecurablePermission": matchN(1, ["READ_VOLUME" | "WRITE_VOLUME", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResourceUcSecurableUcSecurableType": matchN(1, ["VOLUME", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/apps.ApplicationState": matchN(1, ["DEPLOYING" | "RUNNING" | "CRASHED" | "UNAVAILABLE", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/apps.ApplicationStatus": matchN(1, [close({
		message?: #string
		state?:   _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/apps.ApplicationState"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/apps.ComputeState": matchN(1, ["ERROR" | "DELETING" | "STARTING" | "STOPPING" | "UPDATING" | "STOPPED" | "ACTIVE", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/apps.ComputeStatus": matchN(1, [close({
		message?: #string

		// State of the app compute.
		state?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/apps.ComputeState"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/catalog.MonitorCronSchedule": matchN(1, [close({
		// Read only field that indicates whether a schedule is paused or
		// not.
		pause_status?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/catalog.MonitorCronSchedulePauseStatus"

		// The expression that determines when to run the monitor. See
		// [examples](https://www.quartz-scheduler.org/documentation/quartz-2.3.0/tutorials/crontrigger.html).
		quartz_cron_expression!: #string

		// The timezone id (e.g., ``PST``) in which to evaluate the quartz
		// expression.
		timezone_id!: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/catalog.MonitorCronSchedulePauseStatus": matchN(1, ["UNSPECIFIED" | "UNPAUSED" | "PAUSED", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/catalog.MonitorDataClassificationConfig": matchN(1, [close({
		// Whether to enable data classification.
		enabled?: #bool
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/catalog.MonitorDestination": matchN(1, [close({
		// The list of email addresses to send the notification to. A
		// maximum of 5 email addresses is supported.
		email_addresses?: _#defs."/$defs/slice/string"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/catalog.MonitorInferenceLog": matchN(1, [close({
		// Granularities for aggregating data into time windows based on
		// their timestamp. Valid values are 5 minutes, 30 minutes, 1
		// hour, 1 day, n weeks, 1 month, or 1 year.
		granularities!: _#defs."/$defs/slice/string"

		// Column for the label.
		label_col?: #string

		// Column for the model identifier.
		model_id_col!: #string

		// Column for the prediction.
		prediction_col!: #string

		// Column for prediction probabilities
		prediction_proba_col?: #string

		// Problem type the model aims to solve.
		problem_type!: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/catalog.MonitorInferenceLogProblemType"

		// Column for the timestamp.
		timestamp_col!: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/catalog.MonitorInferenceLogProblemType": matchN(1, ["PROBLEM_TYPE_CLASSIFICATION" | "PROBLEM_TYPE_REGRESSION", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/catalog.MonitorMetric": matchN(1, [close({
		// Jinja template for a SQL expression that specifies how to
		// compute the metric. See [create metric
		// definition](https://docs.databricks.com/en/lakehouse-monitoring/custom-metrics.html#create-definition).
		definition!: #string

		// A list of column names in the input table the metric should be
		// computed for.
		// Can use ``":table"`` to indicate that the metric needs
		// information from multiple columns.
		input_columns!: _#defs."/$defs/slice/string"

		// Name of the metric in the output tables.
		name!: #string

		// The output type of the custom metric.
		output_data_type!: #string

		// Can only be one of ``"CUSTOM_METRIC_TYPE_AGGREGATE"``,
		// ``"CUSTOM_METRIC_TYPE_DERIVED"``, or
		// ``"CUSTOM_METRIC_TYPE_DRIFT"``.
		// The ``"CUSTOM_METRIC_TYPE_AGGREGATE"`` and
		// ``"CUSTOM_METRIC_TYPE_DERIVED"`` metrics
		// are computed on a single table, whereas the
		// ``"CUSTOM_METRIC_TYPE_DRIFT"`` compare metrics across
		// baseline and input table, or across the two consecutive time
		// windows.
		// - CUSTOM_METRIC_TYPE_AGGREGATE: only depend on the existing
		// columns in your table
		// - CUSTOM_METRIC_TYPE_DERIVED: depend on previously computed
		// aggregate metrics
		// - CUSTOM_METRIC_TYPE_DRIFT: depend on previously computed
		// aggregate or derived metrics
		type!: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/catalog.MonitorMetricType"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/catalog.MonitorMetricType": matchN(1, ["CUSTOM_METRIC_TYPE_AGGREGATE" | "CUSTOM_METRIC_TYPE_DERIVED" | "CUSTOM_METRIC_TYPE_DRIFT", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/catalog.MonitorNotifications": matchN(1, [close({
		// Destinations to send notifications on failure/timeout.
		on_failure?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/catalog.MonitorDestination"

		// Destinations to send notifications on new classification tag
		// detected.
		on_new_classification_tag_detected?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/catalog.MonitorDestination"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/catalog.MonitorSnapshot": matchN(1, [close({}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/catalog.MonitorTimeSeries": matchN(1, [close({
		// Granularities for aggregating data into time windows based on
		// their timestamp. Valid values are 5 minutes, 30 minutes, 1
		// hour, 1 day, n weeks, 1 month, or 1 year.
		granularities!: _#defs."/$defs/slice/string"

		// Column for the timestamp.
		timestamp_col!: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/catalog.VolumeType": matchN(1, ["EXTERNAL" | "MANAGED", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.Adlsgen2Info": matchN(1, [close({
		// abfss destination, e.g.
		// `abfss://<container-name>@<storage-account-name>.dfs.core.windows.net/<directory-name>`.
		destination!: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.AutoScale": matchN(1, [close({
		// The maximum number of workers to which the cluster can scale up
		// when overloaded.
		// Note that `max_workers` must be strictly greater than
		// `min_workers`.
		max_workers?: #int

		// The minimum number of workers to which the cluster can scale
		// down when underutilized.
		// It is also the initial number of workers the cluster will have
		// after creation.
		min_workers?: #int
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.AwsAttributes": matchN(1, [close({
		availability?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.AwsAvailability"

		// The number of volumes launched for each instance. Users can
		// choose up to 10 volumes.
		// This feature is only enabled for supported node types. Legacy
		// node types cannot specify
		// custom EBS volumes.
		// For node types with no instance store, at least one EBS volume
		// needs to be specified;
		// otherwise, cluster creation will fail.
		//
		// These EBS volumes will be mounted at `/ebs0`, `/ebs1`, and etc.
		// Instance store volumes will be mounted at `/local_disk0`,
		// `/local_disk1`, and etc.
		//
		// If EBS volumes are attached, Databricks will configure Spark to
		// use only the EBS volumes for
		// scratch storage because heterogenously sized scratch devices
		// can lead to inefficient disk
		// utilization. If no EBS volumes are attached, Databricks will
		// configure Spark to use instance
		// store volumes.
		//
		// Please note that if EBS volumes are specified, then the Spark
		// configuration `spark.local.dir`
		// will be overridden.
		ebs_volume_count?: #int

		// If using gp3 volumes, what IOPS to use for the disk. If this is
		// not set, the maximum performance of a gp2 volume with the same
		// volume size will be used.
		ebs_volume_iops?: #int

		// The size of each EBS volume (in GiB) launched for each
		// instance. For general purpose
		// SSD, this value must be within the range 100 - 4096. For
		// throughput optimized HDD,
		// this value must be within the range 500 - 4096.
		ebs_volume_size?: #int

		// If using gp3 volumes, what throughput to use for the disk. If
		// this is not set, the maximum performance of a gp2 volume with
		// the same volume size will be used.
		ebs_volume_throughput?: #int
		ebs_volume_type?:       _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.EbsVolumeType"

		// The first `first_on_demand` nodes of the cluster will be placed
		// on on-demand instances.
		// If this value is greater than 0, the cluster driver node in
		// particular will be placed on an
		// on-demand instance. If this value is greater than or equal to
		// the current cluster size, all
		// nodes will be placed on on-demand instances. If this value is
		// less than the current cluster
		// size, `first_on_demand` nodes will be placed on on-demand
		// instances and the remainder will
		// be placed on `availability` instances. Note that this value
		// does not affect
		// cluster size and cannot currently be mutated over the lifetime
		// of a cluster.
		first_on_demand?: #int

		// Nodes for this cluster will only be placed on AWS instances
		// with this instance profile. If
		// ommitted, nodes will be placed on instances without an IAM
		// instance profile. The instance
		// profile must have previously been added to the Databricks
		// environment by an account
		// administrator.
		//
		// This feature may only be available to certain customer plans.
		instance_profile_arn?: #string

		// The bid price for AWS spot instances, as a percentage of the
		// corresponding instance type's
		// on-demand price.
		// For example, if this field is set to 50, and the cluster needs
		// a new `r3.xlarge` spot
		// instance, then the bid price is half of the price of
		// on-demand `r3.xlarge` instances. Similarly, if this field is
		// set to 200, the bid price is twice
		// the price of on-demand `r3.xlarge` instances. If not specified,
		// the default value is 100.
		// When spot instances are requested for this cluster, only spot
		// instances whose bid price
		// percentage matches this field will be considered.
		// Note that, for safety, we enforce this field to be no more than
		// 10000.
		spot_bid_price_percent?: #int

		// Identifier for the availability zone/datacenter in which the
		// cluster resides.
		// This string will be of a form like "us-west-2a". The provided
		// availability
		// zone must be in the same region as the Databricks deployment.
		// For example, "us-west-2a"
		// is not a valid zone id if the Databricks deployment resides in
		// the "us-east-1" region.
		// This is an optional field at cluster creation, and if not
		// specified, a default zone will be used.
		// If the zone specified is "auto", will try to place cluster in a
		// zone with high availability,
		// and will retry placement in a different AZ if there is not
		// enough capacity.
		//
		// The list of available zones as well as the default value can be
		// found by using the
		// `List Zones` method.
		zone_id?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.AwsAvailability": matchN(1, ["SPOT" | "ON_DEMAND" | "SPOT_WITH_FALLBACK", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.AzureAttributes": matchN(1, [close({
		availability?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.AzureAvailability"

		// The first `first_on_demand` nodes of the cluster will be placed
		// on on-demand instances.
		// This value should be greater than 0, to make sure the cluster
		// driver node is placed on an
		// on-demand instance. If this value is greater than or equal to
		// the current cluster size, all
		// nodes will be placed on on-demand instances. If this value is
		// less than the current cluster
		// size, `first_on_demand` nodes will be placed on on-demand
		// instances and the remainder will
		// be placed on `availability` instances. Note that this value
		// does not affect
		// cluster size and cannot currently be mutated over the lifetime
		// of a cluster.
		first_on_demand?: #int

		// Defines values necessary to configure and run Azure Log
		// Analytics agent
		log_analytics_info?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.LogAnalyticsInfo"

		// The max bid price to be used for Azure spot instances.
		// The Max price for the bid cannot be higher than the on-demand
		// price of the instance.
		// If not specified, the default value is -1, which specifies that
		// the instance cannot be evicted
		// on the basis of price, and only on the basis of availability.
		// Further, the value should > 0 or -1.
		spot_bid_max_price?: #float64
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.AzureAvailability": matchN(1, ["SPOT_AZURE" | "ON_DEMAND_AZURE" | "SPOT_WITH_FALLBACK_AZURE", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.ClientsTypes": matchN(1, [close({
		// With jobs set, the cluster can be used for jobs
		jobs?: #bool

		// With notebooks set, this cluster can be used for notebooks
		notebooks?: #bool
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.ClusterLogConf": matchN(1, [close({
		// destination needs to be provided. e.g.
		// `{ "dbfs" : { "destination" : "dbfs:/home/cluster_log" } }`
		dbfs?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.DbfsStorageInfo"

		// destination and either the region or endpoint need to be
		// provided. e.g.
		// `{ "s3": { "destination" : "s3://cluster_log_bucket/prefix",
		// "region" : "us-west-2" } }`
		// Cluster iam role is used to access s3, please make sure the
		// cluster iam role in
		// `instance_profile_arn` has permission to write data to the s3
		// destination.
		s3?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.S3StorageInfo"

		// destination needs to be provided, e.g.
		// `{ "volumes": { "destination":
		// "/Volumes/catalog/schema/volume/cluster_log" } }`
		volumes?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.VolumesStorageInfo"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.ClusterSpec": matchN(1, [close({
		// When set to true, fixed and default values from the policy will
		// be used for fields that are omitted. When set to false, only
		// fixed values from the policy will be applied.
		apply_policy_default_values?: #bool

		// Parameters needed in order to automatically scale clusters up
		// and down based on load.
		// Note: autoscaling works best with DB runtime versions 3.0 or
		// later.
		autoscale?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.AutoScale"

		// Automatically terminates the cluster after it is inactive for
		// this time in minutes. If not set,
		// this cluster will not be automatically terminated. If
		// specified, the threshold must be between
		// 10 and 10000 minutes.
		// Users can also set this value to 0 to explicitly disable
		// automatic termination.
		autotermination_minutes?: #int

		// Attributes related to clusters running on Amazon Web Services.
		// If not specified at cluster creation, a set of default values
		// will be used.
		aws_attributes?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.AwsAttributes"

		// Attributes related to clusters running on Microsoft Azure.
		// If not specified at cluster creation, a set of default values
		// will be used.
		azure_attributes?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.AzureAttributes"

		// The configuration for delivering spark logs to a long-term
		// storage destination.
		// Three kinds of destinations (DBFS, S3 and Unity Catalog
		// volumes) are supported. Only one destination can be specified
		// for one cluster. If the conf is given, the logs will be
		// delivered to the destination every
		// `5 mins`. The destination of driver logs is
		// `$destination/$clusterId/driver`, while
		// the destination of executor logs is
		// `$destination/$clusterId/executor`.
		cluster_log_conf?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.ClusterLogConf"

		// Cluster name requested by the user. This doesn't have to be
		// unique.
		// If not specified at creation, the cluster name will be an empty
		// string.
		// For job clusters, the cluster name is automatically set based
		// on the job and job run IDs.
		cluster_name?: #string

		// Additional tags for cluster resources. Databricks will tag all
		// cluster resources (e.g., AWS
		// instances and EBS volumes) with these tags in addition to
		// `default_tags`. Notes:
		//
		// - Currently, Databricks allows at most 45 custom tags
		//
		// - Clusters can only reuse cloud resources if the resources'
		// tags are a subset of the cluster tags
		custom_tags?:        _#defs."/$defs/map/string"
		data_security_mode?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.DataSecurityMode"
		docker_image?:       _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.DockerImage"

		// The optional ID of the instance pool for the driver of the
		// cluster belongs.
		// The pool cluster uses the instance pool with id
		// (instance_pool_id) if the driver pool is not
		// assigned.
		driver_instance_pool_id?: #string

		// The node type of the Spark driver.
		// Note that this field is optional; if unset, the driver node
		// type will be set as the same value
		// as `node_type_id` defined above.
		//
		// This field, along with node_type_id, should not be set if
		// virtual_cluster_size is set.
		// If both driver_node_type_id, node_type_id, and
		// virtual_cluster_size are specified, driver_node_type_id and
		// node_type_id take precedence.
		driver_node_type_id?: #string

		// Autoscaling Local Storage: when enabled, this cluster will
		// dynamically acquire additional disk
		// space when its Spark workers are running low on disk space.
		// This feature requires specific AWS
		// permissions to function correctly - refer to the User Guide for
		// more details.
		enable_elastic_disk?: #bool

		// Whether to enable LUKS on cluster VMs' local disks
		enable_local_disk_encryption?: #bool

		// Attributes related to clusters running on Google Cloud
		// Platform.
		// If not specified at cluster creation, a set of default values
		// will be used.
		gcp_attributes?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.GcpAttributes"

		// The configuration for storing init scripts. Any number of
		// destinations can be specified.
		// The scripts are executed sequentially in the order provided.
		// If `cluster_log_conf` is specified, init script logs are sent
		// to `<destination>/<cluster-ID>/init_scripts`.
		init_scripts?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/compute.InitScriptInfo"

		// The optional ID of the instance pool to which the cluster
		// belongs.
		instance_pool_id?: #string

		// This field can only be used when `kind = CLASSIC_PREVIEW`.
		//
		// When set to true, Databricks will automatically set single node
		// related `custom_tags`, `spark_conf`, and `num_workers`
		is_single_node?: #bool
		kind?:           _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.Kind"

		// This field encodes, through a single value, the resources
		// available to each of
		// the Spark nodes in this cluster. For example, the Spark nodes
		// can be provisioned
		// and optimized for memory or compute intensive workloads. A list
		// of available node
		// types can be retrieved by using the
		// :method:clusters/listNodeTypes API call.
		node_type_id?: #string

		// Number of worker nodes that this cluster should have. A cluster
		// has one Spark Driver
		// and `num_workers` Executors for a total of `num_workers` + 1
		// Spark nodes.
		//
		// Note: When reading the properties of a cluster, this field
		// reflects the desired number
		// of workers rather than the actual current number of workers.
		// For instance, if a cluster
		// is resized from 5 to 10 workers, this field will immediately be
		// updated to reflect
		// the target size of 10 workers, whereas the workers listed in
		// `spark_info` will gradually
		// increase from 5 to 10 as the new nodes are provisioned.
		num_workers?: #int

		// The ID of the cluster policy used to create the cluster if
		// applicable.
		policy_id?: #string

		// If set, what the configurable throughput (in Mb/s) for the
		// remote disk is. Currently only supported for GCP
		// HYPERDISK_BALANCED disks.
		remote_disk_throughput?: #int
		runtime_engine?:         _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.RuntimeEngine"

		// Single user name if data_security_mode is `SINGLE_USER`
		single_user_name?: #string

		// An object containing a set of optional, user-specified Spark
		// configuration key-value pairs.
		// Users can also pass in a string of extra JVM options to the
		// driver and the executors via
		// `spark.driver.extraJavaOptions` and
		// `spark.executor.extraJavaOptions` respectively.
		spark_conf?: _#defs."/$defs/map/string"

		// An object containing a set of optional, user-specified
		// environment variable key-value pairs.
		// Please note that key-value pair of the form (X,Y) will be
		// exported as is (i.e.,
		// `export X='Y'`) while launching the driver and workers.
		//
		// In order to specify an additional set of
		// `SPARK_DAEMON_JAVA_OPTS`, we recommend appending
		// them to `$SPARK_DAEMON_JAVA_OPTS` as shown in the example
		// below. This ensures that all
		// default databricks managed environmental variables are included
		// as well.
		//
		// Example Spark environment variables:
		// `{"SPARK_WORKER_MEMORY": "28000m", "SPARK_LOCAL_DIRS":
		// "/local_disk0"}` or
		// `{"SPARK_DAEMON_JAVA_OPTS": "$SPARK_DAEMON_JAVA_OPTS
		// -Dspark.shuffle.service.enabled=true"}`
		spark_env_vars?: _#defs."/$defs/map/string"

		// The Spark version of the cluster, e.g. `3.3.x-scala2.11`.
		// A list of available Spark versions can be retrieved by using
		// the :method:clusters/sparkVersions API call.
		spark_version?: #string

		// SSH public key contents that will be added to each Spark node
		// in this cluster. The
		// corresponding private keys can be used to login with the user
		// name `ubuntu` on port `2200`.
		// Up to 10 keys can be specified.
		ssh_public_keys?: _#defs."/$defs/slice/string"

		// If set, what the total initial volume size (in GB) of the
		// remote disks should be. Currently only supported for GCP
		// HYPERDISK_BALANCED disks.
		total_initial_remote_disk_size?: #int

		// This field can only be used when `kind = CLASSIC_PREVIEW`.
		//
		// `effective_spark_version` is determined by `spark_version` (DBR
		// release), this field `use_ml_runtime`, and whether
		// `node_type_id` is gpu node or not.
		use_ml_runtime?: #bool
		workload_type?:  _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.WorkloadType"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.DataSecurityMode": matchN(1, ["NONE" | "SINGLE_USER" | "USER_ISOLATION" | "LEGACY_TABLE_ACL" | "LEGACY_PASSTHROUGH" | "LEGACY_SINGLE_USER" | "LEGACY_SINGLE_USER_STANDARD" | "DATA_SECURITY_MODE_STANDARD" | "DATA_SECURITY_MODE_DEDICATED" | "DATA_SECURITY_MODE_AUTO", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.DbfsStorageInfo": matchN(1, [close({
		// dbfs destination, e.g. `dbfs:/my/path`
		destination!: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.DockerBasicAuth": matchN(1, [close({
		// Password of the user
		password?: #string

		// Name of the user
		username?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.DockerImage": matchN(1, [close({
		basic_auth?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.DockerBasicAuth"

		// URL of the docker image.
		url?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.EbsVolumeType": matchN(1, ["GENERAL_PURPOSE_SSD" | "THROUGHPUT_OPTIMIZED_HDD", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.Environment": matchN(1, [close({
		// Use `environment_version` instead.
		client?: #string @deprecated()

		// List of pip dependencies, as supported by the version of pip in
		// this environment.
		dependencies?: _#defs."/$defs/slice/string"

		// Required. Environment version used by the environment.
		// Each version comes with a specific Python version and a set of
		// Python packages.
		// The version is a string, consisting of an integer.
		environment_version?: #string

		// List of jar dependencies, should be string representing volume
		// paths. For example: `/Volumes/path/to/test.jar`.
		jar_dependencies?: _#defs."/$defs/slice/string"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.GcpAttributes": matchN(1, [close({
		availability?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.GcpAvailability"

		// Boot disk size in GB
		boot_disk_size?: #int

		// The first `first_on_demand` nodes of the cluster will be placed
		// on on-demand instances.
		// This value should be greater than 0, to make sure the cluster
		// driver node is placed on an
		// on-demand instance. If this value is greater than or equal to
		// the current cluster size, all
		// nodes will be placed on on-demand instances. If this value is
		// less than the current cluster
		// size, `first_on_demand` nodes will be placed on on-demand
		// instances and the remainder will
		// be placed on `availability` instances. Note that this value
		// does not affect
		// cluster size and cannot currently be mutated over the lifetime
		// of a cluster.
		first_on_demand?: #int

		// If provided, the cluster will impersonate the google service
		// account when accessing
		// gcloud services (like GCS). The google service account
		// must have previously been added to the Databricks environment
		// by an account
		// administrator.
		google_service_account?: #string

		// If provided, each node (workers and driver) in the cluster will
		// have this number of local SSDs attached.
		// Each local SSD is 375GB in size.
		// Refer to [GCP
		// documentation](https://cloud.google.com/compute/docs/disks/local-ssd#choose_number_local_ssds)
		// for the supported number of local SSDs for each instance type.
		local_ssd_count?: #int

		// This field determines whether the spark executors will be
		// scheduled to run on preemptible
		// VMs (when set to true) versus standard compute engine VMs (when
		// set to false; default).
		// Note: Soon to be deprecated, use the 'availability' field
		// instead.
		use_preemptible_executors?: #bool @deprecated()

		// Identifier for the availability zone in which the cluster
		// resides.
		// This can be one of the following:
		// - "HA" => High availability, spread nodes across availability
		// zones for a Databricks deployment region [default].
		// - "AUTO" => Databricks picks an availability zone to schedule
		// the cluster on.
		// - A GCP availability zone => Pick One of the available zones
		// for (machine type + region) from
		// https://cloud.google.com/compute/docs/regions-zones.
		zone_id?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.GcpAvailability": matchN(1, ["PREEMPTIBLE_GCP" | "ON_DEMAND_GCP" | "PREEMPTIBLE_WITH_FALLBACK_GCP", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.GcsStorageInfo": matchN(1, [close({
		// GCS destination/URI, e.g. `gs://my-bucket/some-prefix`
		destination!: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.InitScriptInfo": matchN(1, [close({
		// Contains the Azure Data Lake Storage destination path
		abfss?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.Adlsgen2Info"

		// destination needs to be provided. e.g.
		// `{ "dbfs": { "destination" : "dbfs:/home/cluster_log" } }`
		dbfs?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.DbfsStorageInfo" @deprecated()

		// destination needs to be provided, e.g.
		// `{ "file": { "destination": "file:/my/local/file.sh" } }`
		file?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.LocalFileInfo"

		// destination needs to be provided, e.g.
		// `{ "gcs": { "destination": "gs://my-bucket/file.sh" } }`
		gcs?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.GcsStorageInfo"

		// destination and either the region or endpoint need to be
		// provided. e.g.
		// `{ \"s3\": { \"destination\":
		// \"s3://cluster_log_bucket/prefix\", \"region\": \"us-west-2\"
		// } }`
		// Cluster iam role is used to access s3, please make sure the
		// cluster iam role in
		// `instance_profile_arn` has permission to write data to the s3
		// destination.
		s3?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.S3StorageInfo"

		// destination needs to be provided. e.g.
		// `{ \"volumes\" : { \"destination\" : \"/Volumes/my-init.sh\" }
		// }`
		volumes?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.VolumesStorageInfo"

		// destination needs to be provided, e.g.
		// `{ "workspace": { "destination":
		// "/cluster-init-scripts/setup-datadog.sh" } }`
		workspace?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.WorkspaceStorageInfo"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.Kind": string

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.Library": matchN(1, [close({
		// Specification of a CRAN library to be installed as part of the
		// library
		cran?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.RCranLibrary"

		// Deprecated. URI of the egg library to install. Installing
		// Python egg files is deprecated and is not supported in
		// Databricks Runtime 14.0 and above.
		egg?: #string @deprecated()

		// URI of the JAR library to install. Supported URIs include
		// Workspace paths, Unity Catalog Volumes paths, and S3 URIs.
		// For example: `{ "jar": "/Workspace/path/to/library.jar" }`, `{
		// "jar" : "/Volumes/path/to/library.jar" }` or
		// `{ "jar": "s3://my-bucket/library.jar" }`.
		// If S3 is used, please make sure the cluster has read access on
		// the library. You may need to
		// launch the cluster with an IAM role to access the S3 URI.
		jar?: #string

		// Specification of a maven library to be installed. For example:
		// `{ "coordinates": "org.jsoup:jsoup:1.7.2" }`
		maven?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.MavenLibrary"

		// Specification of a PyPi library to be installed. For example:
		// `{ "package": "simplejson" }`
		pypi?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.PythonPyPiLibrary"

		// URI of the requirements.txt file to install. Only Workspace
		// paths and Unity Catalog Volumes paths are supported.
		// For example: `{ "requirements":
		// "/Workspace/path/to/requirements.txt" }` or `{ "requirements"
		// : "/Volumes/path/to/requirements.txt" }`
		requirements?: #string

		// URI of the wheel library to install. Supported URIs include
		// Workspace paths, Unity Catalog Volumes paths, and S3 URIs.
		// For example: `{ "whl": "/Workspace/path/to/library.whl" }`, `{
		// "whl" : "/Volumes/path/to/library.whl" }` or
		// `{ "whl": "s3://my-bucket/library.whl" }`.
		// If S3 is used, please make sure the cluster has read access on
		// the library. You may need to
		// launch the cluster with an IAM role to access the S3 URI.
		whl?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.LocalFileInfo": matchN(1, [close({
		// local file destination, e.g. `file:/my/local/file.sh`
		destination!: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.LogAnalyticsInfo": matchN(1, [close({
		// The primary key for the Azure Log Analytics agent configuration
		log_analytics_primary_key?: #string

		// The workspace ID for the Azure Log Analytics agent
		// configuration
		log_analytics_workspace_id?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.MavenLibrary": matchN(1, [close({
		// Gradle-style maven coordinates. For example:
		// "org.jsoup:jsoup:1.7.2".
		coordinates!: #string

		// List of dependences to exclude. For example: `["slf4j:slf4j",
		// "*:hadoop-client"]`.
		//
		// Maven dependency exclusions:
		// https://maven.apache.org/guides/introduction/introduction-to-optional-and-excludes-dependencies.html.
		exclusions?: _#defs."/$defs/slice/string"

		// Maven repo to install the Maven package from. If omitted, both
		// Maven Central Repository
		// and Spark Packages are searched.
		repo?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.PythonPyPiLibrary": matchN(1, [close({
		// The name of the pypi package to install. An optional exact
		// version specification is also
		// supported. Examples: "simplejson" and "simplejson==3.8.0".
		package!: #string

		// The repository where the package can be found. If not
		// specified, the default pip index is
		// used.
		repo?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.RCranLibrary": matchN(1, [close({
		// The name of the CRAN package to install.
		package!: #string

		// The repository where the package can be found. If not
		// specified, the default CRAN repo is used.
		repo?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.RuntimeEngine": matchN(1, ["NULL" | "STANDARD" | "PHOTON", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.S3StorageInfo": matchN(1, [close({
		// (Optional) Set canned access control list for the logs, e.g.
		// `bucket-owner-full-control`.
		// If `canned_cal` is set, please make sure the cluster iam role
		// has `s3:PutObjectAcl` permission on
		// the destination bucket and prefix. The full list of possible
		// canned acl can be found at
		// http://docs.aws.amazon.com/AmazonS3/latest/dev/acl-overview.html#canned-acl.
		// Please also note that by default only the object owner gets
		// full controls. If you are using cross account
		// role for writing data, you may want to set
		// `bucket-owner-full-control` to make bucket owner able to
		// read the logs.
		canned_acl?: #string

		// S3 destination, e.g. `s3://my-bucket/some-prefix` Note that
		// logs will be delivered using
		// cluster iam role, please make sure you set cluster iam role and
		// the role has write access to the
		// destination. Please also note that you cannot use AWS keys to
		// deliver logs.
		destination!: #string

		// (Optional) Flag to enable server side encryption, `false` by
		// default.
		enable_encryption?: #bool

		// (Optional) The encryption type, it could be `sse-s3` or
		// `sse-kms`. It will be used only when
		// encryption is enabled and the default type is `sse-s3`.
		encryption_type?: #string

		// S3 endpoint, e.g. `https://s3-us-west-2.amazonaws.com`. Either
		// region or endpoint needs to be set.
		// If both are set, endpoint will be used.
		endpoint?: #string

		// (Optional) Kms key which will be used if encryption is enabled
		// and encryption type is set to `sse-kms`.
		kms_key?: #string

		// S3 region, e.g. `us-west-2`. Either region or endpoint needs to
		// be set. If both are set,
		// endpoint will be used.
		region?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.VolumesStorageInfo": matchN(1, [close({
		// UC Volumes destination, e.g.
		// `/Volumes/catalog/schema/vol1/init-scripts/setup-datadog.sh`
		// or
		// `dbfs:/Volumes/catalog/schema/vol1/init-scripts/setup-datadog.sh`
		destination!: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.WorkloadType": matchN(1, [close({
		// defined what type of clients can use the cluster. E.g.
		// Notebooks, Jobs
		clients!: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.ClientsTypes"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/compute.WorkspaceStorageInfo": matchN(1, [close({
		// wsfs destination, e.g.
		// `workspace:/cluster-init-scripts/setup-datadog.sh`
		destination!: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/dashboards.LifecycleState": matchN(1, ["ACTIVE" | "TRASHED", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/database.DatabaseInstanceRef": matchN(1, [close({
		// Branch time of the ref database instance.
		// For a parent ref instance, this is the point in time on the
		// parent instance from which the
		// instance was created.
		// For a child ref instance, this is the point in time on the
		// instance from which the child
		// instance was created.
		// Input: For specifying the point in time to create a child
		// instance. Optional.
		// Output: Only populated if provided as input to create a child
		// instance.
		branch_time?: #string

		// xref AIP-129. `lsn` is owned by the client, while
		// `effective_lsn` is owned by the server.
		// `lsn` will only be set in Create/Update response messages if
		// and only if the user provides the field via the request.
		// `effective_lsn` on the other hand will always bet set in all
		// response messages (Create/Update/Get/List).
		// For a parent ref instance, this is the LSN on the parent
		// instance from which the
		// instance was created.
		// For a child ref instance, this is the LSN on the instance from
		// which the child instance
		// was created.
		effective_lsn?: #string

		// User-specified WAL LSN of the ref database instance.
		//
		// Input: For specifying the WAL LSN to create a child instance.
		// Optional.
		// Output: Only populated if provided as input to create a child
		// instance.
		lsn?: #string

		// Name of the ref database instance.
		name?: #string

		// Id of the ref database instance.
		uid?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/database.DatabaseInstanceState": matchN(1, ["STARTING" | "AVAILABLE" | "DELETING" | "STOPPED" | "UPDATING" | "FAILING_OVER", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/database.DeltaTableSyncInfo": matchN(1, [close({
		// The timestamp when the above Delta version was committed in the
		// source Delta table.
		// Note: This is the Delta commit time, not the time the data was
		// written to the synced table.
		delta_commit_timestamp?: #string

		// The Delta Lake commit version that was last successfully
		// synced.
		delta_commit_version?: #int64
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/database.NewPipelineSpec": matchN(1, [close({
		// This field needs to be specified if the destination catalog is
		// a managed postgres catalog.
		//
		// UC catalog for the pipeline to store intermediate files
		// (checkpoints, event logs etc).
		// This needs to be a standard catalog where the user has
		// permissions to create Delta tables.
		storage_catalog?: #string

		// This field needs to be specified if the destination catalog is
		// a managed postgres catalog.
		//
		// UC schema for the pipeline to store intermediate files
		// (checkpoints, event logs etc).
		// This needs to be in the standard catalog where the user has
		// permissions to create Delta tables.
		storage_schema?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/database.ProvisioningInfoState": matchN(1, ["PROVISIONING" | "ACTIVE" | "FAILED" | "DELETING" | "UPDATING" | "DEGRADED", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/database.ProvisioningPhase": matchN(1, ["PROVISIONING_PHASE_MAIN" | "PROVISIONING_PHASE_INDEX_SCAN" | "PROVISIONING_PHASE_INDEX_SORT", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/database.SyncedTableContinuousUpdateStatus": matchN(1, [close({
		// Progress of the initial data synchronization.
		initial_pipeline_sync_progress?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/database.SyncedTablePipelineProgress"

		// The last source table Delta version that was successfully
		// synced to the synced table.
		last_processed_commit_version?: #int64

		// The end timestamp of the last time any data was synchronized
		// from the source table to the synced
		// table. This is when the data is available in the synced table.
		timestamp?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/database.SyncedTableFailedStatus": matchN(1, [close({
		// The last source table Delta version that was successfully
		// synced to the synced table.
		// The last source table Delta version that was synced to the
		// synced table.
		// Only populated if the table is still
		// synced and available for serving.
		last_processed_commit_version?: #int64

		// The end timestamp of the last time any data was synchronized
		// from the source table to the synced
		// table. Only populated if the table is still synced and
		// available for serving.
		timestamp?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/database.SyncedTablePipelineProgress": matchN(1, [close({
		// The estimated time remaining to complete this update in
		// seconds.
		estimated_completion_time_seconds?: #float64

		// The source table Delta version that was last processed by the
		// pipeline. The pipeline may not
		// have completely processed this version yet.
		latest_version_currently_processing?: #int64

		// The current phase of the data synchronization pipeline.
		provisioning_phase?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/database.ProvisioningPhase"

		// The completion ratio of this update. This is a number between 0
		// and 1.
		sync_progress_completion?: #float64

		// The number of rows that have been synced in this update.
		synced_row_count?: #int64

		// The total number of rows that need to be synced in this update.
		// This number may be an estimate.
		total_row_count?: #int64
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/database.SyncedTablePosition": matchN(1, [close({
		delta_table_sync_info?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/database.DeltaTableSyncInfo"

		// The end timestamp of the most recent successful
		// synchronization.
		// This is the time when the data is available in the synced
		// table.
		sync_end_timestamp?: #string

		// The starting timestamp of the most recent successful
		// synchronization from the source table
		// to the destination (synced) table.
		// Note this is the starting timestamp of the sync operation, not
		// the end time.
		// E.g., for a batch, this is the time when the sync operation
		// started.
		sync_start_timestamp?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/database.SyncedTableProvisioningStatus": matchN(1, [close({
		// Details about initial data synchronization. Only populated when
		// in the
		// PROVISIONING_INITIAL_SNAPSHOT state.
		initial_pipeline_sync_progress?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/database.SyncedTablePipelineProgress"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/database.SyncedTableSchedulingPolicy": matchN(1, ["CONTINUOUS" | "TRIGGERED" | "SNAPSHOT", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/database.SyncedTableSpec": matchN(1, [close({
		// If true, the synced table's logical database and schema
		// resources in PG
		// will be created if they do not already exist.
		create_database_objects_if_missing?: #bool

		// At most one of existing_pipeline_id and new_pipeline_spec
		// should be defined.
		//
		// If existing_pipeline_id is defined, the synced table will be
		// bin packed into the existing pipeline
		// referenced. This avoids creating a new pipeline and allows
		// sharing existing compute.
		// In this case, the scheduling_policy of this synced table must
		// match the scheduling policy of the existing pipeline.
		existing_pipeline_id?: #string

		// At most one of existing_pipeline_id and new_pipeline_spec
		// should be defined.
		//
		// If new_pipeline_spec is defined, a new pipeline is created for
		// this synced table. The location pointed to is used
		// to store intermediate files (checkpoints, event logs etc). The
		// caller must have write permissions to create Delta
		// tables in the specified catalog and schema. Again, note this
		// requires write permissions, whereas the source table
		// only requires read permissions.
		new_pipeline_spec?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/database.NewPipelineSpec"

		// Primary Key columns to be used for data insert/update in the
		// destination.
		primary_key_columns?: _#defs."/$defs/slice/string"

		// Scheduling policy of the underlying pipeline.
		scheduling_policy?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/database.SyncedTableSchedulingPolicy"

		// Three-part (catalog, schema, table) name of the source Delta
		// table.
		source_table_full_name?: #string

		// Time series key to deduplicate (tie-break) rows with the same
		// primary key.
		timeseries_key?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/database.SyncedTableState": matchN(1, ["SYNCED_TABLE_PROVISIONING" | "SYNCED_TABLE_PROVISIONING_PIPELINE_RESOURCES" | "SYNCED_TABLE_PROVISIONING_INITIAL_SNAPSHOT" | "SYNCED_TABLE_ONLINE" | "SYNCED_TABLE_ONLINE_CONTINUOUS_UPDATE" | "SYNCED_TABLE_ONLINE_TRIGGERED_UPDATE" | "SYNCED_TABLE_ONLINE_NO_PENDING_UPDATE" | "SYNCED_TABLED_OFFLINE" | "SYNCED_TABLE_OFFLINE_FAILED" | "SYNCED_TABLE_ONLINE_PIPELINE_FAILED" | "SYNCED_TABLE_ONLINE_UPDATING_PIPELINE_RESOURCES", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/database.SyncedTableStatus": matchN(1, [close({
		// Detailed status of a synced table. Shown if the synced table is
		// in the SYNCED_CONTINUOUS_UPDATE
		// or the SYNCED_UPDATING_PIPELINE_RESOURCES state.
		continuous_update_status?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/database.SyncedTableContinuousUpdateStatus"

		// The state of the synced table.
		detailed_state?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/database.SyncedTableState"

		// Detailed status of a synced table. Shown if the synced table is
		// in the OFFLINE_FAILED or the
		// SYNCED_PIPELINE_FAILED state.
		failed_status?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/database.SyncedTableFailedStatus"

		// Summary of the last successful synchronization from source to
		// destination.
		//
		// Will always be present if there has been a successful sync.
		// Even if the most recent syncs have failed.
		//
		// Limitation:
		// The only exception is if the synced table is doing a FULL
		// REFRESH, then the last sync information
		// will not be available until the full refresh is complete. This
		// limitation will be addressed in a future version.
		//
		// This top-level field is a convenience for consumers who want
		// easy access to last sync information
		// without having to traverse detailed_status.
		last_sync?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/database.SyncedTablePosition"

		// A text description of the current state of the synced table.
		message?: #string

		// ID of the associated pipeline. The pipeline ID may have been
		// provided by the client
		// (in the case of bin packing), or generated by the server (when
		// creating a new pipeline).
		pipeline_id?: #string

		// Detailed status of a synced table. Shown if the synced table is
		// in the
		// PROVISIONING_PIPELINE_RESOURCES or the
		// PROVISIONING_INITIAL_SNAPSHOT state.
		provisioning_status?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/database.SyncedTableProvisioningStatus"

		// Detailed status of a synced table. Shown if the synced table is
		// in the SYNCED_TRIGGERED_UPDATE
		// or the SYNCED_NO_PENDING_UPDATE state.
		triggered_update_status?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/database.SyncedTableTriggeredUpdateStatus"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/database.SyncedTableTriggeredUpdateStatus": matchN(1, [close({
		// The last source table Delta version that was successfully
		// synced to the synced table.
		last_processed_commit_version?: #int64

		// The end timestamp of the last time any data was synchronized
		// from the source table to the synced
		// table. This is when the data is available in the synced table.
		timestamp?: #string

		// Progress of the active data synchronization pipeline.
		triggered_update_progress?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/database.SyncedTablePipelineProgress"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.AuthenticationMethod": matchN(1, ["OAUTH" | "PAT", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.CleanRoomsNotebookTask": matchN(1, [close({
		// The clean room that the notebook belongs to.
		clean_room_name!: #string

		// Checksum to validate the freshness of the notebook resource
		// (i.e. the notebook being run is the latest version).
		// It can be fetched by calling the :method:cleanroomassets/get
		// API.
		etag?: #string

		// Base parameters to be used for the clean room notebook job.
		notebook_base_parameters?: _#defs."/$defs/map/string"

		// Name of the notebook being run.
		notebook_name!: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.ComputeConfig": matchN(1, [close({
		// IDof the GPU pool to use.
		gpu_node_pool_id?: #string

		// GPU type.
		gpu_type?: #string

		// Number of GPUs.
		num_gpus!: #int
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.Condition": matchN(1, ["ANY_UPDATED" | "ALL_UPDATED", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.ConditionTask": matchN(1, [close({
		// The left operand of the condition task. Can be either a string
		// value or a job state or parameter reference.
		left!: #string

		// * `EQUAL_TO`, `NOT_EQUAL` operators perform string comparison
		// of their operands. This means that `“12.0” == “12”` will
		// evaluate to `false`.
		// * `GREATER_THAN`, `GREATER_THAN_OR_EQUAL`, `LESS_THAN`,
		// `LESS_THAN_OR_EQUAL` operators perform numeric comparison of
		// their operands. `“12.0” >= “12”` will evaluate to `true`,
		// `“10.0” >= “12”` will evaluate to `false`.
		//
		// The boolean comparison to task values can be implemented with
		// operators `EQUAL_TO`, `NOT_EQUAL`. If a task value was set to
		// a boolean value, it will be serialized to `“true”` or
		// `“false”` for the comparison.
		op!: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.ConditionTaskOp"

		// The right operand of the condition task. Can be either a string
		// value or a job state or parameter reference.
		right!: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.ConditionTaskOp": matchN(1, ["EQUAL_TO" | "GREATER_THAN" | "GREATER_THAN_OR_EQUAL" | "LESS_THAN" | "LESS_THAN_OR_EQUAL" | "NOT_EQUAL", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.Continuous": matchN(1, [close({
		// Indicate whether the continuous execution of the job is paused
		// or not. Defaults to UNPAUSED.
		pause_status?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.PauseStatus"

		// Indicate whether the continuous job is applying task level
		// retries or not. Defaults to NEVER.
		task_retry_mode?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.TaskRetryMode"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.CronSchedule": matchN(1, [close({
		// Indicate whether this schedule is paused or not.
		pause_status?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.PauseStatus"

		// A Cron expression using Quartz syntax that describes the
		// schedule for a job. See [Cron
		// Trigger](http://www.quartz-scheduler.org/documentation/quartz-2.3.0/tutorials/crontrigger.html)
		// for details. This field is required.
		quartz_cron_expression!: #string

		// A Java timezone ID. The schedule for a job is resolved with
		// respect to this timezone. See [Java
		// TimeZone](https://docs.oracle.com/javase/7/docs/api/java/util/TimeZone.html)
		// for details. This field is required.
		timezone_id!: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.DashboardTask": matchN(1, [close({
		dashboard_id?: #string
		subscription?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.Subscription"

		// Optional: The warehouse id to execute the dashboard with for
		// the schedule.
		// If not specified, the default warehouse of the dashboard will
		// be used.
		warehouse_id?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.DbtCloudTask": matchN(1, [close({
		// The resource name of the UC connection that authenticates the
		// dbt Cloud for this task
		connection_resource_name?: #string

		// Id of the dbt Cloud job to be triggered
		dbt_cloud_job_id?: #int64
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.DbtPlatformTask": matchN(1, [close({
		// The resource name of the UC connection that authenticates the
		// dbt platform for this task
		connection_resource_name?: #string

		// Id of the dbt platform job to be triggered. Specified as a
		// string for maximum compatibility with clients.
		dbt_platform_job_id?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.DbtTask": matchN(1, [close({
		// Optional name of the catalog to use. The value is the top level
		// in the 3-level namespace of Unity Catalog (catalog / schema /
		// relation). The catalog value can only be specified if a
		// warehouse_id is specified. Requires dbt-databricks >= 1.1.1.
		catalog?: #string

		// A list of dbt commands to execute. All commands must start with
		// `dbt`. This parameter must not be empty. A maximum of up to 10
		// commands can be provided.
		commands!: _#defs."/$defs/slice/string"

		// Optional (relative) path to the profiles directory. Can only be
		// specified if no warehouse_id is specified. If no warehouse_id
		// is specified and this folder is unset, the root directory is
		// used.
		profiles_directory?: #string

		// Path to the project directory. Optional for Git sourced tasks,
		// in which
		// case if no value is provided, the root of the Git repository is
		// used.
		project_directory?: #string

		// Optional schema to write to. This parameter is only used when a
		// warehouse_id is also provided. If not provided, the `default`
		// schema is used.
		schema?: #string

		// Optional location type of the project directory. When set to
		// `WORKSPACE`, the project will be retrieved
		// from the local Databricks workspace. When set to `GIT`, the
		// project will be retrieved from a Git repository
		// defined in `git_source`. If the value is empty, the task will
		// use `GIT` if `git_source` is defined and `WORKSPACE`
		// otherwise.
		//
		// * `WORKSPACE`: Project is located in Databricks workspace.
		// * `GIT`: Project is located in cloud Git provider.
		source?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.Source"

		// ID of the SQL warehouse to connect to. If provided, we
		// automatically generate and provide the profile and connection
		// details to dbt. It can be overridden on a per-command basis by
		// using the `--profiles-dir` command line argument.
		warehouse_id?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.FileArrivalTriggerConfiguration": matchN(1, [close({
		// If set, the trigger starts a run only after the specified
		// amount of time passed since
		// the last time the trigger fired. The minimum allowed value is
		// 60 seconds
		min_time_between_triggers_seconds?: #int

		// URL to be monitored for file arrivals. The path must point to
		// the root or a subpath of the external location.
		url!: #string

		// If set, the trigger starts a run only after no file activity
		// has occurred for the specified amount of time.
		// This makes it possible to wait for a batch of incoming files to
		// arrive before triggering a run. The
		// minimum allowed value is 60 seconds.
		wait_after_last_change_seconds?: #int
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.ForEachTask": matchN(1, [close({
		// An optional maximum allowed number of concurrent runs of the
		// task.
		// Set this value if you want to be able to execute multiple runs
		// of the task concurrently.
		concurrency?: #int

		// Array for task to iterate on. This can be a JSON string or a
		// reference to
		// an array parameter.
		inputs!: #string

		// Configuration for the task that will be run for each element in
		// the array
		task!: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.Task"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.GenAiComputeTask": matchN(1, [close({
		// Command launcher to run the actual script, e.g. bash, python
		// etc.
		command?: #string
		compute?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.ComputeConfig"

		// Runtime image
		dl_runtime_image!: #string

		// Optional string containing the name of the MLflow experiment to
		// log the run to. If name is not
		// found, backend will create the mlflow experiment using the
		// name.
		mlflow_experiment_name?: #string

		// Optional location type of the training script. When set to
		// `WORKSPACE`, the script will be retrieved from the local
		// Databricks workspace. When set to `GIT`, the script will be
		// retrieved from a Git repository
		// defined in `git_source`. If the value is empty, the task will
		// use `GIT` if `git_source` is defined and `WORKSPACE`
		// otherwise.
		// * `WORKSPACE`: Script is located in Databricks workspace.
		// * `GIT`: Script is located in cloud Git provider.
		source?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.Source"

		// The training script file path to be executed. Cloud file URIs
		// (such as dbfs:/, s3:/, adls:/, gcs:/) and workspace paths are
		// supported. For python files stored in the Databricks
		// workspace, the path must be absolute and begin with `/`. For
		// files stored in a remote repository, the path must be
		// relative. This field is required.
		training_script_path?: #string

		// Optional string containing model parameters passed to the
		// training script in yaml format.
		// If present, then the content in yaml_parameters_file_path will
		// be ignored.
		yaml_parameters?: #string

		// Optional path to a YAML file containing model parameters passed
		// to the training script.
		yaml_parameters_file_path?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.GitProvider": matchN(1, ["gitHub" | "bitbucketCloud" | "azureDevOpsServices" | "gitHubEnterprise" | "bitbucketServer" | "gitLab" | "gitLabEnterpriseEdition" | "awsCodeCommit", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.GitSource": matchN(1, [close({
		// Name of the branch to be checked out and used by this job. This
		// field cannot be specified in conjunction with git_tag or
		// git_commit.
		git_branch?: #string

		// Commit to be checked out and used by this job. This field
		// cannot be specified in conjunction with git_branch or git_tag.
		git_commit?: #string

		// Unique identifier of the service used to host the Git
		// repository. The value is case insensitive.
		git_provider!: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.GitProvider"

		// Name of the tag to be checked out and used by this job. This
		// field cannot be specified in conjunction with git_branch or
		// git_commit.
		git_tag?: #string

		// URL of the repository to be cloned by this job.
		git_url!: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.JobCluster": matchN(1, [close({
		// A unique name for the job cluster. This field is required and
		// must be unique within the job.
		// `JobTaskSettings` may refer to this field to determine which
		// cluster to launch for the task execution.
		job_cluster_key!: #string

		// If new_cluster, a description of a cluster that is created for
		// each task.
		new_cluster!: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.ClusterSpec"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.JobEmailNotifications": matchN(1, [close({
		// If true, do not send email to recipients specified in
		// `on_failure` if the run is skipped.
		// This field is `deprecated`. Please use the
		// `notification_settings.no_alert_for_skipped_runs` field.
		no_alert_for_skipped_runs?: #bool @deprecated()

		// A list of email addresses to be notified when the duration of a
		// run exceeds the threshold specified for the
		// `RUN_DURATION_SECONDS` metric in the `health` field. If no
		// rule for the `RUN_DURATION_SECONDS` metric is specified in the
		// `health` field for the job, notifications are not sent.
		on_duration_warning_threshold_exceeded?: _#defs."/$defs/slice/string"

		// A list of email addresses to be notified when a run
		// unsuccessfully completes. A run is considered to have
		// completed unsuccessfully if it ends with an `INTERNAL_ERROR`
		// `life_cycle_state` or a `FAILED`, or `TIMED_OUT` result_state.
		// If this is not specified on job creation, reset, or update the
		// list is empty, and notifications are not sent.
		on_failure?: _#defs."/$defs/slice/string"

		// A list of email addresses to be notified when a run begins. If
		// not specified on job creation, reset, or update, the list is
		// empty, and notifications are not sent.
		on_start?: _#defs."/$defs/slice/string"

		// A list of email addresses to notify when any streaming backlog
		// thresholds are exceeded for any stream.
		// Streaming backlog thresholds can be set in the `health` field
		// using the following metrics: `STREAMING_BACKLOG_BYTES`,
		// `STREAMING_BACKLOG_RECORDS`, `STREAMING_BACKLOG_SECONDS`, or
		// `STREAMING_BACKLOG_FILES`.
		// Alerting is based on the 10-minute average of these metrics. If
		// the issue persists, notifications are resent every 30 minutes.
		on_streaming_backlog_exceeded?: _#defs."/$defs/slice/string"

		// A list of email addresses to be notified when a run
		// successfully completes. A run is considered to have completed
		// successfully if it ends with a `TERMINATED` `life_cycle_state`
		// and a `SUCCESS` result_state. If not specified on job
		// creation, reset, or update, the list is empty, and
		// notifications are not sent.
		on_success?: _#defs."/$defs/slice/string"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.JobEnvironment": matchN(1, [close({
		// The key of an environment. It has to be unique within a job.
		environment_key!: #string
		spec?:            _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.Environment"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.JobNotificationSettings": matchN(1, [close({
		// If true, do not send notifications to recipients specified in
		// `on_failure` if the run is canceled.
		no_alert_for_canceled_runs?: #bool

		// If true, do not send notifications to recipients specified in
		// `on_failure` if the run is skipped.
		no_alert_for_skipped_runs?: #bool
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.JobParameterDefinition": matchN(1, [close({
		// Default value of the parameter.
		default!: #string

		// The name of the defined parameter. May only contain
		// alphanumeric characters, `_`, `-`, and `.`
		name!: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.JobRunAs": matchN(1, [close({
		// The application ID of an active service principal. Setting this
		// field requires the `servicePrincipal/user` role.
		service_principal_name?: #string

		// The email of an active workspace user. Non-admin users can only
		// set this field to their own email.
		user_name?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.JobsHealthMetric": matchN(1, ["RUN_DURATION_SECONDS" | "STREAMING_BACKLOG_BYTES" | "STREAMING_BACKLOG_RECORDS" | "STREAMING_BACKLOG_SECONDS" | "STREAMING_BACKLOG_FILES", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.JobsHealthOperator": matchN(1, ["GREATER_THAN", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.JobsHealthRule": matchN(1, [close({
		metric!: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.JobsHealthMetric"
		op!:     _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.JobsHealthOperator"

		// Specifies the threshold value that the health metric should
		// obey to satisfy the health rule.
		value!: #int64
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.JobsHealthRules": matchN(1, [close({
		rules?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/jobs.JobsHealthRule"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.NotebookTask": matchN(1, [close({
		// Base parameters to be used for each run of this job. If the run
		// is initiated by a call to :method:jobs/run
		// Now with parameters specified, the two parameters maps are
		// merged. If the same key is specified in
		// `base_parameters` and in `run-now`, the value from `run-now` is
		// used.
		// Use [Task parameter
		// variables](https://docs.databricks.com/jobs.html#parameter-variables)
		// to set parameters containing information about job runs.
		//
		// If the notebook takes a parameter that is not specified in the
		// job’s `base_parameters` or the `run-now` override parameters,
		// the default value from the notebook is used.
		//
		// Retrieve these parameters in a notebook using
		// [dbutils.widgets.get](https://docs.databricks.com/dev-tools/databricks-utils.html#dbutils-widgets).
		//
		// The JSON representation of this field cannot exceed 1MB.
		base_parameters?: _#defs."/$defs/map/string"

		// The path of the notebook to be run in the Databricks workspace
		// or remote repository.
		// For notebooks stored in the Databricks workspace, the path must
		// be absolute and begin with a slash.
		// For notebooks stored in a remote repository, the path must be
		// relative. This field is required.
		notebook_path!: #string

		// Optional location type of the notebook. When set to
		// `WORKSPACE`, the notebook will be retrieved from the local
		// Databricks workspace. When set to `GIT`, the notebook will be
		// retrieved from a Git repository
		// defined in `git_source`. If the value is empty, the task will
		// use `GIT` if `git_source` is defined and `WORKSPACE`
		// otherwise.
		// * `WORKSPACE`: Notebook is located in Databricks workspace.
		// * `GIT`: Notebook is located in cloud Git provider.
		source?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.Source"

		// Optional `warehouse_id` to run the notebook on a SQL warehouse.
		// Classic SQL warehouses are NOT supported, please use
		// serverless or pro SQL warehouses.
		//
		// Note that SQL warehouses only support SQL cells; if the
		// notebook contains non-SQL cells, the run will fail.
		warehouse_id?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.PauseStatus": matchN(1, ["UNPAUSED" | "PAUSED", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.PerformanceTarget": matchN(1, ["PERFORMANCE_OPTIMIZED" | "STANDARD", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.PeriodicTriggerConfiguration": matchN(1, [close({
		// The interval at which the trigger should run.
		interval!: #int

		// The unit of time for the interval.
		unit!: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.PeriodicTriggerConfigurationTimeUnit"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.PeriodicTriggerConfigurationTimeUnit": matchN(1, ["HOURS" | "DAYS" | "WEEKS", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.PipelineParams": matchN(1, [close({
		// If true, triggers a full refresh on the delta live table.
		full_refresh?: #bool
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.PipelineTask": matchN(1, [close({
		// If true, triggers a full refresh on the delta live table.
		full_refresh?: #bool

		// The full name of the pipeline task to execute.
		pipeline_id!: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.PowerBiModel": matchN(1, [close({
		// How the published Power BI model authenticates to Databricks
		authentication_method?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.AuthenticationMethod"

		// The name of the Power BI model
		model_name?: #string

		// Whether to overwrite existing Power BI models
		overwrite_existing?: #bool

		// The default storage mode of the Power BI model
		storage_mode?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.StorageMode"

		// The name of the Power BI workspace of the model
		workspace_name?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.PowerBiTable": matchN(1, [close({
		// The catalog name in Databricks
		catalog?: #string

		// The table name in Databricks
		name?: #string

		// The schema name in Databricks
		schema?: #string

		// The Power BI storage mode of the table
		storage_mode?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.StorageMode"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.PowerBiTask": matchN(1, [close({
		// The resource name of the UC connection to authenticate from
		// Databricks to Power BI
		connection_resource_name?: #string

		// The semantic model to update
		power_bi_model?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.PowerBiModel"

		// Whether the model should be refreshed after the update
		refresh_after_update?: #bool

		// The tables to be exported to Power BI
		tables?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/jobs.PowerBiTable"

		// The SQL warehouse ID to use as the Power BI data source
		warehouse_id?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.PythonWheelTask": matchN(1, [close({
		// Named entry point to use, if it does not exist in the metadata
		// of the package it executes the function from the package
		// directly using `$packageName.$entryPoint()`
		entry_point!: #string

		// Command-line parameters passed to Python wheel task in the form
		// of `["--name=task", "--data=dbfs:/path/to/data.json"]`. Leave
		// it empty if `parameters` is not null.
		named_parameters?: _#defs."/$defs/map/string"

		// Name of the package to execute
		package_name!: #string

		// Command-line parameters passed to Python wheel task. Leave it
		// empty if `named_parameters` is not null.
		parameters?: _#defs."/$defs/slice/string"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.QueueSettings": matchN(1, [close({
		// If true, enable queueing for the job. This is a required field.
		enabled!: #bool
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.RunIf": matchN(1, ["ALL_SUCCESS" | "ALL_DONE" | "NONE_FAILED" | "AT_LEAST_ONE_SUCCESS" | "ALL_FAILED" | "AT_LEAST_ONE_FAILED", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.RunJobTask": matchN(1, [close({
		// An array of commands to execute for jobs with the dbt task, for
		// example `"dbt_commands": ["dbt deps", "dbt seed", "dbt deps",
		// "dbt seed", "dbt run"]`
		dbt_commands?: _#defs."/$defs/slice/string" @deprecated()

		// A list of parameters for jobs with Spark JAR tasks, for example
		// `"jar_params": ["john doe", "35"]`.
		// The parameters are used to invoke the main function of the main
		// class specified in the Spark JAR task.
		// If not specified upon `run-now`, it defaults to an empty list.
		// jar_params cannot be specified in conjunction with
		// notebook_params.
		// The JSON representation of this field (for example
		// `{"jar_params":["john doe","35"]}`) cannot exceed 10,000
		// bytes.
		//
		// Use [Task parameter
		// variables](https://docs.databricks.com/jobs.html#parameter-variables)
		// to set parameters containing information about job runs.
		jar_params?: _#defs."/$defs/slice/string" @deprecated()

		// ID of the job to trigger.
		job_id!: #int64

		// Job-level parameters used to trigger the job.
		job_parameters?: _#defs."/$defs/map/string"

		// A map from keys to values for jobs with notebook task, for
		// example `"notebook_params": {"name": "john doe", "age":
		// "35"}`.
		// The map is passed to the notebook and is accessible through the
		// [dbutils.widgets.get](https://docs.databricks.com/dev-tools/databricks-utils.html)
		// function.
		//
		// If not specified upon `run-now`, the triggered run uses the
		// job’s base parameters.
		//
		// notebook_params cannot be specified in conjunction with
		// jar_params.
		//
		// Use [Task parameter
		// variables](https://docs.databricks.com/jobs.html#parameter-variables)
		// to set parameters containing information about job runs.
		//
		// The JSON representation of this field (for example
		// `{"notebook_params":{"name":"john doe","age":"35"}}`) cannot
		// exceed 10,000 bytes.
		notebook_params?: _#defs."/$defs/map/string" @deprecated()

		// Controls whether the pipeline should perform a full refresh
		pipeline_params?:     _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.PipelineParams"
		python_named_params?: _#defs."/$defs/map/string" @deprecated()

		// A list of parameters for jobs with Python tasks, for example
		// `"python_params": ["john doe", "35"]`.
		// The parameters are passed to Python file as command-line
		// parameters. If specified upon `run-now`, it would overwrite
		// the parameters specified in job setting. The JSON
		// representation of this field (for example
		// `{"python_params":["john doe","35"]}`)
		// cannot exceed 10,000 bytes.
		//
		// Use [Task parameter
		// variables](https://docs.databricks.com/jobs.html#parameter-variables)
		// to set parameters containing information about job runs.
		//
		// Important
		//
		// These parameters accept only Latin characters (ASCII character
		// set). Using non-ASCII characters returns an error.
		// Examples of invalid, non-ASCII characters are Chinese, Japanese
		// kanjis, and emojis.
		python_params?: _#defs."/$defs/slice/string" @deprecated()

		// A list of parameters for jobs with spark submit task, for
		// example `"spark_submit_params": ["--class",
		// "org.apache.spark.examples.SparkPi"]`.
		// The parameters are passed to spark-submit script as
		// command-line parameters. If specified upon `run-now`, it would
		// overwrite the
		// parameters specified in job setting. The JSON representation of
		// this field (for example `{"python_params":["john doe","35"]}`)
		// cannot exceed 10,000 bytes.
		//
		// Use [Task parameter
		// variables](https://docs.databricks.com/jobs.html#parameter-variables)
		// to set parameters containing information about job runs
		//
		// Important
		//
		// These parameters accept only Latin characters (ASCII character
		// set). Using non-ASCII characters returns an error.
		// Examples of invalid, non-ASCII characters are Chinese, Japanese
		// kanjis, and emojis.
		spark_submit_params?: _#defs."/$defs/slice/string" @deprecated()

		// A map from keys to values for jobs with SQL task, for example
		// `"sql_params": {"name": "john doe", "age": "35"}`. The SQL
		// alert task does not support custom parameters.
		sql_params?: _#defs."/$defs/map/string" @deprecated()
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.Source": matchN(1, ["WORKSPACE" | "GIT", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.SparkJarTask": matchN(1, [close({
		// Deprecated since 04/2016. Provide a `jar` through the
		// `libraries` field instead. For an example, see
		// :method:jobs/create.
		jar_uri?: #string @deprecated()

		// The full name of the class containing the main method to be
		// executed. This class must be contained in a JAR provided as a
		// library.
		//
		// The code must use `SparkContext.getOrCreate` to obtain a Spark
		// context; otherwise, runs of the job fail.
		main_class_name?: #string

		// Parameters passed to the main method.
		//
		// Use [Task parameter
		// variables](https://docs.databricks.com/jobs.html#parameter-variables)
		// to set parameters containing information about job runs.
		parameters?: _#defs."/$defs/slice/string"

		// Deprecated. A value of `false` is no longer supported.
		run_as_repl?: #bool @deprecated()
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.SparkPythonTask": matchN(1, [close({
		// Command line parameters passed to the Python file.
		//
		// Use [Task parameter
		// variables](https://docs.databricks.com/jobs.html#parameter-variables)
		// to set parameters containing information about job runs.
		parameters?: _#defs."/$defs/slice/string"

		// The Python file to be executed. Cloud file URIs (such as
		// dbfs:/, s3:/, adls:/, gcs:/) and workspace paths are
		// supported. For python files stored in the Databricks
		// workspace, the path must be absolute and begin with `/`. For
		// files stored in a remote repository, the path must be
		// relative. This field is required.
		python_file!: #string

		// Optional location type of the Python file. When set to
		// `WORKSPACE` or not specified, the file will be retrieved from
		// the local
		// Databricks workspace or cloud location (if the `python_file`
		// has a URI format). When set to `GIT`,
		// the Python file will be retrieved from a Git repository defined
		// in `git_source`.
		//
		// * `WORKSPACE`: The Python file is located in a Databricks
		// workspace or at a cloud filesystem URI.
		// * `GIT`: The Python file is located in a remote Git repository.
		source?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.Source"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.SparkSubmitTask": matchN(1, [close({
		// Command-line parameters passed to spark submit.
		//
		// Use [Task parameter
		// variables](https://docs.databricks.com/jobs.html#parameter-variables)
		// to set parameters containing information about job runs.
		parameters?: _#defs."/$defs/slice/string"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.SqlTask": matchN(1, [close({
		// If alert, indicates that this job must refresh a SQL alert.
		alert?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.SqlTaskAlert"

		// If dashboard, indicates that this job must refresh a SQL
		// dashboard.
		dashboard?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.SqlTaskDashboard"

		// If file, indicates that this job runs a SQL file in a remote
		// Git repository.
		file?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.SqlTaskFile"

		// Parameters to be used for each run of this job. The SQL alert
		// task does not support custom parameters.
		parameters?: _#defs."/$defs/map/string"

		// If query, indicates that this job must execute a SQL query.
		query?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.SqlTaskQuery"

		// The canonical identifier of the SQL warehouse. Recommended to
		// use with serverless or pro SQL warehouses. Classic SQL
		// warehouses are only supported for SQL alert, dashboard and
		// query tasks and are limited to scheduled single-task jobs.
		warehouse_id!: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.SqlTaskAlert": matchN(1, [close({
		// The canonical identifier of the SQL alert.
		alert_id!: #string

		// If true, the alert notifications are not sent to subscribers.
		pause_subscriptions?: #bool

		// If specified, alert notifications are sent to subscribers.
		subscriptions?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/jobs.SqlTaskSubscription"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.SqlTaskDashboard": matchN(1, [close({
		// Subject of the email sent to subscribers of this task.
		custom_subject?: #string

		// The canonical identifier of the SQL dashboard.
		dashboard_id!: #string

		// If true, the dashboard snapshot is not taken, and emails are
		// not sent to subscribers.
		pause_subscriptions?: #bool

		// If specified, dashboard snapshots are sent to subscriptions.
		subscriptions?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/jobs.SqlTaskSubscription"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.SqlTaskFile": matchN(1, [close({
		// Path of the SQL file. Must be relative if the source is a
		// remote Git repository and absolute for workspace paths.
		path!: #string

		// Optional location type of the SQL file. When set to
		// `WORKSPACE`, the SQL file will be retrieved
		// from the local Databricks workspace. When set to `GIT`, the SQL
		// file will be retrieved from a Git repository
		// defined in `git_source`. If the value is empty, the task will
		// use `GIT` if `git_source` is defined and `WORKSPACE`
		// otherwise.
		//
		// * `WORKSPACE`: SQL file is located in Databricks workspace.
		// * `GIT`: SQL file is located in cloud Git provider.
		source?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.Source"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.SqlTaskQuery": matchN(1, [close({
		// The canonical identifier of the SQL query.
		query_id!: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.SqlTaskSubscription": matchN(1, [close({
		// The canonical identifier of the destination to receive email
		// notification. This parameter is mutually exclusive with
		// user_name. You cannot set both destination_id and user_name
		// for subscription notifications.
		destination_id?: #string

		// The user name to receive the subscription email. This parameter
		// is mutually exclusive with destination_id. You cannot set both
		// destination_id and user_name for subscription notifications.
		user_name?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.StorageMode": matchN(1, ["DIRECT_QUERY" | "IMPORT" | "DUAL", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.Subscription": matchN(1, [close({
		// Optional: Allows users to specify a custom subject line on the
		// email sent
		// to subscribers.
		custom_subject?: #string

		// When true, the subscription will not send emails.
		paused?:      #bool
		subscribers?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/jobs.SubscriptionSubscriber"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.SubscriptionSubscriber": matchN(1, [close({
		destination_id?: #string
		user_name?:      #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.TableUpdateTriggerConfiguration": matchN(1, [close({
		// The table(s) condition based on which to trigger a job run.
		condition?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.Condition"

		// If set, the trigger starts a run only after the specified
		// amount of time has passed since
		// the last time the trigger fired. The minimum allowed value is
		// 60 seconds.
		min_time_between_triggers_seconds?: #int

		// A list of Delta tables to monitor for changes. The table name
		// must be in the format `catalog_name.schema_name.table_name`.
		table_names?: _#defs."/$defs/slice/string"

		// If set, the trigger starts a run only after no table updates
		// have occurred for the specified time
		// and can be used to wait for a series of table updates before
		// triggering a run. The
		// minimum allowed value is 60 seconds.
		wait_after_last_change_seconds?: #int
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.Task": matchN(1, [close({
		// The task runs a [clean
		// rooms](https://docs.databricks.com/en/clean-rooms/index.html)
		// notebook
		// when the `clean_rooms_notebook_task` field is present.
		clean_rooms_notebook_task?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.CleanRoomsNotebookTask"

		// The task evaluates a condition that can be used to control the
		// execution of other tasks when the `condition_task` field is
		// present.
		// The condition task does not require a cluster to execute and
		// does not support retries or notifications.
		condition_task?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.ConditionTask"

		// The task refreshes a dashboard and sends a snapshot to
		// subscribers.
		dashboard_task?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.DashboardTask"

		// Task type for dbt cloud, deprecated in favor of the new name
		// dbt_platform_task
		dbt_cloud_task?:    _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.DbtCloudTask" @deprecated()
		dbt_platform_task?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.DbtPlatformTask"

		// The task runs one or more dbt commands when the `dbt_task`
		// field is present. The dbt task requires both Databricks SQL
		// and the ability to use a serverless or a pro SQL warehouse.
		dbt_task?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.DbtTask"

		// An optional array of objects specifying the dependency graph of
		// the task. All tasks specified in this field must complete
		// before executing this task. The task will run only if the
		// `run_if` condition is true.
		// The key is `task_key`, and the value is the name assigned to
		// the dependent task.
		depends_on?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/jobs.TaskDependency"

		// An optional description for this task.
		description?: #string

		// An option to disable auto optimization in serverless
		disable_auto_optimization?: #bool

		// An optional set of email addresses that is notified when runs
		// of this task begin or complete as well as when this task is
		// deleted. The default behavior is to not send any emails.
		email_notifications?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.TaskEmailNotifications"

		// The key that references an environment spec in a job. This
		// field is required for Python script, Python wheel and dbt
		// tasks when using serverless compute.
		environment_key?: #string

		// If existing_cluster_id, the ID of an existing cluster that is
		// used for all runs.
		// When running jobs or tasks on an existing cluster, you may need
		// to manually restart
		// the cluster if it stops responding. We suggest running jobs and
		// tasks on new clusters for
		// greater reliability
		existing_cluster_id?: #string

		// The task executes a nested task for every input provided when
		// the `for_each_task` field is present.
		for_each_task?:       _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.ForEachTask"
		gen_ai_compute_task?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.GenAiComputeTask"
		health?:              _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.JobsHealthRules"

		// If job_cluster_key, this task is executed reusing the cluster
		// specified in `job.settings.job_clusters`.
		job_cluster_key?: #string

		// An optional list of libraries to be installed on the cluster.
		// The default value is an empty list.
		libraries?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/compute.Library"

		// An optional maximum number of times to retry an unsuccessful
		// run. A run is considered to be unsuccessful if it completes
		// with the `FAILED` result_state or `INTERNAL_ERROR`
		// `life_cycle_state`. The value `-1` means to retry indefinitely
		// and the value `0` means to never retry.
		max_retries?: #int

		// An optional minimal interval in milliseconds between the start
		// of the failed run and the subsequent retry run. The default
		// behavior is that unsuccessful runs are immediately retried.
		min_retry_interval_millis?: #int

		// If new_cluster, a description of a new cluster that is created
		// for each run.
		new_cluster?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.ClusterSpec"

		// The task runs a notebook when the `notebook_task` field is
		// present.
		notebook_task?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.NotebookTask"

		// Optional notification settings that are used when sending
		// notifications to each of the `email_notifications` and
		// `webhook_notifications` for this task.
		notification_settings?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.TaskNotificationSettings"

		// The task triggers a pipeline update when the `pipeline_task`
		// field is present. Only pipelines configured to use triggered
		// more are supported.
		pipeline_task?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.PipelineTask"

		// The task triggers a Power BI semantic model update when the
		// `power_bi_task` field is present.
		power_bi_task?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.PowerBiTask"

		// The task runs a Python wheel when the `python_wheel_task` field
		// is present.
		python_wheel_task?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.PythonWheelTask"

		// An optional policy to specify whether to retry a job when it
		// times out. The default behavior
		// is to not retry on timeout.
		retry_on_timeout?: #bool

		// An optional value specifying the condition determining whether
		// the task is run once its dependencies have been completed.
		//
		// * `ALL_SUCCESS`: All dependencies have executed and succeeded
		// * `AT_LEAST_ONE_SUCCESS`: At least one dependency has succeeded
		// * `NONE_FAILED`: None of the dependencies have failed and at
		// least one was executed
		// * `ALL_DONE`: All dependencies have been completed
		// * `AT_LEAST_ONE_FAILED`: At least one dependency failed
		// * `ALL_FAILED`: ALl dependencies have failed
		run_if?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.RunIf"

		// The task triggers another job when the `run_job_task` field is
		// present.
		run_job_task?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.RunJobTask"

		// The task runs a JAR when the `spark_jar_task` field is present.
		spark_jar_task?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.SparkJarTask"

		// The task runs a Python file when the `spark_python_task` field
		// is present.
		spark_python_task?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.SparkPythonTask"

		// (Legacy) The task runs the spark-submit script when the
		// `spark_submit_task` field is present. This task can run only
		// on new clusters and is not compatible with serverless compute.
		//
		// In the `new_cluster` specification, `libraries` and
		// `spark_conf` are not supported. Instead, use `--jars` and
		// `--py-files` to add Java and Python libraries and `--conf` to
		// set the Spark configurations.
		//
		// `master`, `deploy-mode`, and `executor-cores` are automatically
		// configured by Databricks; you _cannot_ specify them in
		// parameters.
		//
		// By default, the Spark submit job uses all available memory
		// (excluding reserved memory for Databricks services). You can
		// set `--driver-memory`, and `--executor-memory` to a smaller
		// value to leave some room for off-heap usage.
		//
		// The `--jars`, `--py-files`, `--files` arguments support DBFS
		// and S3 paths.
		spark_submit_task?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.SparkSubmitTask"

		// The task runs a SQL query or file, or it refreshes a SQL alert
		// or a legacy SQL dashboard when the `sql_task` field is
		// present.
		sql_task?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.SqlTask"

		// A unique name for the task. This field is used to refer to this
		// task from other tasks.
		// This field is required and must be unique within its parent
		// job.
		// On Update or Reset, this field is used to reference the tasks
		// to be updated or reset.
		task_key!: #string

		// An optional timeout applied to each run of this job task. A
		// value of `0` means no timeout.
		timeout_seconds?: #int

		// A collection of system notification IDs to notify when runs of
		// this task begin or complete. The default behavior is to not
		// send any system notifications.
		webhook_notifications?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.WebhookNotifications"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.TaskDependency": matchN(1, [close({
		// Can only be specified on condition task dependencies. The
		// outcome of the dependent task that must be met for this task
		// to run.
		outcome?: #string

		// The name of the task this task depends on.
		task_key!: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.TaskEmailNotifications": matchN(1, [close({
		// If true, do not send email to recipients specified in
		// `on_failure` if the run is skipped.
		// This field is `deprecated`. Please use the
		// `notification_settings.no_alert_for_skipped_runs` field.
		no_alert_for_skipped_runs?: #bool @deprecated()

		// A list of email addresses to be notified when the duration of a
		// run exceeds the threshold specified for the
		// `RUN_DURATION_SECONDS` metric in the `health` field. If no
		// rule for the `RUN_DURATION_SECONDS` metric is specified in the
		// `health` field for the job, notifications are not sent.
		on_duration_warning_threshold_exceeded?: _#defs."/$defs/slice/string"

		// A list of email addresses to be notified when a run
		// unsuccessfully completes. A run is considered to have
		// completed unsuccessfully if it ends with an `INTERNAL_ERROR`
		// `life_cycle_state` or a `FAILED`, or `TIMED_OUT` result_state.
		// If this is not specified on job creation, reset, or update the
		// list is empty, and notifications are not sent.
		on_failure?: _#defs."/$defs/slice/string"

		// A list of email addresses to be notified when a run begins. If
		// not specified on job creation, reset, or update, the list is
		// empty, and notifications are not sent.
		on_start?: _#defs."/$defs/slice/string"

		// A list of email addresses to notify when any streaming backlog
		// thresholds are exceeded for any stream.
		// Streaming backlog thresholds can be set in the `health` field
		// using the following metrics: `STREAMING_BACKLOG_BYTES`,
		// `STREAMING_BACKLOG_RECORDS`, `STREAMING_BACKLOG_SECONDS`, or
		// `STREAMING_BACKLOG_FILES`.
		// Alerting is based on the 10-minute average of these metrics. If
		// the issue persists, notifications are resent every 30 minutes.
		on_streaming_backlog_exceeded?: _#defs."/$defs/slice/string"

		// A list of email addresses to be notified when a run
		// successfully completes. A run is considered to have completed
		// successfully if it ends with a `TERMINATED` `life_cycle_state`
		// and a `SUCCESS` result_state. If not specified on job
		// creation, reset, or update, the list is empty, and
		// notifications are not sent.
		on_success?: _#defs."/$defs/slice/string"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.TaskNotificationSettings": matchN(1, [close({
		// If true, do not send notifications to recipients specified in
		// `on_start` for the retried runs and do not send notifications
		// to recipients specified in `on_failure` until the last retry
		// of the run.
		alert_on_last_attempt?: #bool

		// If true, do not send notifications to recipients specified in
		// `on_failure` if the run is canceled.
		no_alert_for_canceled_runs?: #bool

		// If true, do not send notifications to recipients specified in
		// `on_failure` if the run is skipped.
		no_alert_for_skipped_runs?: #bool
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.TaskRetryMode": matchN(1, ["NEVER" | "ON_FAILURE", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.TriggerSettings": matchN(1, [close({
		// File arrival trigger settings.
		file_arrival?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.FileArrivalTriggerConfiguration"

		// Whether this trigger is paused or not.
		pause_status?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.PauseStatus"

		// Periodic trigger settings.
		periodic?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.PeriodicTriggerConfiguration"

		// Old table trigger settings name. Deprecated in favor of
		// `table_update`.
		table?:        _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.TableUpdateTriggerConfiguration" @deprecated()
		table_update?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.TableUpdateTriggerConfiguration"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.Webhook": matchN(1, [close({
		id!: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/jobs.WebhookNotifications": matchN(1, [close({
		// An optional list of system notification IDs to call when the
		// duration of a run exceeds the threshold specified for the
		// `RUN_DURATION_SECONDS` metric in the `health` field. A maximum
		// of 3 destinations can be specified for the
		// `on_duration_warning_threshold_exceeded` property.
		on_duration_warning_threshold_exceeded?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/jobs.Webhook"

		// An optional list of system notification IDs to call when the
		// run fails. A maximum of 3 destinations can be specified for
		// the `on_failure` property.
		on_failure?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/jobs.Webhook"

		// An optional list of system notification IDs to call when the
		// run starts. A maximum of 3 destinations can be specified for
		// the `on_start` property.
		on_start?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/jobs.Webhook"

		// An optional list of system notification IDs to call when any
		// streaming backlog thresholds are exceeded for any stream.
		// Streaming backlog thresholds can be set in the `health` field
		// using the following metrics: `STREAMING_BACKLOG_BYTES`,
		// `STREAMING_BACKLOG_RECORDS`, `STREAMING_BACKLOG_SECONDS`, or
		// `STREAMING_BACKLOG_FILES`.
		// Alerting is based on the 10-minute average of these metrics. If
		// the issue persists, notifications are resent every 30 minutes.
		// A maximum of 3 destinations can be specified for the
		// `on_streaming_backlog_exceeded` property.
		on_streaming_backlog_exceeded?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/jobs.Webhook"

		// An optional list of system notification IDs to call when the
		// run completes successfully. A maximum of 3 destinations can be
		// specified for the `on_success` property.
		on_success?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/jobs.Webhook"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/ml.ExperimentTag": matchN(1, [close({
		// The tag key.
		key?: #string

		// The tag value.
		value?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/ml.ModelTag": matchN(1, [close({
		// The tag key.
		key?: #string

		// The tag value.
		value?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.CronTrigger": matchN(1, [close({
		quartz_cron_schedule?: #string
		timezone_id?:          #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.DayOfWeek": matchN(1, ["MONDAY" | "TUESDAY" | "WEDNESDAY" | "THURSDAY" | "FRIDAY" | "SATURDAY" | "SUNDAY", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.EventLogSpec": matchN(1, [close({
		// The UC catalog the event log is published under.
		catalog?: #string

		// The name the event log is published to in UC.
		name?: #string

		// The UC schema the event log is published under.
		schema?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.FileLibrary": matchN(1, [close({
		// The absolute path of the source code.
		path?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.Filters": matchN(1, [close({
		// Paths to exclude.
		exclude?: _#defs."/$defs/slice/string"

		// Paths to include.
		include?: _#defs."/$defs/slice/string"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.IngestionConfig": matchN(1, [close({
		// Select a specific source report.
		report?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.ReportSpec"

		// Select all tables from a specific source schema.
		schema?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.SchemaSpec"

		// Select a specific source table.
		table?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.TableSpec"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.IngestionGatewayPipelineDefinition": matchN(1, [close({
		// [Deprecated, use connection_name instead] Immutable. The Unity
		// Catalog connection that this gateway pipeline uses to
		// communicate with the source.
		connection_id?: #string @deprecated()

		// Immutable. The Unity Catalog connection that this gateway
		// pipeline uses to communicate with the source.
		connection_name!: #string

		// Required, Immutable. The name of the catalog for the gateway
		// pipeline's storage location.
		gateway_storage_catalog!: #string

		// Optional. The Unity Catalog-compatible name for the gateway
		// storage location.
		// This is the destination to use for the data that is extracted
		// by the gateway.
		// Delta Live Tables system will automatically create the storage
		// location under the catalog and schema.
		gateway_storage_name?: #string

		// Required, Immutable. The name of the schema for the gateway
		// pipelines's storage location.
		gateway_storage_schema!: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.IngestionPipelineDefinition": matchN(1, [close({
		// Immutable. The Unity Catalog connection that this ingestion
		// pipeline uses to communicate with the source. This is used
		// with connectors for applications like Salesforce, Workday, and
		// so on.
		connection_name?: #string

		// Immutable. Identifier for the gateway that is used by this
		// ingestion pipeline to communicate with the source database.
		// This is used with connectors to databases like SQL Server.
		ingestion_gateway_id?: #string

		// Required. Settings specifying tables to replicate and the
		// destination for the replicated tables.
		objects?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/pipelines.IngestionConfig"

		// Top-level source configurations
		source_configurations?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/pipelines.SourceConfig"

		// The type of the foreign source.
		// The source type will be inferred from the source connection or
		// ingestion gateway.
		// This field is output only and will be ignored if provided.
		source_type?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.IngestionSourceType"

		// Configuration settings to control the ingestion of tables.
		// These settings are applied to all tables in the pipeline.
		table_configuration?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.TableSpecificConfig"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.IngestionPipelineDefinitionTableSpecificConfigQueryBasedConnectorConfig": matchN(1, [close({
		// The names of the monotonically increasing columns in the source
		// table that are used to enable
		// the table to be read and ingested incrementally through
		// structured streaming.
		// The columns are allowed to have repeated values but have to be
		// non-decreasing.
		// If the source data is merged into the destination (e.g., using
		// SCD Type 1 or Type 2), these
		// columns will implicitly define the `sequence_by` behavior. You
		// can still explicitly set
		// `sequence_by` to override this default.
		cursor_columns?: _#defs."/$defs/slice/string"

		// Specifies a SQL WHERE condition that specifies that the source
		// row has been deleted.
		// This is sometimes referred to as "soft-deletes".
		// For example: "Operation = 'DELETE'" or "is_deleted = true".
		// This field is orthogonal to
		// `hard_deletion_sync_interval_in_seconds`,
		// one for soft-deletes and the other for hard-deletes.
		// See also the hard_deletion_sync_min_interval_in_seconds field
		// for
		// handling of "hard deletes" where the source rows are physically
		// removed from the table.
		deletion_condition?: #string

		// Specifies the minimum interval (in seconds) between snapshots
		// on primary keys
		// for detecting and synchronizing hard deletions—i.e., rows that
		// have been
		// physically removed from the source table.
		// This interval acts as a lower bound. If ingestion runs less
		// frequently than
		// this value, hard deletion synchronization will align with the
		// actual ingestion
		// frequency instead of happening more often.
		// If not set, hard deletion synchronization via snapshots is
		// disabled.
		// This field is mutable and can be updated without triggering a
		// full snapshot.
		hard_deletion_sync_min_interval_in_seconds?: #int64
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.IngestionSourceType": matchN(1, ["MYSQL" | "POSTGRESQL" | "REDSHIFT" | "SQLDW" | "SQLSERVER" | "SALESFORCE" | "BIGQUERY" | "NETSUITE" | "WORKDAY_RAAS" | "GA4_RAW_DATA" | "SERVICENOW" | "MANAGED_POSTGRESQL" | "ORACLE" | "TERADATA" | "SHAREPOINT" | "DYNAMICS365" | "CONFLUENCE" | "META_MARKETING", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.ManualTrigger": matchN(1, [close({}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.NotebookLibrary": matchN(1, [close({
		// The absolute path of the source code.
		path?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.Notifications": matchN(1, [close({
		// A list of alerts that trigger the sending of notifications to
		// the configured
		// destinations. The supported alerts are:
		//
		// * `on-update-success`: A pipeline update completes
		// successfully.
		// * `on-update-failure`: Each time a pipeline update fails.
		// * `on-update-fatal-failure`: A pipeline update fails with a
		// non-retryable (fatal) error.
		// * `on-flow-failure`: A single data flow fails.
		alerts?: _#defs."/$defs/slice/string"

		// A list of email addresses notified when a configured alert is
		// triggered.
		email_recipients?: _#defs."/$defs/slice/string"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.PathPattern": matchN(1, [close({
		// The source code to include for pipelines
		include?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.PipelineCluster": matchN(1, [close({
		// Note: This field won't be persisted. Only API users will check
		// this field.
		apply_policy_default_values?: #bool

		// Parameters needed in order to automatically scale clusters up
		// and down based on load.
		// Note: autoscaling works best with DB runtime versions 3.0 or
		// later.
		autoscale?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.PipelineClusterAutoscale"

		// Attributes related to clusters running on Amazon Web Services.
		// If not specified at cluster creation, a set of default values
		// will be used.
		aws_attributes?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.AwsAttributes"

		// Attributes related to clusters running on Microsoft Azure.
		// If not specified at cluster creation, a set of default values
		// will be used.
		azure_attributes?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.AzureAttributes"

		// The configuration for delivering spark logs to a long-term
		// storage destination.
		// Only dbfs destinations are supported. Only one destination can
		// be specified
		// for one cluster. If the conf is given, the logs will be
		// delivered to the destination every
		// `5 mins`. The destination of driver logs is
		// `$destination/$clusterId/driver`, while
		// the destination of executor logs is
		// `$destination/$clusterId/executor`.
		cluster_log_conf?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.ClusterLogConf"

		// Additional tags for cluster resources. Databricks will tag all
		// cluster resources (e.g., AWS
		// instances and EBS volumes) with these tags in addition to
		// `default_tags`. Notes:
		//
		// - Currently, Databricks allows at most 45 custom tags
		//
		// - Clusters can only reuse cloud resources if the resources'
		// tags are a subset of the cluster tags
		custom_tags?: _#defs."/$defs/map/string"

		// The optional ID of the instance pool for the driver of the
		// cluster belongs.
		// The pool cluster uses the instance pool with id
		// (instance_pool_id) if the driver pool is not
		// assigned.
		driver_instance_pool_id?: #string

		// The node type of the Spark driver.
		// Note that this field is optional; if unset, the driver node
		// type will be set as the same value
		// as `node_type_id` defined above.
		driver_node_type_id?: #string

		// Whether to enable local disk encryption for the cluster.
		enable_local_disk_encryption?: #bool

		// Attributes related to clusters running on Google Cloud
		// Platform.
		// If not specified at cluster creation, a set of default values
		// will be used.
		gcp_attributes?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.GcpAttributes"

		// The configuration for storing init scripts. Any number of
		// destinations can be specified. The scripts are executed
		// sequentially in the order provided. If `cluster_log_conf` is
		// specified, init script logs are sent to
		// `<destination>/<cluster-ID>/init_scripts`.
		init_scripts?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/compute.InitScriptInfo"

		// The optional ID of the instance pool to which the cluster
		// belongs.
		instance_pool_id?: #string

		// A label for the cluster specification, either `default` to
		// configure the default cluster, or `maintenance` to configure
		// the maintenance cluster. This field is optional. The default
		// value is `default`.
		label?: #string

		// This field encodes, through a single value, the resources
		// available to each of
		// the Spark nodes in this cluster. For example, the Spark nodes
		// can be provisioned
		// and optimized for memory or compute intensive workloads. A list
		// of available node
		// types can be retrieved by using the
		// :method:clusters/listNodeTypes API call.
		node_type_id?: #string

		// Number of worker nodes that this cluster should have. A cluster
		// has one Spark Driver
		// and `num_workers` Executors for a total of `num_workers` + 1
		// Spark nodes.
		//
		// Note: When reading the properties of a cluster, this field
		// reflects the desired number
		// of workers rather than the actual current number of workers.
		// For instance, if a cluster
		// is resized from 5 to 10 workers, this field will immediately be
		// updated to reflect
		// the target size of 10 workers, whereas the workers listed in
		// `spark_info` will gradually
		// increase from 5 to 10 as the new nodes are provisioned.
		num_workers?: #int

		// The ID of the cluster policy used to create the cluster if
		// applicable.
		policy_id?: #string

		// An object containing a set of optional, user-specified Spark
		// configuration key-value pairs.
		// See :method:clusters/create for more details.
		spark_conf?: _#defs."/$defs/map/string"

		// An object containing a set of optional, user-specified
		// environment variable key-value pairs.
		// Please note that key-value pair of the form (X,Y) will be
		// exported as is (i.e.,
		// `export X='Y'`) while launching the driver and workers.
		//
		// In order to specify an additional set of
		// `SPARK_DAEMON_JAVA_OPTS`, we recommend appending
		// them to `$SPARK_DAEMON_JAVA_OPTS` as shown in the example
		// below. This ensures that all
		// default databricks managed environmental variables are included
		// as well.
		//
		// Example Spark environment variables:
		// `{"SPARK_WORKER_MEMORY": "28000m", "SPARK_LOCAL_DIRS":
		// "/local_disk0"}` or
		// `{"SPARK_DAEMON_JAVA_OPTS": "$SPARK_DAEMON_JAVA_OPTS
		// -Dspark.shuffle.service.enabled=true"}`
		spark_env_vars?: _#defs."/$defs/map/string"

		// SSH public key contents that will be added to each Spark node
		// in this cluster. The
		// corresponding private keys can be used to login with the user
		// name `ubuntu` on port `2200`.
		// Up to 10 keys can be specified.
		ssh_public_keys?: _#defs."/$defs/slice/string"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.PipelineClusterAutoscale": matchN(1, [close({
		// The maximum number of workers to which the cluster can scale up
		// when overloaded. `max_workers` must be strictly greater than
		// `min_workers`.
		max_workers!: #int

		// The minimum number of workers the cluster can scale down to
		// when underutilized.
		// It is also the initial number of workers the cluster will have
		// after creation.
		min_workers!: #int

		// Databricks Enhanced Autoscaling optimizes cluster utilization
		// by automatically
		// allocating cluster resources based on workload volume, with
		// minimal impact to
		// the data processing latency of your pipelines. Enhanced
		// Autoscaling is available
		// for `updates` clusters only. The legacy autoscaling feature is
		// used for `maintenance`
		// clusters.
		mode?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.PipelineClusterAutoscaleMode"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.PipelineClusterAutoscaleMode": matchN(1, ["ENHANCED" | "LEGACY", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.PipelineLibrary": matchN(1, [close({
		// The path to a file that defines a pipeline and is stored in the
		// Databricks Repos.
		file?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.FileLibrary"

		// The unified field to include source codes.
		// Each entry can be a notebook path, a file path, or a folder
		// path that ends `/**`.
		// This field cannot be used together with `notebook` or `file`.
		glob?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.PathPattern"

		// URI of the jar to be installed. Currently only DBFS is
		// supported.
		jar?: #string

		// Specification of a maven library to be installed.
		maven?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.MavenLibrary"

		// The path to a notebook that defines a pipeline and is stored in
		// the Databricks workspace.
		notebook?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.NotebookLibrary"

		// URI of the whl to be installed.
		whl?: #string @deprecated()
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.PipelineTrigger": matchN(1, [close({
		cron?:   _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.CronTrigger"
		manual?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.ManualTrigger"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.PipelinesEnvironment": matchN(1, [close({
		// List of pip dependencies, as supported by the version of pip in
		// this environment.
		// Each dependency is a pip requirement file line
		// https://pip.pypa.io/en/stable/reference/requirements-file-format/
		// Allowed dependency could be <requirement specifier>, <archive
		// url/path>, <local project path>(WSFS or Volumes in
		// Databricks), <vcs project url>
		dependencies?: _#defs."/$defs/slice/string"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.PostgresCatalogConfig": matchN(1, [close({
		// Optional. The Postgres slot configuration to use for logical
		// replication
		slot_config?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.PostgresSlotConfig"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.PostgresSlotConfig": matchN(1, [close({
		// The name of the publication to use for the Postgres source
		publication_name?: #string

		// The name of the logical replication slot to use for the
		// Postgres source
		slot_name?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.ReportSpec": matchN(1, [close({
		// Required. Destination catalog to store table.
		destination_catalog!: #string

		// Required. Destination schema to store table.
		destination_schema!: #string

		// Required. Destination table name. The pipeline fails if a table
		// with that name already exists.
		destination_table?: #string

		// Required. Report URL in the source system.
		source_url!: #string

		// Configuration settings to control the ingestion of tables.
		// These settings override the table_configuration defined in the
		// IngestionPipelineDefinition object.
		table_configuration?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.TableSpecificConfig"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.RestartWindow": matchN(1, [close({
		// Days of week in which the restart is allowed to happen (within
		// a five-hour window starting at start_hour).
		// If not specified all days of the week will be used.
		days_of_week?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/pipelines.DayOfWeek"

		// An integer between 0 and 23 denoting the start hour for the
		// restart window in the 24-hour day.
		// Continuous pipeline restart is triggered only within a
		// five-hour window starting at this hour.
		start_hour!: #int

		// Time zone id of restart window. See
		// https://docs.databricks.com/sql/language-manual/sql-ref-syntax-aux-conf-mgmt-set-timezone.html
		// for details.
		// If not specified, UTC will be used.
		time_zone_id?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.RunAs": matchN(1, [close({
		// Application ID of an active service principal. Setting this
		// field requires the `servicePrincipal/user` role.
		service_principal_name?: #string

		// The email of an active workspace user. Users can only set this
		// field to their own email.
		user_name?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.SchemaSpec": matchN(1, [close({
		// Required. Destination catalog to store tables.
		destination_catalog!: #string

		// Required. Destination schema to store tables in. Tables with
		// the same name as the source tables are created in this
		// destination schema. The pipeline fails If a table with the
		// same name already exists.
		destination_schema!: #string

		// The source catalog name. Might be optional depending on the
		// type of source.
		source_catalog?: #string

		// Required. Schema name in the source database.
		source_schema!: #string

		// Configuration settings to control the ingestion of tables.
		// These settings are applied to all tables in this schema and
		// override the table_configuration defined in the
		// IngestionPipelineDefinition object.
		table_configuration?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.TableSpecificConfig"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.SourceCatalogConfig": matchN(1, [close({
		// Postgres-specific catalog-level configuration parameters
		postgres?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.PostgresCatalogConfig"

		// Source catalog name
		source_catalog?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.SourceConfig": matchN(1, [close({
		// Catalog-level source configuration parameters
		catalog?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.SourceCatalogConfig"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.TableSpec": matchN(1, [close({
		// Required. Destination catalog to store table.
		destination_catalog!: #string

		// Required. Destination schema to store table.
		destination_schema!: #string

		// Optional. Destination table name. The pipeline fails if a table
		// with that name already exists. If not set, the source table
		// name is used.
		destination_table?: #string

		// Source catalog name. Might be optional depending on the type of
		// source.
		source_catalog?: #string

		// Schema name in the source database. Might be optional depending
		// on the type of source.
		source_schema?: #string

		// Required. Table name in the source database.
		source_table!: #string

		// Configuration settings to control the ingestion of tables.
		// These settings override the table_configuration defined in the
		// IngestionPipelineDefinition object and the SchemaSpec.
		table_configuration?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.TableSpecificConfig"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.TableSpecificConfig": matchN(1, [close({
		// A list of column names to be excluded for the ingestion.
		// When not specified, include_columns fully controls what columns
		// to be ingested.
		// When specified, all other columns including future ones will be
		// automatically included for ingestion.
		// This field in mutually exclusive with `include_columns`.
		exclude_columns?: _#defs."/$defs/slice/string"

		// A list of column names to be included for the ingestion.
		// When not specified, all columns except ones in exclude_columns
		// will be included. Future
		// columns will be automatically included.
		// When specified, all other future columns will be automatically
		// excluded from ingestion.
		// This field in mutually exclusive with `exclude_columns`.
		include_columns?: _#defs."/$defs/slice/string"

		// The primary key of the table used to apply changes.
		primary_keys?: _#defs."/$defs/slice/string"

		// Configurations that are only applicable for query-based
		// ingestion connectors.
		query_based_connector_config?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.IngestionPipelineDefinitionTableSpecificConfigQueryBasedConnectorConfig"

		// If true, formula fields defined in the table are included in
		// the ingestion. This setting is only valid for the Salesforce
		// connector
		salesforce_include_formula_fields?: #bool

		// The SCD type to use to ingest the table.
		scd_type?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.TableSpecificConfigScdType"

		// The column names specifying the logical order of events in the
		// source data. Delta Live Tables uses this sequencing to handle
		// change events that arrive out of order.
		sequence_by?: _#defs."/$defs/slice/string"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.TableSpecificConfigScdType": matchN(1, ["SCD_TYPE_1" | "SCD_TYPE_2" | "APPEND_ONLY", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.Ai21LabsConfig": matchN(1, [close({
		// The Databricks secret key reference for an AI21 Labs API key.
		// If you
		// prefer to paste your API key directly, see
		// `ai21labs_api_key_plaintext`.
		// You must provide an API key using one of the following fields:
		// `ai21labs_api_key` or `ai21labs_api_key_plaintext`.
		ai21labs_api_key?: #string

		// An AI21 Labs API key provided as a plaintext string. If you
		// prefer to
		// reference your key using Databricks Secrets, see
		// `ai21labs_api_key`. You
		// must provide an API key using one of the following fields:
		// `ai21labs_api_key` or `ai21labs_api_key_plaintext`.
		ai21labs_api_key_plaintext?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.AiGatewayConfig": matchN(1, [close({
		// Configuration for traffic fallback which auto fallbacks to
		// other served entities if the request to a served
		// entity fails with certain error codes, to increase
		// availability.
		fallback_config?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.FallbackConfig"

		// Configuration for AI Guardrails to prevent unwanted data and
		// unsafe data in requests and responses.
		guardrails?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.AiGatewayGuardrails"

		// Configuration for payload logging using inference tables.
		// Use these tables to monitor and audit data being sent to and
		// received from model APIs and to improve model quality.
		inference_table_config?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.AiGatewayInferenceTableConfig"

		// Configuration for rate limits which can be set to limit
		// endpoint traffic.
		rate_limits?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/serving.AiGatewayRateLimit"

		// Configuration to enable usage tracking using system tables.
		// These tables allow you to monitor operational usage on
		// endpoints and their associated costs.
		usage_tracking_config?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.AiGatewayUsageTrackingConfig"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.AiGatewayGuardrailParameters": matchN(1, [close({
		// List of invalid keywords.
		// AI guardrail uses keyword or string matching to decide if the
		// keyword exists in the request or response content.
		invalid_keywords?: _#defs."/$defs/slice/string" @deprecated()

		// Configuration for guardrail PII filter.
		pii?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.AiGatewayGuardrailPiiBehavior"

		// Indicates whether the safety filter is enabled.
		safety?: #bool

		// The list of allowed topics.
		// Given a chat request, this guardrail flags the request if its
		// topic is not in the allowed topics.
		valid_topics?: _#defs."/$defs/slice/string" @deprecated()
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.AiGatewayGuardrailPiiBehavior": matchN(1, [close({
		// Configuration for input guardrail filters.
		behavior?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.AiGatewayGuardrailPiiBehaviorBehavior"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.AiGatewayGuardrailPiiBehaviorBehavior": matchN(1, ["NONE" | "BLOCK" | "MASK", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.AiGatewayGuardrails": matchN(1, [close({
		// Configuration for input guardrail filters.
		input?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.AiGatewayGuardrailParameters"

		// Configuration for output guardrail filters.
		output?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.AiGatewayGuardrailParameters"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.AiGatewayInferenceTableConfig": matchN(1, [close({
		// The name of the catalog in Unity Catalog. Required when
		// enabling inference tables.
		// NOTE: On update, you have to disable inference table first in
		// order to change the catalog name.
		catalog_name?: #string

		// Indicates whether the inference table is enabled.
		enabled?: #bool

		// The name of the schema in Unity Catalog. Required when enabling
		// inference tables.
		// NOTE: On update, you have to disable inference table first in
		// order to change the schema name.
		schema_name?: #string

		// The prefix of the table in Unity Catalog.
		// NOTE: On update, you have to disable inference table first in
		// order to change the prefix name.
		table_name_prefix?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.AiGatewayRateLimit": matchN(1, [close({
		// Used to specify how many calls are allowed for a key within the
		// renewal_period.
		calls?: #int64

		// Key field for a rate limit. Currently, 'user', 'user_group,
		// 'service_principal', and 'endpoint' are supported,
		// with 'endpoint' being the default if not specified.
		key?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.AiGatewayRateLimitKey"

		// Principal field for a user, user group, or service principal to
		// apply rate limiting to. Accepts a user email, group name, or
		// service principal application ID.
		principal?: #string

		// Renewal period field for a rate limit. Currently, only 'minute'
		// is supported.
		renewal_period!: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.AiGatewayRateLimitRenewalPeriod"

		// Used to specify how many tokens are allowed for a key within
		// the renewal_period.
		tokens?: #int64
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.AiGatewayRateLimitKey": matchN(1, ["user" | "endpoint" | "user_group" | "service_principal", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.AiGatewayRateLimitRenewalPeriod": matchN(1, ["minute", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.AiGatewayUsageTrackingConfig": matchN(1, [close({
		// Whether to enable usage tracking.
		enabled?: #bool
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.AmazonBedrockConfig": matchN(1, [close({
		// The Databricks secret key reference for an AWS access key ID
		// with
		// permissions to interact with Bedrock services. If you prefer to
		// paste
		// your API key directly, see `aws_access_key_id_plaintext`. You
		// must provide an API
		// key using one of the following fields: `aws_access_key_id` or
		// `aws_access_key_id_plaintext`.
		aws_access_key_id?: #string

		// An AWS access key ID with permissions to interact with Bedrock
		// services
		// provided as a plaintext string. If you prefer to reference your
		// key using
		// Databricks Secrets, see `aws_access_key_id`. You must provide
		// an API key
		// using one of the following fields: `aws_access_key_id` or
		// `aws_access_key_id_plaintext`.
		aws_access_key_id_plaintext?: #string

		// The AWS region to use. Bedrock has to be enabled there.
		aws_region!: #string

		// The Databricks secret key reference for an AWS secret access
		// key paired
		// with the access key ID, with permissions to interact with
		// Bedrock
		// services. If you prefer to paste your API key directly, see
		// `aws_secret_access_key_plaintext`. You must provide an API key
		// using one
		// of the following fields: `aws_secret_access_key` or
		// `aws_secret_access_key_plaintext`.
		aws_secret_access_key?: #string

		// An AWS secret access key paired with the access key ID, with
		// permissions
		// to interact with Bedrock services provided as a plaintext
		// string. If you
		// prefer to reference your key using Databricks Secrets, see
		// `aws_secret_access_key`. You must provide an API key using one
		// of the
		// following fields: `aws_secret_access_key` or
		// `aws_secret_access_key_plaintext`.
		aws_secret_access_key_plaintext?: #string

		// The underlying provider in Amazon Bedrock. Supported values
		// (case
		// insensitive) include: Anthropic, Cohere, AI21Labs, Amazon.
		bedrock_provider!: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.AmazonBedrockConfigBedrockProvider"

		// ARN of the instance profile that the external model will use to
		// access AWS resources.
		// You must authenticate using an instance profile or access keys.
		// If you prefer to authenticate using access keys, see
		// `aws_access_key_id`,
		// `aws_access_key_id_plaintext`, `aws_secret_access_key` and
		// `aws_secret_access_key_plaintext`.
		instance_profile_arn?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.AmazonBedrockConfigBedrockProvider": matchN(1, ["anthropic" | "cohere" | "ai21labs" | "amazon", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.AnthropicConfig": matchN(1, [close({
		// The Databricks secret key reference for an Anthropic API key.
		// If you
		// prefer to paste your API key directly, see
		// `anthropic_api_key_plaintext`.
		// You must provide an API key using one of the following fields:
		// `anthropic_api_key` or `anthropic_api_key_plaintext`.
		anthropic_api_key?: #string

		// The Anthropic API key provided as a plaintext string. If you
		// prefer to
		// reference your key using Databricks Secrets, see
		// `anthropic_api_key`. You
		// must provide an API key using one of the following fields:
		// `anthropic_api_key` or `anthropic_api_key_plaintext`.
		anthropic_api_key_plaintext?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.ApiKeyAuth": matchN(1, [close({
		// The name of the API key parameter used for authentication.
		key!: #string

		// The Databricks secret key reference for an API Key.
		// If you prefer to paste your token directly, see
		// `value_plaintext`.
		value?: #string

		// The API Key provided as a plaintext string. If you prefer to
		// reference your
		// token using Databricks Secrets, see `value`.
		value_plaintext?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.AutoCaptureConfigInput": matchN(1, [close({
		// The name of the catalog in Unity Catalog. NOTE: On update, you
		// cannot change the catalog name if the inference table is
		// already enabled.
		catalog_name?: #string

		// Indicates whether the inference table is enabled.
		enabled?: #bool

		// The name of the schema in Unity Catalog. NOTE: On update, you
		// cannot change the schema name if the inference table is
		// already enabled.
		schema_name?: #string

		// The prefix of the table in Unity Catalog. NOTE: On update, you
		// cannot change the prefix name if the inference table is
		// already enabled.
		table_name_prefix?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.BearerTokenAuth": matchN(1, [close({
		// The Databricks secret key reference for a token.
		// If you prefer to paste your token directly, see
		// `token_plaintext`.
		token?: #string

		// The token provided as a plaintext string. If you prefer to
		// reference your
		// token using Databricks Secrets, see `token`.
		token_plaintext?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.CohereConfig": matchN(1, [close({
		// This is an optional field to provide a customized base URL for
		// the Cohere
		// API. If left unspecified, the standard Cohere base URL is used.
		cohere_api_base?: #string

		// The Databricks secret key reference for a Cohere API key. If
		// you prefer
		// to paste your API key directly, see `cohere_api_key_plaintext`.
		// You must
		// provide an API key using one of the following fields:
		// `cohere_api_key` or
		// `cohere_api_key_plaintext`.
		cohere_api_key?: #string

		// The Cohere API key provided as a plaintext string. If you
		// prefer to
		// reference your key using Databricks Secrets, see
		// `cohere_api_key`. You
		// must provide an API key using one of the following fields:
		// `cohere_api_key` or `cohere_api_key_plaintext`.
		cohere_api_key_plaintext?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.CustomProviderConfig": matchN(1, [close({
		// This is a field to provide API key authentication for the
		// custom provider API.
		// You can only specify one authentication method.
		api_key_auth?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.ApiKeyAuth"

		// This is a field to provide bearer token authentication for the
		// custom provider API.
		// You can only specify one authentication method.
		bearer_token_auth?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.BearerTokenAuth"

		// This is a field to provide the URL of the custom provider API.
		custom_provider_url!: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.DatabricksModelServingConfig": matchN(1, [close({
		// The Databricks secret key reference for a Databricks API token
		// that
		// corresponds to a user or service principal with Can Query
		// access to the
		// model serving endpoint pointed to by this external model. If
		// you prefer
		// to paste your API key directly, see
		// `databricks_api_token_plaintext`. You
		// must provide an API key using one of the following fields:
		// `databricks_api_token` or `databricks_api_token_plaintext`.
		databricks_api_token?: #string

		// The Databricks API token that corresponds to a user or service
		// principal
		// with Can Query access to the model serving endpoint pointed to
		// by this
		// external model provided as a plaintext string. If you prefer to
		// reference
		// your key using Databricks Secrets, see `databricks_api_token`.
		// You must
		// provide an API key using one of the following fields:
		// `databricks_api_token` or `databricks_api_token_plaintext`.
		databricks_api_token_plaintext?: #string

		// The URL of the Databricks workspace containing the model
		// serving endpoint
		// pointed to by this external model.
		databricks_workspace_url!: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.EmailNotifications": matchN(1, [close({
		// A list of email addresses to be notified when an endpoint fails
		// to update its configuration or state.
		on_update_failure?: _#defs."/$defs/slice/string"

		// A list of email addresses to be notified when an endpoint
		// successfully updates its configuration or state.
		on_update_success?: _#defs."/$defs/slice/string"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.EndpointCoreConfigInput": matchN(1, [close({
		// Configuration for Inference Tables which automatically logs
		// requests and responses to Unity Catalog.
		// Note: this field is deprecated for creating new provisioned
		// throughput endpoints,
		// or updating existing provisioned throughput endpoints that
		// never have inference table configured;
		// in these cases please use AI Gateway to manage inference
		// tables.
		auto_capture_config?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.AutoCaptureConfigInput"

		// The list of served entities under the serving endpoint config.
		served_entities?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/serving.ServedEntityInput"

		// (Deprecated, use served_entities instead) The list of served
		// models under the serving endpoint config.
		served_models?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/serving.ServedModelInput"

		// The traffic configuration associated with the serving endpoint
		// config.
		traffic_config?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.TrafficConfig"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.EndpointTag": matchN(1, [close({
		// Key field for a serving endpoint tag.
		key!: #string

		// Optional value field for a serving endpoint tag.
		value?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.ExternalModel": matchN(1, [close({
		// AI21Labs Config. Only required if the provider is 'ai21labs'.
		ai21labs_config?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.Ai21LabsConfig"

		// Amazon Bedrock Config. Only required if the provider is
		// 'amazon-bedrock'.
		amazon_bedrock_config?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.AmazonBedrockConfig"

		// Anthropic Config. Only required if the provider is 'anthropic'.
		anthropic_config?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.AnthropicConfig"

		// Cohere Config. Only required if the provider is 'cohere'.
		cohere_config?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.CohereConfig"

		// Custom Provider Config. Only required if the provider is
		// 'custom'.
		custom_provider_config?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.CustomProviderConfig"

		// Databricks Model Serving Config. Only required if the provider
		// is 'databricks-model-serving'.
		databricks_model_serving_config?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.DatabricksModelServingConfig"

		// Google Cloud Vertex AI Config. Only required if the provider is
		// 'google-cloud-vertex-ai'.
		google_cloud_vertex_ai_config?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.GoogleCloudVertexAiConfig"

		// The name of the external model.
		name!: #string

		// OpenAI Config. Only required if the provider is 'openai'.
		openai_config?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.OpenAiConfig"

		// PaLM Config. Only required if the provider is 'palm'.
		palm_config?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.PaLmConfig"

		// The name of the provider for the external model. Currently, the
		// supported providers are 'ai21labs', 'anthropic',
		// 'amazon-bedrock', 'cohere', 'databricks-model-serving',
		// 'google-cloud-vertex-ai', 'openai', 'palm', and 'custom'.
		provider!: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.ExternalModelProvider"

		// The task type of the external model.
		task!: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.ExternalModelProvider": matchN(1, ["ai21labs" | "anthropic" | "amazon-bedrock" | "cohere" | "databricks-model-serving" | "google-cloud-vertex-ai" | "openai" | "palm" | "custom", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.FallbackConfig": matchN(1, [close({
		// Whether to enable traffic fallback. When a served entity in the
		// serving endpoint returns specific error
		// codes (e.g. 500), the request will automatically be round-robin
		// attempted with other served entities in the same
		// endpoint, following the order of served entity list, until a
		// successful response is returned.
		// If all attempts fail, return the last response with the error
		// code.
		enabled!: #bool
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.GoogleCloudVertexAiConfig": matchN(1, [close({
		// The Databricks secret key reference for a private key for the
		// service
		// account which has access to the Google Cloud Vertex AI Service.
		// See [Best
		// practices for managing service account keys]. If you prefer to
		// paste your
		// API key directly, see `private_key_plaintext`. You must provide
		// an API
		// key using one of the following fields: `private_key` or
		// `private_key_plaintext`
		//
		// [Best practices for managing service account keys]:
		// https://cloud.google.com/iam/docs/best-practices-for-managing-service-account-keys
		private_key?: #string

		// The private key for the service account which has access to the
		// Google
		// Cloud Vertex AI Service provided as a plaintext secret. See
		// [Best
		// practices for managing service account keys]. If you prefer to
		// reference
		// your key using Databricks Secrets, see `private_key`. You must
		// provide an
		// API key using one of the following fields: `private_key` or
		// `private_key_plaintext`.
		//
		// [Best practices for managing service account keys]:
		// https://cloud.google.com/iam/docs/best-practices-for-managing-service-account-keys
		private_key_plaintext?: #string

		// This is the Google Cloud project id that the service account is
		// associated with.
		project_id!: #string

		// This is the region for the Google Cloud Vertex AI Service. See
		// [supported
		// regions] for more details. Some models are only available in
		// specific
		// regions.
		//
		// [supported regions]:
		// https://cloud.google.com/vertex-ai/docs/general/locations
		region!: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.OpenAiConfig": matchN(1, [close({
		// This field is only required for Azure AD OpenAI and is the
		// Microsoft
		// Entra Client ID.
		microsoft_entra_client_id?: #string

		// The Databricks secret key reference for a client secret used
		// for
		// Microsoft Entra ID authentication. If you prefer to paste your
		// client
		// secret directly, see `microsoft_entra_client_secret_plaintext`.
		// You must
		// provide an API key using one of the following fields:
		// `microsoft_entra_client_secret` or
		// `microsoft_entra_client_secret_plaintext`.
		microsoft_entra_client_secret?: #string

		// The client secret used for Microsoft Entra ID authentication
		// provided as
		// a plaintext string. If you prefer to reference your key using
		// Databricks
		// Secrets, see `microsoft_entra_client_secret`. You must provide
		// an API key
		// using one of the following fields:
		// `microsoft_entra_client_secret` or
		// `microsoft_entra_client_secret_plaintext`.
		microsoft_entra_client_secret_plaintext?: #string

		// This field is only required for Azure AD OpenAI and is the
		// Microsoft
		// Entra Tenant ID.
		microsoft_entra_tenant_id?: #string

		// This is a field to provide a customized base URl for the OpenAI
		// API. For
		// Azure OpenAI, this field is required, and is the base URL for
		// the Azure
		// OpenAI API service provided by Azure. For other OpenAI API
		// types, this
		// field is optional, and if left unspecified, the standard OpenAI
		// base URL
		// is used.
		openai_api_base?: #string

		// The Databricks secret key reference for an OpenAI API key using
		// the
		// OpenAI or Azure service. If you prefer to paste your API key
		// directly,
		// see `openai_api_key_plaintext`. You must provide an API key
		// using one of
		// the following fields: `openai_api_key` or
		// `openai_api_key_plaintext`.
		openai_api_key?: #string

		// The OpenAI API key using the OpenAI or Azure service provided
		// as a
		// plaintext string. If you prefer to reference your key using
		// Databricks
		// Secrets, see `openai_api_key`. You must provide an API key
		// using one of
		// the following fields: `openai_api_key` or
		// `openai_api_key_plaintext`.
		openai_api_key_plaintext?: #string

		// This is an optional field to specify the type of OpenAI API to
		// use. For
		// Azure OpenAI, this field is required, and adjust this parameter
		// to
		// represent the preferred security access validation protocol.
		// For access
		// token validation, use azure. For authentication using Azure
		// Active
		// Directory (Azure AD) use, azuread.
		openai_api_type?: #string

		// This is an optional field to specify the OpenAI API version.
		// For Azure
		// OpenAI, this field is required, and is the version of the Azure
		// OpenAI
		// service to utilize, specified by a date.
		openai_api_version?: #string

		// This field is only required for Azure OpenAI and is the name of
		// the
		// deployment resource for the Azure OpenAI service.
		openai_deployment_name?: #string

		// This is an optional field to specify the organization in OpenAI
		// or Azure
		// OpenAI.
		openai_organization?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.PaLmConfig": matchN(1, [close({
		// The Databricks secret key reference for a PaLM API key. If you
		// prefer to
		// paste your API key directly, see `palm_api_key_plaintext`. You
		// must
		// provide an API key using one of the following fields:
		// `palm_api_key` or
		// `palm_api_key_plaintext`.
		palm_api_key?: #string

		// The PaLM API key provided as a plaintext string. If you prefer
		// to
		// reference your key using Databricks Secrets, see
		// `palm_api_key`. You must
		// provide an API key using one of the following fields:
		// `palm_api_key` or
		// `palm_api_key_plaintext`.
		palm_api_key_plaintext?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.RateLimit": matchN(1, [close({
		// Used to specify how many calls are allowed for a key within the
		// renewal_period.
		calls!: #int64

		// Key field for a serving endpoint rate limit. Currently, only
		// 'user' and 'endpoint' are supported, with 'endpoint' being the
		// default if not specified.
		key?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.RateLimitKey"

		// Renewal period field for a serving endpoint rate limit.
		// Currently, only 'minute' is supported.
		renewal_period!: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.RateLimitRenewalPeriod"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.RateLimitKey": matchN(1, ["user" | "endpoint", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.RateLimitRenewalPeriod": matchN(1, ["minute", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.Route": matchN(1, [close({
		served_entity_name?: #string

		// The name of the served model this route configures traffic for.
		served_model_name?: #string

		// The percentage of endpoint traffic to send to this route. It
		// must be an integer between 0 and 100 inclusive.
		traffic_percentage!: #int
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.ServedEntityInput": matchN(1, [close({
		// The name of the entity to be served. The entity may be a model
		// in the Databricks Model Registry, a model in the Unity Catalog
		// (UC), or a function of type FEATURE_SPEC in the UC. If it is a
		// UC object, the full name of the object should be given in the
		// form of **catalog_name.schema_name.model_name**.
		entity_name?:    #string
		entity_version?: #string

		// An object containing a set of optional, user-specified
		// environment variable key-value pairs used for serving this
		// entity. Note: this is an experimental feature and subject to
		// change. Example entity environment variables that refer to
		// Databricks secrets: `{"OPENAI_API_KEY":
		// "{{secrets/my_scope/my_key}}", "DATABRICKS_TOKEN":
		// "{{secrets/my_scope2/my_key2}}"}`
		environment_vars?: _#defs."/$defs/map/string"

		// The external model to be served. NOTE: Only one of
		// external_model and (entity_name, entity_version,
		// workload_size, workload_type, and scale_to_zero_enabled) can
		// be specified with the latter set being used for custom model
		// serving for a Databricks registered model. For an existing
		// endpoint with external_model, it cannot be updated to an
		// endpoint without external_model. If the endpoint is created
		// without external_model, users cannot update it to add
		// external_model later. The task type of all external models
		// within an endpoint must be the same.
		external_model?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.ExternalModel"

		// ARN of the instance profile that the served entity uses to
		// access AWS resources.
		instance_profile_arn?: #string

		// The maximum provisioned concurrency that the endpoint can scale
		// up to. Do not use if workload_size is specified.
		max_provisioned_concurrency?: #int

		// The maximum tokens per second that the endpoint can scale up
		// to.
		max_provisioned_throughput?: #int

		// The minimum provisioned concurrency that the endpoint can scale
		// down to. Do not use if workload_size is specified.
		min_provisioned_concurrency?: #int

		// The minimum tokens per second that the endpoint can scale down
		// to.
		min_provisioned_throughput?: #int

		// The name of a served entity. It must be unique across an
		// endpoint. A served entity name can consist of alphanumeric
		// characters, dashes, and underscores. If not specified for an
		// external model, this field defaults to external_model.name,
		// with '.' and ':' replaced with '-', and if not specified for
		// other entities, it defaults to entity_name-entity_version.
		name?: #string

		// The number of model units provisioned.
		provisioned_model_units?: #int64

		// Whether the compute resources for the served entity should
		// scale down to zero.
		scale_to_zero_enabled?: #bool

		// The workload size of the served entity. The workload size
		// corresponds to a range of provisioned concurrency that the
		// compute autoscales between. A single unit of provisioned
		// concurrency can process one request at a time. Valid workload
		// sizes are "Small" (4 - 4 provisioned concurrency), "Medium" (8
		// - 16 provisioned concurrency), and "Large" (16 - 64
		// provisioned concurrency). Additional custom workload sizes can
		// also be used when available in the workspace. If scale-to-zero
		// is enabled, the lower bound of the provisioned concurrency for
		// each workload size is 0. Do not use if
		// min_provisioned_concurrency and max_provisioned_concurrency
		// are specified.
		workload_size?: #string

		// The workload type of the served entity. The workload type
		// selects which type of compute to use in the endpoint. The
		// default value for this parameter is "CPU". For deep learning
		// workloads, GPU acceleration is available by selecting workload
		// types like GPU_SMALL and others. See the available [GPU
		// types](https://docs.databricks.com/en/machine-learning/model-serving/create-manage-serving-endpoints.html#gpu-workload-types).
		workload_type?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.ServingModelWorkloadType"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.ServedModelInput": matchN(1, [close({
		// An object containing a set of optional, user-specified
		// environment variable key-value pairs used for serving this
		// entity. Note: this is an experimental feature and subject to
		// change. Example entity environment variables that refer to
		// Databricks secrets: `{"OPENAI_API_KEY":
		// "{{secrets/my_scope/my_key}}", "DATABRICKS_TOKEN":
		// "{{secrets/my_scope2/my_key2}}"}`
		environment_vars?: _#defs."/$defs/map/string"

		// ARN of the instance profile that the served entity uses to
		// access AWS resources.
		instance_profile_arn?: #string

		// The maximum provisioned concurrency that the endpoint can scale
		// up to. Do not use if workload_size is specified.
		max_provisioned_concurrency?: #int

		// The maximum tokens per second that the endpoint can scale up
		// to.
		max_provisioned_throughput?: #int

		// The minimum provisioned concurrency that the endpoint can scale
		// down to. Do not use if workload_size is specified.
		min_provisioned_concurrency?: #int

		// The minimum tokens per second that the endpoint can scale down
		// to.
		min_provisioned_throughput?: #int
		model_name!:                 #string
		model_version!:              #string

		// The name of a served entity. It must be unique across an
		// endpoint. A served entity name can consist of alphanumeric
		// characters, dashes, and underscores. If not specified for an
		// external model, this field defaults to external_model.name,
		// with '.' and ':' replaced with '-', and if not specified for
		// other entities, it defaults to entity_name-entity_version.
		name?: #string

		// The number of model units provisioned.
		provisioned_model_units?: #int64

		// Whether the compute resources for the served entity should
		// scale down to zero.
		scale_to_zero_enabled!: #bool

		// The workload size of the served entity. The workload size
		// corresponds to a range of provisioned concurrency that the
		// compute autoscales between. A single unit of provisioned
		// concurrency can process one request at a time. Valid workload
		// sizes are "Small" (4 - 4 provisioned concurrency), "Medium" (8
		// - 16 provisioned concurrency), and "Large" (16 - 64
		// provisioned concurrency). Additional custom workload sizes can
		// also be used when available in the workspace. If scale-to-zero
		// is enabled, the lower bound of the provisioned concurrency for
		// each workload size is 0. Do not use if
		// min_provisioned_concurrency and max_provisioned_concurrency
		// are specified.
		workload_size?: #string

		// The workload type of the served entity. The workload type
		// selects which type of compute to use in the endpoint. The
		// default value for this parameter is "CPU". For deep learning
		// workloads, GPU acceleration is available by selecting workload
		// types like GPU_SMALL and others. See the available [GPU
		// types](https://docs.databricks.com/en/machine-learning/model-serving/create-manage-serving-endpoints.html#gpu-workload-types).
		workload_type?: _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.ServedModelInputWorkloadType"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.ServedModelInputWorkloadType": matchN(1, ["CPU" | "GPU_MEDIUM" | "GPU_SMALL" | "GPU_LARGE" | "MULTIGPU_MEDIUM", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.ServingModelWorkloadType": matchN(1, ["CPU" | "GPU_MEDIUM" | "GPU_SMALL" | "GPU_LARGE" | "MULTIGPU_MEDIUM", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/serving.TrafficConfig": matchN(1, [close({
		// The list of routes that define traffic to each served entity.
		routes?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/serving.Route"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/sql.Channel": matchN(1, [close({
		dbsql_version?: #string
		name?:          _#defs."/$defs/github.com/databricks/databricks-sdk-go/service/sql.ChannelName"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/sql.ChannelName": matchN(1, ["CHANNEL_NAME_PREVIEW" | "CHANNEL_NAME_CURRENT" | "CHANNEL_NAME_PREVIOUS" | "CHANNEL_NAME_CUSTOM", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/sql.CreateWarehouseRequestWarehouseType": matchN(1, ["TYPE_UNSPECIFIED" | "CLASSIC" | "PRO", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/sql.EndpointTagPair": matchN(1, [close({
		key?:   #string
		value?: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/sql.EndpointTags": matchN(1, [close({
		custom_tags?: _#defs."/$defs/slice/github.com/databricks/databricks-sdk-go/service/sql.EndpointTagPair"
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/sql.SpotInstancePolicy": matchN(1, ["POLICY_UNSPECIFIED" | "COST_OPTIMIZED" | "RELIABILITY_OPTIMIZED", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/workspace.AzureKeyVaultSecretScopeMetadata": matchN(1, [close({
		// The DNS of the KeyVault
		dns_name!: #string

		// The resource id of the azure KeyVault that user wants to
		// associate the scope with.
		resource_id!: #string
	}), =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/github.com/databricks/databricks-sdk-go/service/workspace.ScopeBackendType": matchN(1, ["DATABRICKS" | "AZURE_KEYVAULT", =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/map/github.com/databricks/cli/bundle/config.Artifact": matchN(1, [{
		[string]: _#defs."/$defs/github.com/databricks/cli/bundle/config.Artifact"
	}, =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/map/github.com/databricks/cli/bundle/config.Command": matchN(1, [{
		[string]: _#defs."/$defs/github.com/databricks/cli/bundle/config.Command"
	}, =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/map/github.com/databricks/cli/bundle/config.Script": matchN(1, [{
		[string]: _#defs."/$defs/github.com/databricks/cli/bundle/config.Script"
	}, =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/map/github.com/databricks/cli/bundle/config.Target": matchN(1, [{
		[string]: _#defs."/$defs/github.com/databricks/cli/bundle/config.Target"
	}, =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/map/github.com/databricks/cli/bundle/config/resources.App": matchN(1, [{
		[string]: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.App"
	}, =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/map/github.com/databricks/cli/bundle/config/resources.Cluster": matchN(1, [{
		[string]: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.Cluster"
	}, =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/map/github.com/databricks/cli/bundle/config/resources.Dashboard": matchN(1, [{
		[string]: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.Dashboard"
	}, =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/map/github.com/databricks/cli/bundle/config/resources.DatabaseCatalog": matchN(1, [{
		[string]: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.DatabaseCatalog"
	}, =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/map/github.com/databricks/cli/bundle/config/resources.DatabaseInstance": matchN(1, [{
		[string]: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.DatabaseInstance"
	}, =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/map/github.com/databricks/cli/bundle/config/resources.Job": matchN(1, [{
		[string]: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.Job"
	}, =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/map/github.com/databricks/cli/bundle/config/resources.MlflowExperiment": matchN(1, [{
		[string]: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.MlflowExperiment"
	}, =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/map/github.com/databricks/cli/bundle/config/resources.MlflowModel": matchN(1, [{
		[string]: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.MlflowModel"
	}, =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/map/github.com/databricks/cli/bundle/config/resources.ModelServingEndpoint": matchN(1, [{
		[string]: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.ModelServingEndpoint"
	}, =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/map/github.com/databricks/cli/bundle/config/resources.Pipeline": matchN(1, [{
		[string]: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.Pipeline"
	}, =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/map/github.com/databricks/cli/bundle/config/resources.QualityMonitor": matchN(1, [{
		[string]: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.QualityMonitor"
	}, =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/map/github.com/databricks/cli/bundle/config/resources.RegisteredModel": matchN(1, [{
		[string]: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.RegisteredModel"
	}, =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/map/github.com/databricks/cli/bundle/config/resources.Schema": matchN(1, [{
		[string]: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.Schema"
	}, =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/map/github.com/databricks/cli/bundle/config/resources.SecretScope": matchN(1, [{
		[string]: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.SecretScope"
	}, =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/map/github.com/databricks/cli/bundle/config/resources.SqlWarehouse": matchN(1, [{
		[string]: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.SqlWarehouse"
	}, =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/map/github.com/databricks/cli/bundle/config/resources.SyncedDatabaseTable": matchN(1, [{
		[string]: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.SyncedDatabaseTable"
	}, =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/map/github.com/databricks/cli/bundle/config/resources.Volume": matchN(1, [{
		[string]: _#defs."/$defs/github.com/databricks/cli/bundle/config/resources.Volume"
	}, =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/map/github.com/databricks/cli/bundle/config/variable.TargetVariable": matchN(1, [{
		[string]: _#defs."/$defs/github.com/databricks/cli/bundle/config/variable.TargetVariable"
	}, =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/map/github.com/databricks/cli/bundle/config/variable.Variable": matchN(1, [{
		[string]: _#defs."/$defs/github.com/databricks/cli/bundle/config/variable.Variable"
	}, =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/map/interface": matchN(1, [{
		[string]: #interface
	}, =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/map/string": matchN(1, [{
		[string]: #string
	}, =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/cli/bundle/config.ArtifactFile": matchN(1, [[..._#defs."/$defs/github.com/databricks/cli/bundle/config.ArtifactFile"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/cli/bundle/config/resources.AppPermission": matchN(1, [[..._#defs."/$defs/github.com/databricks/cli/bundle/config/resources.AppPermission"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/cli/bundle/config/resources.ClusterPermission": matchN(1, [[..._#defs."/$defs/github.com/databricks/cli/bundle/config/resources.ClusterPermission"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/cli/bundle/config/resources.DashboardPermission": matchN(1, [[..._#defs."/$defs/github.com/databricks/cli/bundle/config/resources.DashboardPermission"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/cli/bundle/config/resources.DatabaseInstancePermission": matchN(1, [[..._#defs."/$defs/github.com/databricks/cli/bundle/config/resources.DatabaseInstancePermission"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/cli/bundle/config/resources.Grant": matchN(1, [[..._#defs."/$defs/github.com/databricks/cli/bundle/config/resources.Grant"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/cli/bundle/config/resources.JobPermission": matchN(1, [[..._#defs."/$defs/github.com/databricks/cli/bundle/config/resources.JobPermission"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/cli/bundle/config/resources.MlflowExperimentPermission": matchN(1, [[..._#defs."/$defs/github.com/databricks/cli/bundle/config/resources.MlflowExperimentPermission"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/cli/bundle/config/resources.MlflowModelPermission": matchN(1, [[..._#defs."/$defs/github.com/databricks/cli/bundle/config/resources.MlflowModelPermission"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/cli/bundle/config/resources.ModelServingEndpointPermission": matchN(1, [[..._#defs."/$defs/github.com/databricks/cli/bundle/config/resources.ModelServingEndpointPermission"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/cli/bundle/config/resources.Permission": matchN(1, [[..._#defs."/$defs/github.com/databricks/cli/bundle/config/resources.Permission"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/cli/bundle/config/resources.PipelinePermission": matchN(1, [[..._#defs."/$defs/github.com/databricks/cli/bundle/config/resources.PipelinePermission"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/cli/bundle/config/resources.SchemaGrant": matchN(1, [[..._#defs."/$defs/github.com/databricks/cli/bundle/config/resources.SchemaGrant"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/cli/bundle/config/resources.SchemaGrantPrivilege": matchN(1, [[..._#defs."/$defs/github.com/databricks/cli/bundle/config/resources.SchemaGrantPrivilege"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/cli/bundle/config/resources.SecretScopePermission": matchN(1, [[..._#defs."/$defs/github.com/databricks/cli/bundle/config/resources.SecretScopePermission"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/cli/bundle/config/resources.SqlWarehousePermission": matchN(1, [[..._#defs."/$defs/github.com/databricks/cli/bundle/config/resources.SqlWarehousePermission"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/cli/bundle/config/resources.VolumeGrant": matchN(1, [[..._#defs."/$defs/github.com/databricks/cli/bundle/config/resources.VolumeGrant"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/cli/bundle/config/resources.VolumeGrantPrivilege": matchN(1, [[..._#defs."/$defs/github.com/databricks/cli/bundle/config/resources.VolumeGrantPrivilege"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/apps.AppResource": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/apps.AppResource"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/catalog.MonitorMetric": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/catalog.MonitorMetric"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/compute.InitScriptInfo": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.InitScriptInfo"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/compute.Library": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/compute.Library"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/database.DatabaseInstanceRef": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/database.DatabaseInstanceRef"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/jobs.JobCluster": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.JobCluster"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/jobs.JobEnvironment": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.JobEnvironment"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/jobs.JobParameterDefinition": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.JobParameterDefinition"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/jobs.JobsHealthRule": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.JobsHealthRule"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/jobs.PowerBiTable": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.PowerBiTable"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/jobs.SqlTaskSubscription": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.SqlTaskSubscription"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/jobs.SubscriptionSubscriber": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.SubscriptionSubscriber"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/jobs.Task": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.Task"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/jobs.TaskDependency": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.TaskDependency"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/jobs.Webhook": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/jobs.Webhook"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/ml.ExperimentTag": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/ml.ExperimentTag"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/ml.ModelTag": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/ml.ModelTag"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/pipelines.DayOfWeek": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.DayOfWeek"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/pipelines.IngestionConfig": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.IngestionConfig"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/pipelines.Notifications": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.Notifications"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/pipelines.PipelineCluster": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.PipelineCluster"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/pipelines.PipelineLibrary": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.PipelineLibrary"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/pipelines.SourceConfig": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/pipelines.SourceConfig"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/serving.AiGatewayRateLimit": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.AiGatewayRateLimit"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/serving.EndpointTag": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.EndpointTag"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/serving.RateLimit": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.RateLimit"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/serving.Route": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.Route"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/serving.ServedEntityInput": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.ServedEntityInput"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/serving.ServedModelInput": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/serving.ServedModelInput"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/github.com/databricks/databricks-sdk-go/service/sql.EndpointTagPair": matchN(1, [[..._#defs."/$defs/github.com/databricks/databricks-sdk-go/service/sql.EndpointTagPair"], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])

	_#defs: "/$defs/slice/string": matchN(1, [[...#string], =~"\\$\\{(var(\\.[a-zA-Z]+([-_]?[a-zA-Z0-9]+)*(\\[[0-9]+\\])*)+)\\}"])
}

// Zuul Config Schema
package mypackage

#Zuul: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/zuul.json")
	[...matchN(>=1, [#JobEntry, #ProjectEntry, #ProjectTemplateEntry, #SecretEntry])]

	// JobDependencyModel
	#JobDependencyModel: close({
		// Name
		name!: string

		// Soft
		soft?: bool
	})

	// JobEntry
	#JobEntry: close({
		job!: #JobModel
	})

	// JobModel
	#JobModel: close({
		// Abstract
		abstract?: bool

		// Allowed-Projects
		"allowed-projects"?: string

		// Ansible-Version
		"ansible-version"?: matchN(>=1, [number, "2.7" | "2.8" | "2.9" | "2.10" | "2.11"])

		// Attempts
		attempts?: int

		// Branches
		branches?: string

		// Description
		description?: string

		// Files
		dependencies?: matchN(>=1, [[...string], [...#JobDependencyModel]])

		// Failure-Url
		"failure-url"?: string

		// Files
		files?: matchN(>=1, [string, [...string]])

		// Final
		final?: bool

		// Host-Vars
		"host-vars"?: [string]: {
			...
		}

		// Irrelevant-Files
		"irrelevant-files"?: matchN(>=1, [string, [...string]])

		// Name
		name!: string

		// Nodeset
		nodeset?: _

		// Override-Checkout
		"override-checkout"?: string

		// Parent
		parent?: string

		// Post-Run
		"post-run"?: matchN(>=1, [string, [...string]])

		// Post-Timeout
		"post-timeout"?: int

		// Pre-Run
		"pre-run"?: matchN(>=1, [string, [...string]])

		// Provides
		provides?: [...string]

		// Required-Projects
		"required-projects"?: [...matchN(>=1, [string, #RequiredProjectModel])]

		// Requires
		requires?: [...string]

		// Roles
		roles?: [...#ZuulRoleModel]

		// Run
		run?: matchN(>=1, [string, [...string]])

		// Secrets
		secrets?: matchN(>=1, [#JobSecretModel, [...matchN(>=1, [#JobSecretModel, string])]])

		// Semaphore(s)
		semaphores?: matchN(>=1, [string, #JobSemaphoreModel, matchN(>=1, [#JobSemaphoreModel, [...]])])

		// Success-Url
		"success-url"?: string

		// Tags
		tags?: matchN(>=1, [string, [...string]])

		// Timeout
		timeout?: int

		// Vars
		vars?: {
			...
		}

		// Voting
		voting?: bool

		// Workspace Scheme
		"workspace-scheme"?: "flat" | "golang" | "unique"
	})

	// JobSecretModel
	#JobSecretModel: close({
		// Name
		name!: string

		// Pass-To-Parent
		"pass-to-parent"?: bool

		// Secret
		secret!: string
	})

	// JobSemaphoreModel
	#JobSemaphoreModel: close({
		// Name
		name!: string

		// Resources-First
		"resources-first"?: bool
	})

	// PipelineModel
	#PipelineModel: close({
		// Fail Fast
		"fail-fast"?: bool

		// Jobs
		jobs?: [...]

		// Queue
		queue?: string
	})

	// ProjectEntry
	#ProjectEntry: close({
		project!: #ProjectModel
	})

	// ProjectModel
	#ProjectModel: close({
		check?: #PipelineModel

		// Default-Branch
		"default-branch"?: string

		// Description
		description?: string
		gate?:        #PipelineModel

		// Name
		name?:              string
		"periodic-weekly"?: #PipelineModel
		post?:              #PipelineModel
		promote?:           #PipelineModel

		// Queue
		queue?:   string
		release?: #PipelineModel

		// Templates
		templates?: [...string]
		"third-party-check"?: #PipelineModel

		// Vars
		vars?: {
			...
		}
	})

	// ProjectTemplateEntry
	#ProjectTemplateEntry: close({
		"project-template"!: #ProjectTemplateModel
	})

	// ProjectTemplateModel
	#ProjectTemplateModel: close({
		check?: #PipelineModel

		// Default-Branch
		"default-branch"?: string

		// Description
		description?: string
		gate?:        #PipelineModel

		// Name
		name!:              string
		"periodic-weekly"?: #PipelineModel
		post?:              #PipelineModel
		promote?:           #PipelineModel

		// Queue
		queue?:               string
		release?:             #PipelineModel
		"third-party-check"?: #PipelineModel

		// Vars
		vars?: {
			...
		}
	})

	// RequiredProjectModel
	#RequiredProjectModel: {
		// Name
		name!: string

		// Override-Checkout
		"override-checkout"?: string
		...
	}

	// SecretEntry
	#SecretEntry: close({
		secret!: #SecretModel
	})

	// SecretModel
	#SecretModel: close({
		// Data
		data!: {
			...
		}

		// Name
		name!: string
	})

	// ZuulRoleModel
	#ZuulRoleModel: close({
		// Zuul
		zuul!: string
	})
}

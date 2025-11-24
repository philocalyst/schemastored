// Bamboo CI Specification
//
// Full spec reference:
// https://docs.atlassian.com/bamboo-specs-docs/7.2.4/specs.html
package mypackage

#Bamboo_spec: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	_schema
	_schema: {
		@jsonschema(id="https://json.schemastore.org/bamboo-spec.json")

		// Default Environment Permissions
		//
		// These permissions apply to all environments defined in this
		// deployment project
		"default-environment-permissions"?: [...#permission]

		// Deployment
		deployment?: matchN(>=1, [string, #deployment])

		// Deployment Permissions
		//
		// These permissions apply to the deployment project
		"deployment-permissions"?: [...#permission]
		docker?: #docker

		// Environment Permissions
		//
		// Permissions specific to an environment
		"environment-permissions"?: [...{
			{[=~"[a-zA-Z0-9\\s+_-]"]: [...#permission]}
			...
		}]

		// An environment represents the servers or groups of servers
		// where the software release has been deployed to, and the tasks
		// that are needed for the deployment to work smoothly
		environments?: [...string]
		labels?: [...string]
		notifications?: [...{
			recipients?: [...matchN(>=1, [string, {
				users?: [...string]
				emails?: [...string]
				...
			}])]
			events?: [...matchN(>=1, [#events, {
				...
			}])]
			...
		}]
		plan?: #plan

		// Plan Permissions
		"plan-permissions"?: [...#permission]

		// You can define how releases should be named when they are
		// created by Bamboo
		"release-naming"?: matchN(>=1, [#releaseNaming, string])
		repositories?: [...matchN(1, [string, {
			{[=~"[a-zA-Z0-9_]"]: {
				scope?:                "project" | "global"
				type?:                 string
				slug?:                 string
				url?:                  string
				branch?:               string
				viewer?:               string
				"ssh-key"?:            string
				"ssh-key-passphrase"?: string
				username?:             string
				password?:             string
				"shared-credentials"?: string
				lfs?:                  bool
				"use-shallow-clones"?: bool
				submodules?:           bool
				"change-detection"?: {
					"quiet-period"?: {
						"quiet-period-seconds"?: int
						"max-retries"?:          int
						...
					}
					"exclude-changeset-pattern"?: string
					"file-filter-type"?:          string
					"file-filter-pattern"?:       string
					...
				}
				...
			}}
			...
		}])]

		// Stages group jobs to individual steps within a plan's build
		// process.
		stages?: [...{
			{[=~"[a-zA-Z0-9\\s+_-]"]: matchN(>=1, [[...string], #stage])}
			...
		}]
		triggers?:  #triggers
		variables?: #keyValue
		version?:   int

		// Overrides for specific branches in the plan
		"branch-overrides"?: [...{
			{[=~"[a-zA-Z0-9\\s+_-]"]: _schema}
			...
		}]
		other?: {
			...
		}
		{[!~"^(default-environment-permissions|deployment|deployment-permissions|docker|environment-permissions|environments|labels|notifications|plan|plan-permissions|release-naming|repositories|stages|triggers|variables|version|branch-overrides|other)$"]: #job}

		// Deployment projects
		//
		// A deployment project in Bamboo is a container for holding the
		// software project you are deploying: releases that have been
		// built and tested, and the environments to which releases are
		// deployed
		#deployment: {
			name?:          string
			"source-plan"?: string
			...
		}

		// Docker
		//
		// Builds and deployments are normally run on the Bamboo agent's
		// native operating system
		#docker: matchN(>=1, [string, {
			image!: string
			volumes?: {
				...
			}
			"use-default-volumes"?: bool
			"docker-run-arguments"?: [...string]
			...
		}])

		#events: "plan-failed" | "plan-completed" | "plan-status-changed" | "plan-comment-added" | "plan-responsibility-changed" | "job-completed" | "job-status-changed" | "job-failed" | "job-error" | "job-first-failed" | "job-hung" | "job-queue-timeout" | "job-queued-without-capable-agents"

		// Job
		//
		// A job is a single build unit within a plan and is made up of
		// one or more tasks.
		#job: {
			docker?: #docker
			"final-tasks"?: [...]
			key?: string
			other?: {
				"clean-working-dir"?: bool
				...
			}
			requirements?: [...matchN(>=1, [string, {
				{[=~"."]: string}
				...
			}])]
			tasks?: [...matchN(>=1, [#predefinedTask, #script, _#defs."/definitions/job/definitions/task"])]
			...
		}

		// Variables can be used to make values available when building
		// plans in Bamboo.
		#keyValue: {
			{[=~"[a-zA-Z0-9_]"]: matchN(>=1, [string, int, bool, number])}
			...
		}

		#notification: {
			recipients?: _|_
			events?: [...#events]
			...
		}

		// Plan permissions allow a user to control access to the
		// functions of the build plan.
		#permission: {
			groups?: matchN(>=1, [string, [...string]])
			permissions?: matchN(>=1, [[..._#defs."/definitions/permission/definitions/permission"], _#defs."/definitions/permission/definitions/permission"])
			roles?: [...string]
			users?: [...string]
			...
		}

		// A plan defines everything about your continuous integration
		// build process in Bamboo.
		#plan: {
			"project-key"?: string
			key?:           string
			name?:          string
			...
		}

		#predefinedTask: "inject-variables" | "clean" | "checkout" | "artifact-download"

		#releaseNaming: {
			"next-version-name"?:   string
			"applies-to-branches"?: bool
			"auto-increment"?:      bool
			"auto-increment-variables"?: matchN(>=1, [string, [...string]])
			...
		}

		#script: matchN(>=1, [string, {
			script?: string
			...
		}])

		// Stage
		//
		// Stages group jobs to individual steps within a plan's build
		// process.
		#stage: close({
			// Will await for execution by user
			manual?: bool

			// Will be executed regardless of other stages state (pass or
			// fail)
			final?: bool
			jobs?: [...string]
		})

		// A task is a small unit of work, such as source code checkout,
		// or running a script.
		#task: {
			"source-plan"?: string
			artifacts?: [..._#defs."/definitions/job/definitions/artifact"]
			triggers?: [...{
				{[=~"(build|stage|environment)-success"]: _#defs."/definitions/task/definitions/trigger"}
				...
			}]
			notifications?: [...#notification]
			...
		}

		#testParser: "junit" | "mstest" | "nunit" | "mocha" | "testng"

		#triggers: [...matchN(>=1, [_#defs."/definitions/triggers/definitions/polling", _#defs."/definitions/triggers/definitions/cron", _#defs."/definitions/triggers/definitions/remote", _#defs."/definitions/triggers/definitions/tag", string])]

		// Artifact
		//
		// Artifacts are files created by a job build (e.g. JAR files)
		_#defs: "/definitions/job/definitions/artifact": {
			// The relative path to find your artifact; it's a path relative
			// to the workspace directory; do not use absolute paths.
			location?: string

			// Name of the artifact; in case artifact is shared, name must be
			// unique within the plan.
			name?: string

			// Name or Ant pattern of file(s) to keep.
			pattern?:  string
			required?: bool

			// You can share an artifact among other jobs or plans.
			shared?: bool
			...
		}

		// A task is a small unit of work, such as source code checkout,
		// or running a script
		_#defs: "/definitions/job/definitions/task": {
			interpreter?: string
			clean?: {
				...
			}
			checkout?: {
				repository?:          string
				path?:                string
				"force-clean-build"?: string
				...
			}
			"inject-variables"?: matchN(>=1, [string, close({
				file?:      string
				scope?:     string
				namespace?: string
			})])

			// The Test Results Parser task in Bamboo parses test data
			"test-parser"?: matchN(>=1, [#testParser, {
				type!:          #testParser
				"ignore-time"?: bool
				"test-results"?: [...string]
				...
			}])
			scripts?: [_, ...] & [...#script]
			...
		}

		// Plan permissions allow a user to control access to the
		// functions of the build plan
		_#defs: "/definitions/permission/definitions/permission": "view" | "edit" | "build" | "admin" | "clone" | "deploy"

		_#defs: "/definitions/task/definitions/trigger": matchN(>=1, [{
			stage?:  string
			branch?: string
			...
		}, {
			{[=~"[a-zA-Z0-9\\s+_-]"]: string}
			...
		}])

		// Execute deployment by schedule.
		_#defs: "/definitions/triggers/definitions/cron": close({
			cron?: matchN(1, [string, {
				expression?: string
				...
			}])
		})

		_#defs: "/definitions/triggers/definitions/polling": close({
			polling?: matchN(>=1, [int, close({
				period?: int

				// Trigger description.
				description?: string
				conditions?: [...{
					{[=~"[a-zA-Z0-9\\s+_-]"]: [string]: bool}
					...
				}]
			})])
		})

		_#defs: "/definitions/triggers/definitions/remote": close({
			remote?: matchN(>=1, [string, {
				ip?: string
				...
			}])
		})

		_#defs: "/definitions/triggers/definitions/tag": close({
			// UNDOCUMENTED. Bamboo detects new tags in repository and builds
			// for all these tags
			tag?: {
				// Use a regular expression to only build for tag that match
				// specific names.
				filter?: string

				// Only run build if the branch contains the matched tag. The
				// build will be triggered only if the tag revision is in the vcs
				// branch.
				tagInBranch?: bool

				// Trigger description.
				description?: string

				// Only run Build if other Plans are currently passing.
				conditions?: [...{
					"green-plan"?: [...string]
					...
				}]
				...
			}
		})
	}
}

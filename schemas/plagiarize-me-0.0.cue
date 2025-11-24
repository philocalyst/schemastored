// Plagiarize Me Configuration
//
// plagiarize-me.yaml configuration schema
package mypackage

#Plagiarize_me_0_0: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/plagiarize-me-0.0")
	close({
		// Git repo of where this plagiarizable project is hosted
		repo?: close({
			// The git repo url of this project
			url!: string

			// The default branch that downstream projects should checkout
			// when plagiarizing this project
			checkout?: string
		})

		// Files to move in target project from their previous locations
		move?: {
			// Directories to move from the target repo to the target repo.
			// Useful for refactoring project structures
			directories?: [...#moveItems]

			// Files to move from the target repo to the target repo. Useful
			// for refactoring
			files?: [...#moveItems]
			...
		}

		// Shell commands to run after plagiarize files are done being
		// copied and updated
		run?: [...{
			// The shell command to run
			command!: string

			// Whether or not to run this command synchronously or in parallel
			// to other commands where `parallel: true`
			parallel?: bool
			when?: matchN(1, ["always", close({
				// Condition type
				type!: "if-missing"
				options!: {
					path!: string
					...
				}
			}), close({
				// Condition type
				type!: "always"
			})])
			...
		}]

		// Configuration for strings, files, and file paths to replace in
		// target file
		replace!: {
			// Strings to find in target project and be replaced with
			// plagiarized project's values
			strings!: {
				project!: string
				{[!~"^(project)$"]: bool | int | string}
			}

			// Variables available to be used for finding and replacing by
			// variable name. For example `$var_name: hello` would replace
			// string '$var_name' with 'hello' in target project
			vars?: [string]: bool | int | string

			// Relative path to target files that will be completely
			// overwritten by source files in the same path
			files?: [...string]
			...
		}
		create?: {
			// Files to copy from plagiarized project if they do not exist in
			// the target project
			files?: [...string]

			// Files to remove commented sections from. Eg code between `//
			// plagiarize:start:always:delete` and `//
			// plagiarize:end:always:delete`
			andClean?: [...string]
			...
		}
		merge?: [...matchN(1, [#mergeJson, #mergeYaml, #mergeGit, #mergeEnv])]

		// Files that are used the have similarities between instances of
		// that that. .env files for example are similar and could be
		// templated
		templates?: [...close({
			// The name of the template
			name!: string
			replace!: close({
				// Values to be used as variables within the target project. So
				// `var_name: hello` in the template configuration and `var_name:
				// world` would replace instances of 'hello' found in the source
				// file with with 'world' found in the target file
				strings!: [string]: bool | number | string

				// Values to be used as variables within the target project. So
				// `var_name: hello` would replace instances of '$var_name' with
				// 'hello' in the target file
				values?: [string]: null | bool | number | string

				// Values to be used as variables within the plagiarize-me.yaml
				// file only. So `var_name: hello` would replace '$var_name' with
				// 'hello' in plagiarize-me.yaml
				vars?: [string]: null | bool | number | string
			})
			merge?: [...matchN(1, [#mergeJson, #mergeYaml, #mergeGit, #mergeEnv])]
			create?: close({
				files?: [...string]
			})
			configs?: [...close({
				strings?: [string]: bool | number | string
				vars?: [string]:    null | bool | number | string
			})]
		})]
		push?: [...close({
			// Values to set when iterating through each instance
			values?: [string]: string
			instances?: [...{
				project!: _
				{[!~"^(project)$"]: string}
			}]
			git?: close({
				repos!: [...close({
					local?: string
					remote!: close({
						url!:         string
						checkout!:    string
						defaultName!: string
					})
				})]
				commit!: close({
					create?:  bool
					message!: string
				})
				branch!: string
				push?:   bool

				// A list of removes to push to (if `push: true`)
				remotes!: [...string]
				hooks?: close({
					"post-push"?: [...{
						type!: "create-merge-request"
						api!:  "gitlab"
						envVars?: [string]: string
						remote!:             string
						targetBranch!:       string
						removeSourceBranch?: bool
						...
					}]
				})
			})
		})]
	})

	#mergeEnv: close({
		type!: "env"
		path!: string
		set?: [string]: string
		skip?: [...string]

		// List of Environment variable names to create in target project
		// if they are not already created
		create?: [...string]
		skipIfNotSameFileName?: [...string]
	})

	// Merge file using git merge (use with varied reliability)
	#mergeGit: null | bool | number | string | [...] | close({
		// Merge type
		type!: "git"

		// Path to file to merge
		path!: string
	})

	// Merge json file with jq command line tool pattern matching
	#mergeJson: null | bool | number | string | [...] | close({
		// Merge type
		type!: "jq"

		// Path to file to merge
		path!: string

		// JQ pattern of property to replace
		replace?: [...string]

		// JQ pattern of property to create if the property does not exist
		// in target project file
		create?: [...string]

		// A set of properties to replace if the condition evaluates to
		// truthy
		replaceIf?: [...{
			// The condition to evaluate for truthiness. If truthy will
			// replace property matched by pattern
			condition!: string

			// JQ pattern of property to replace
			pattern!: string
			...
		}]

		// Set the value of these items to the value. So `'.license':MIT`
		// would set the `license` property of the json file to 'MIT'
		set?: [string]: string

		// A list of items to not create, copy, replace, or remove in
		// target file
		skip?: [...string]
		skipIfNotSameFileName?: [...string]
	})

	// Merge yaml file with yq command line tool pattern matching
	#mergeYaml: null | bool | number | string | [...] | close({
		// Merge type
		type!: "yq"

		// Path to file to merge
		path!: string

		// YQ pattern of property to replace
		replace?: [...string]

		// YQ pattern of property to create if the property does not exist
		// in target project file
		create?: [...string]

		// A set of properties to replace if the condition evaluates to
		// truthy
		replaceIf?: [...{
			// The condition to evaluate for truthiness. If truthy will
			// replace property matched by pattern
			condition!: string

			// YQ pattern of property to replace
			pattern!: string
			...
		}]

		// Set the value of these items to the value. So `'license':MIT`
		// would set the `license` property of the yaml file to 'MIT'
		set?: [string]: string

		// A list of items to not create, copy, replace, or remove in
		// target file
		skip?: [...string]
		skipIfNotSameFileName?: [...string]
	})

	#moveItems: {
		// The path to move the directory to
		to!: string
		names!: [...string]
		...
	}
}

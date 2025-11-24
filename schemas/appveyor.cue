// JSON schema for AppVeyor CI configuration files
package mypackage

#Appveyor: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/appveyor.json")
	#job

	// command
	#command: matchN(1, [string, close({
		// Run a PowerShell command
		ps?: string
	}), close({
		// Run a PowerShell Core command
		pwsh?: string
	}), close({
		cmd?: string
	}), close({
		sh?: string
	})])

	// commit filter
	#commitFilter: close({
		// Regex for matching commit message
		message?: string

		// Commit author's username, name, email or regexp matching one of
		// these.
		author?: matchN(>=1, [string, string])

		// Only specific files (glob patterns)
		files?: [...string]
	})

	#configuration: string

	// environment variable hash
	#envVarHash: [string]: #possiblySecretString

	// Build worker image (VM template) -DEV_VERSION
	#image: matchN(1, [[...#imageName], #imageName])

	#imageName: "macOS" | "macOS-Mojave" | "macos-bigsur" | "macos-monterey" | "Previous macOS" | "Previous macOS-Mojave" | "Ubuntu" | "Ubuntu1604" | "Ubuntu1804" | "Ubuntu2004" | "Ubuntu2204" | "Previous Ubuntu" | "Previous Ubuntu1604" | "Previous Ubuntu1804" | "Previous Ubuntu2004" | "Visual Studio 2013" | "Visual Studio 2015" | "Visual Studio 2017" | "Visual Studio 2019" | "Visual Studio 2022" | "Visual Studio 2017 Preview" | "Visual Studio 2019 Preview" | "Previous Visual Studio 2013" | "Previous Visual Studio 2015" | "Previous Visual Studio 2017" | "Previous Visual Studio 2019" | "Previous Visual Studio 2022" | "zhaw18" | "WMF 5"

	// job
	#job: {
		// Version format
		version?: string

		// branch options
		//
		// Branches to build
		branches?: close({
			// Whitelist
			only?: [...string]

			// Blacklist
			except?: [...string]
		})

		// Do not build on tags (GitHub and BitBucket)
		skip_tags?: bool

		// Start builds on tags only (GitHub and BitBucket)
		skip_non_tags?: bool
		skip_commits?:  #commitFilter
		only_commits?:  #commitFilter

		// Do not build feature branch with open Pull Requests
		skip_branch_with_pr?: bool

		// Maximum number of concurrent jobs for the project
		max_jobs?: int
		notifications?: [...{
			...
		}]
		image?: #image

		// Scripts that are called at very beginning, before repo cloning
		init?: [...#command]

		// Clone directory
		clone_folder?: string

		// Fetch repository as zip archive
		shallow_clone?: bool

		// Set git clone depth
		clone_depth?: int

		// host options
		//
		// Setting up etc\hosts file
		hosts?: [string]: matchN(>=1, [string, string])

		// Environment variables
		environment?: matchN(>=1, [{
			global?: #envVarHash

			// an array of environment variables, each member of which is one
			// dimension in the build matrix calculation
			matrix?: [...#envVarHash]
			...
		}, #envVarHash])

		// matrix options
		matrix?: close({
			// Set this flag to immediately finish build once one of the jobs
			// fails
			fast_finish?: bool

			// This is how to allow failing jobs in the matrix
			allow_failures?: [...#jobScalars]

			// Exclude configuration from the matrix. Works similarly to
			// 'allow_failures' but build not even being started for excluded
			// combination.
			exclude?: [...#job]
		})

		// Build cache to preserve files/folders between builds
		cache?: [...string]

		// Enable service required for build/tests
		services?: [..."docker" | "iis" | "mongodb" | "msmq" | "mssql" | "mssql2008r2sp2" | "mssql2008r2sp2rs" | "mssql2012sp1" | "mssql2012sp1rs" | "mssql2014" | "mssql2014rs" | "mssql2016" | "mssql2017" | "mysql" | "postgresql" | "postgresql93" | "postgresql94" | "postgresql95" | "postgresql96" | "postgresql10" | "postgresql11" | "postgresql12" | "postgresql13"]

		// Scripts that run after cloning repository
		install?: [...#command]

		// assembly options
		//
		// Enable patching of AssemblyInfo.* files
		assembly_info?: close({
			patch?:                          bool
			file?:                           string
			assembly_version?:               string
			assembly_file_version?:          string
			assembly_informational_version?: string
		})

		// NuGet options
		//
		// Automatically register private account and/or project AppVeyor
		// NuGet feeds
		nuget?: {
			account_feed?: bool
			project_feed?: bool

			// Disable publishing of .nupkg artifacts to account/project feeds
			// for pull request builds
			disable_publish_on_pr?: bool
			...
		}

		// Build platform, i.e. x86, x64, Any CPU. This setting is
		// optional
		platform?: matchN(1, [#platform, [...#platform]])

		// Build Configuration, i.e. Debug, Release, etc.
		configuration?: matchN(1, [#configuration, [...#configuration]])
		build?: matchN(1, [false, close({
			// Enable MSBuild parallel builds
			parallel?: bool

			// Path to Visual Studio solution or project
			project?: string

			// Package Web Application Projects (WAP) for Web Deploy
			publish_wap?: bool

			// Package Web Application Projects (WAP) for XCopy deployment
			publish_wap_xcopy?: bool

			// Package Web Applications for AWS Elastic Beanstalk deployment
			publish_wap_beanstalk?: bool

			// Package Web Applications for Octopus deployment
			publish_wap_octopus?: bool

			// Package Azure WebJobs for Zip Push deployment
			publish_azure_webjob?: bool

			// Package Azure Cloud Service projects and push to artifacts
			publish_azure?: bool

			// Package ASP.NET Core projects
			publish_aspnet_core?: bool

			// Package .NET Core console projects
			publish_core_console?: bool

			// Package projects with .nuspec files and push to artifacts
			publish_nuget?: bool

			// Generate and publish NuGet symbol packages
			publish_nuget_symbols?: bool

			// Add -IncludeReferencedProjects option while packaging NuGet
			// artifacts
			include_nuget_references?: bool

			// MSBuild verbosity level
			verbosity?: "quiet" | "minimal" | "normal" | "detailed"
		})])

		// Scripts to run before build
		before_build?: [...#command]

		// Scripts to run *after* solution is built and *before* automatic
		// packaging occurs (web apps, NuGet packages, Azure Cloud
		// Services)
		before_package?: [...#command]

		// Scripts to run after build
		after_build?: [...#command]

		// To run your custom scripts instead of automatic MSBuild
		build_script?: [...#command]

		// Scripts to run before tests
		before_test?: [...#command]
		test?: matchN(1, [false, close({
			// assembly options
			assemblies?: close({
				only?: [...string]
				except?: [...string]
			})
			categories?: matchN(1, [close({
				only?: [...string]
				except?: [...string]
			}), [...matchN(1, [string, [...string]])]])
		})])

		// To run your custom scripts instead of automatic tests
		test_script?: [...#command]

		// Scripts to run after tests
		after_test?: [...#command]
		artifacts?: [...close({
			path!: string
			name?: string
			type?: "Auto" | "WebDeployPackage" | "NuGetPackage" | "AzureCloudService" | "AzureCloudServiceConfig" | "SsdtPackage" | "Zip" | "File"
		})]

		// Scripts to run before deployment
		before_deploy?: [...#command]
		deploy?: matchN(1, ["off", [...{
			...
		}]])

		// To run your custom scripts instead of provider deployments
		deploy_script?: [...#command]

		// Scripts to run after deployment
		after_deploy?: [...#command]

		// On successful build
		on_success?: [...#command]

		// On build failure
		on_failure?: [...#command]

		// After build failure or success
		on_finish?: [...#command]
		...
	}

	// job scalars
	#jobScalars: matchN(4, [matchN(0, [null | bool | number | string | [...] | {
		skip_tags!: _
		...
	}]) & {
		...
	}, matchN(0, [null | bool | number | string | [...] | {
		skip_commits!: _
		...
	}]) & {
		...
	}, matchN(0, [null | bool | number | string | [...] | {
		skip_branch_with_pr!: _
		...
	}]) & {
		...
	}, matchN(0, [null | bool | number | string | [...] | {
		skip_non_tags!: _
		...
	}]) & {
		...
	}]) & {
		image?: #image

		// Build platform, i.e. x86, x64, Any CPU. This setting is
		// optional
		platform?: matchN(1, [#platform, [...#platform]])

		// Build Configuration, i.e. Debug, Release, etc.
		configuration?: matchN(1, [#configuration, [...#configuration]])
		...
	}

	#platform: "x86" | "x64" | "ARM" | "ARM64" | "Win32" | "Any CPU"

	#possiblySecretString: matchN(>=1, [string, number, close({
		// This should have been encrypted by the same user account to
		// which the project belongs
		secure?: string
	})])
}

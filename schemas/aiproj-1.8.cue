// aiproj
//
// Settings for project analysis by the Application Inspector
package mypackage

import (
	"strings"
	"list"
)

#Aiproj_1_8: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/aiproj-1.8.json")
	close({
		$schema?: string
		Version?: "1.0" | "1.1" | "1.2" | "1.3" | "1.4" | "1.5" | "1.6" | "1.7" | "1.8"

		// Black box and autocheck options
		BlackBoxSettings?: null | close({
			// Additional HTTP headers
			//
			// Dictionary of additional HTTP headers
			AdditionalHttpHeaders?: null | [...{
				// Header
				Key?: string

				// value
				Value?: string
				...
			}]

			// Whitelisted addresses
			//
			// Addresses, that was added in white list
			WhiteListedAddresses?: null | [...{
				// Address
				//
				// Address value
				Address?: string

				// Address format
				//
				// Type of address
				Format?: "Wildcard" | "ExactMatch" | "RegExp"
				...
			}]

			// Blacklisted addresses
			//
			// Addresses, that was added in black list
			BlackListedAddresses?: null | [...{
				// Address
				//
				// Address value
				Address?: string

				// Address format
				//
				// Type of address
				Format?: "Wildcard" | "ExactMatch" | "RegExp"
				...
			}]

			// Authentication options
			Authentication?: matchN(1, [{
				Type!: "RawCookie"
				Cookie!: {
					...
				}
				...
			}, {
				Type!: "Form"
				Form!: {
					...
				}
				...
			}, {
				Type!: "Http"
				Http!: {
					...
				}
				...
			}, {
				Type!: "None"
				...
			}, null]) & (null | close({
				// Cookie options
				//
				// Cookie authentication options
				Cookie?: null | close({
					// Cookie
					Cookie!: string

					// Validation address
					//
					// Verification address
					ValidationAddress!: string

					// Validation template
					//
					// String to search for
					ValidationTemplate!: string
				})

				// Form
				//
				// Form-based authentication options
				Form?: matchN(>=1, [null | {
					FormDetection!:      "Auto"
					FormAddress!:        string
					FormXPath?:          null | string
					Login!:              string
					LoginKey?:           null | string
					Password!:           string
					PasswordKey?:        null | string
					ValidationTemplate!: string
					...
				}, null | {
					FormDetection!:      "Manual"
					FormAddress!:        string
					FormXPath!:          string
					Login!:              string
					LoginKey!:           string
					Password!:           string
					PasswordKey!:        string
					ValidationTemplate!: string
					...
				}]) & (null | close({
					// Detection
					//
					// Type of form authentication detection
					FormDetection?: "Auto" | "Manual"

					// Sign-in form URL
					FormAddress?: _

					// Sign-in form XPath
					FormXPath?: _

					// User
					Login?: _

					// User identifier
					LoginKey?: _

					// Password
					Password?: _

					// Password identifier
					PasswordKey?: _

					// Validation template
					//
					// String to search for
					ValidationTemplate?: _
				}))

				// Http
				//
				// HTTP Basic authentication options
				Http?: null | close({
					// User
					Login!: string

					// Password
					Password!: string

					// Validation address
					ValidationAddress!: string
				})

				// Type of authentication
				Type?: "Form" | "Http" | "RawCookie" | "None"
			}))

			// Search mode
			Level?: "None" | "Fast" | "Full" | "Normal"

			// Proxy settings
			//
			// Proxy server settings
			ProxySettings?: null | close({
				// Enabled
				Enabled?: bool

				// Address
				Host?: null | string

				// User
				Login?: null | string

				// Password
				Password?: null | string

				// Port
				Port?: int

				// Type of proxy
				Type?: "Http" | "Socks4" | "Socks5"
			})

			// Run autocheck
			//
			// Autocheck vulnerabilities after scanning
			RunAutocheckAfterScan?: bool

			// Scan scope
			ScanScope?: "Domain" | "Folder" | "Path"

			// Website address
			Site?: string

			// Check ssl connection
			SslCheck?: bool
		})

		// .NET scan options
		DotNetSettings?: null | close({
			// Type of application
			ProjectType?: "None" | "Solution" | "WebSite"

			// Solution file
			//
			// Path to a solution or project
			SolutionFile?: null | string

			// Use public analysis method
			UsePublicAnalysisMethod?: null | bool

			// Download dependencies
			DownloadDependencies?: null | bool

			// Custom parameters
			//
			// Custom DotNet kernel startup parameters
			CustomParameters?: null | string

			// Dsl rules
			//
			// Path to the dsl rules directory
			DslRulesRelativePath?: null | string
		})

		// Go scan options
		GoSettings?: null | close({
			// Use public analysis method
			UsePublicAnalysisMethod?: null | bool

			// Custom parameters
			//
			// Custom Go kernel startup parameters
			CustomParameters?: null | string

			// Dsl rules
			//
			// Path to the dsl rules directory
			DslRulesRelativePath?: null | string
		})

		// Java scan options
		JavaSettings?: null | close({
			// JVM start options
			Parameters?: null | string

			// Unpack custom JAR files
			UnpackUserPackages?: bool

			// Prefixes of custom packages
			UserPackagePrefixes?: null | string

			// JDK version
			Version?: "8" | "11" | "17" | "21"

			// Use public analysis method
			UsePublicAnalysisMethod?: null | bool

			// Download dependencies
			DownloadDependencies?: null | bool

			// Dependencies path
			//
			// Path that the Java kernel will use as a classPath
			DependenciesPath?: null | string

			// Custom parameters
			//
			// Custom Java kernel startup parameters
			CustomParameters?: null | string

			// Dsl rules
			//
			// Path to the dsl rules directory
			DslRulesRelativePath?: null | string
		})

		// JavaScript scan options
		JavaScriptSettings?: null | close({
			// Use public analysis method
			UsePublicAnalysisMethod?: null | bool

			// Use taint analysis method
			UseTaintAnalysis?: null | bool

			// Use jsa core for analysis
			UseJsaAnalysis?: null | bool

			// Download dependencies
			DownloadDependencies?: null | bool

			// Custom parameters
			//
			// Custom JavaScript kernel startup parameters
			CustomParameters?: null | string

			// Dsl rules
			//
			// Path to the dsl rules directory
			DslRulesRelativePath?: null | string
		})

		// Php scan options
		PhpSettings?: null | close({
			// Use public analysis method
			UsePublicAnalysisMethod?: null | bool

			// Download dependencies
			DownloadDependencies?: null | bool

			// Custom parameters
			//
			// Custom Php kernel startup parameters
			CustomParameters?: null | string

			// Dsl rules
			//
			// Path to the dsl rules directory
			DslRulesRelativePath?: null | string
		})

		// PmTaint scan options
		PmTaintSettings?: null | close({
			// Use public analysis method
			UsePublicAnalysisMethod?: null | bool

			// List of enabled PM group names
			PMGroups?: [...string]

			// Custom parameters
			//
			// Custom PmTaint kernel startup parameters
			CustomParameters?: null | string
		})

		// Pygrep scan options
		PygrepSettings?: null | close({
			// Custom parameters
			//
			// Custom Pygrep kernel startup parameters
			CustomParameters?: null | string

			// Custom rules
			//
			// Path to the custom rules directory
			RulesDirPath?: null | string
		})

		// Python scan options
		PythonSettings?: null | close({
			// Use public analysis method
			UsePublicAnalysisMethod?: null | bool

			// Download dependencies
			DownloadDependencies?: null | bool

			// Dependencies path
			//
			// Path to venv or path to directory with dependencies if venv was
			// not used to restore them
			DependenciesPath?: null | string

			// Custom parameters
			//
			// Custom Python kernel startup parameters
			CustomParameters?: null | string

			// Dsl rules
			//
			// Path to the dsl rules directory
			DslRulesRelativePath?: null | string
		})

		// Mail settings
		//
		// Report mailing options
		MailingProjectSettings?: matchN(1, [{
			Enabled!:         true
			MailProfileName!: strings.MinRunes(1)
			EmailRecipients!: list.MaxItems(10) & [_, ...]
			...
		}, null | {
			Enabled!:         false
			MailProfileName?: null | string
			EmailRecipients?: list.MaxItems(10) & [...]
			...
		}]) & (null | close({
			// Send a report by email after scanning
			Enabled?: bool

			// Email profile name
			MailProfileName?: null | string

			// List of recipients
			EmailRecipients?: [...string]
		}))

		// Ruby scan options
		RubySettings?: null | close({
			// Use public analysis method
			UsePublicAnalysisMethod?: null | bool

			// Custom parameters
			//
			// Custom Ruby kernel startup parameters
			CustomParameters?: null | string

			// Dsl rules
			//
			// Path to the dsl rules directory
			DslRulesRelativePath?: null | string
		})

		// SCA scan options
		ScaSettings?: null | close({
			// Custom parameters
			//
			// Custom SCA kernel startup parameters
			CustomParameters?: null | string

			// Build bependencies graph
			BuildDependenciesGraph?: null | bool
		})

		// Active scanning languages
		ProgrammingLanguages!: list.UniqueItems() & [..."Java" | "CSharp (Windows, Linux)" | "CSharp (Windows)" | "Php" | "JavaScript" | "Python" | "ObjectiveC" | "Swift" | "CAndCPlusPlus" | "Go" | "Kotlin" | "Sql" | "Ruby" | "Solidity" | "Scala"]

		// Project name
		ProjectName!: string

		// Branch name
		BranchName?: null | string

		// Enabled modules
		ScanModules!: list.UniqueItems() & [..."Configuration" | "Components" | "BlackBox" | "PatternMatching" | "StaticCodeAnalysis" | "SoftwareCompositionAnalysis"]

		// Skip .gitignore files
		//
		// Exclude from scanning the files from the .gitignore file
		SkipGitIgnoreFiles?: bool

		// Apply all PM rules
		//
		// Apply all PM rules
		ApplyAllPMRules?: bool

		// Use security policies
		//
		// Check for compliance with the security policy
		UseSecurityPolicies?: bool
	})
}

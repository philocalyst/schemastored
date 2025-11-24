// aiproj
//
// Settings for project analysis by the Application Inspector
package mypackage

import "list"

#Aiproj_1_0: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/aiproj-1.0.json")
	close({
		$schema?: string

		// black box options
		//
		// Black box and autocheck options
		BlackBoxSettings?: null | close({
			// HTTP headers
			//
			// Dictionary of additional HTTP headers
			AdditionalHttpHeaders?: [string]: string

			// authentication options
			//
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
				// cookie authentication options
				//
				// Cookie authentication options
				Cookie?: null | close({
					// Cookie
					Cookie!: string

					// Verification address
					ValidationAddress!: string

					// String to search for
					ValidationTemplate!: string
				})

				// form authentication options
				//
				// Form-based authentication options
				Form?: null | close({
					// Sign-in form URL
					FormAddress!: string

					// Sign-in form XPath
					FormXPath!: string

					// User
					Login!: string

					// User identifier
					LoginKey!: string

					// Password
					Password!: string

					// Password identifier
					PasswordKey!: string

					// String to search for
					ValidationTemplate!: string
				})

				// HTTP authentication options
				//
				// HTTP Basic authentication options
				Http?: null | close({
					// User
					Login!: string

					// Password
					Password!: string

					// Verification address
					ValidationAddress!: string
				})

				// Type of authentication
				Type?: "Form" | "Http" | "RawCookie" | "None"
			}))

			// Search mode
			Level?: "None" | "Fast" | "Full" | "Normal"

			// proxy options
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

			// Autocheck vulnerabilities after scanning
			RunAutocheckAfterScan?: bool

			// Scan scope
			ScanScope?: "Domain" | "Folder" | "Path"

			// Website address
			Site?: string
		})

		// component settings
		//
		// Vulnerable components scan options
		ComponentsSettings?: null | close({
			// Use custom yara rules
			UseCustomYaraRules?: bool
		})

		// Custom kernel startup parameters
		CustomParameters?: null | string

		// .NET options
		//
		// .NET scan options
		DotNetSettings?: null | close({
			// Type of application
			ProjectType?: "None" | "Solution" | "WebSite"

			// Path to a solution or project
			SolutionFile?: null | string
		})

		// Download dependencies
		DownloadDependencies?: bool

		// Java options
		//
		// Java scan options
		JavaSettings?: null | close({
			// JVM start options
			Parameters?: null | string

			// Unpack custom JAR files
			UnpackUserPackages?: bool

			// Prefixes of custom packages
			UserPackagePrefixes?: null | string

			// JDK version
			Version?: "v1_8" | "v1_11"
		})

		// Active scanning language
		ProgrammingLanguage?: "Java" | "CSharp" | "VB" | "Php" | "JavaScript" | "Python" | "ObjectiveC" | "Swift" | "CAndCPlusPlus" | "Go" | "Kotlin" | "Sql"

		// Project name
		ProjectName?: string

		// Enabled modules
		ScanModules?: list.UniqueItems() & [..."Configuration" | "Components" | "BlackBox" | "DataFlowAnalysis" | "PatternMatching" | "VulnerableSourceCode"]

		// Exclude from scanning the files from the .gitignore file
		SkipGitIgnoreFiles?: bool

		// Search from available public and protected methods
		UsePublicAnalysisMethod?: bool

		// Enable SAST Analysis rules
		UseSastRules?: bool

		// Check for compliance with the security policy
		UseSecurityPolicies?: bool
	})
}

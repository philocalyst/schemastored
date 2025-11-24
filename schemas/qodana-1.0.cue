// Qodana
//
// A configuration file for Qodana (https://jetbrains.com/qodana),
// named qodana.yaml or qodana.yml
package mypackage

import (
	"strings"
	"net"
)

#Qodana_1_0: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/qodana-1.0.json")

	// The version of the file format
	version!: "1.0"
	profile?: #profile

	// Deprecated: Use failureConditions#anySeverity
	failThreshold?: int & >=0
	script?:        #script

	// The inspections and paths that are excluded from analysis
	exclude?: [...] & [...#exclude]

	// The inspections and paths that are added to those from the
	// profile
	include?: [...] & [...#include]

	// The linter (Docker image) to run for Qodana CLI / any CI
	// extensions
	linter?: string

	// The local path to an IDE or a product code to use for Qodana
	// analysis. Incompatible with 'linter'
	ide?: string

	// The command to run inside Docker before the analysis starts
	bootstrap?: string

	// Set JVM properties to be used while running Qodana
	properties?: [string]: string

	// A list of license rules to apply for license checks
	licenseRules?: [...] & [...#licenseRule]
	dependencyIgnores?: [...] & [...#dependencyIgnore]
	dependencyOverrides?: [...] & [...#dependencyOverride]

	// Overrides the licenses attached to the project
	projectLicenses?: [...] & [...#licenseOverride]
	customDependencies?: [...] & [...#customDependency]

	// A list of plugins to install for Qodana analysis
	plugins?: [...] & [...#plugin]
	"dot-net"?: #."dot-net"
	dotnet?:    #dotnet
	cpp?:       #cpp

	// The JDK to use for the project
	projectJDK?: string
	php?:        #php

	// Disable sanity checks for the project
	disableSanityInspections?: bool

	// The strategy to apply fixes
	fixesStrategy?: "none" | "cleanup" | "apply"

	// Whether to run a curated set of promo inspections
	runPromoInspections?: bool

	// Whether to include absent issues in the baseline calculation
	includeAbsent?: bool

	// Maximum amount of internal errors to collect in the report
	maxRuntimeNotifications?: int

	// Whether to fail the run when any internal error was
	// encountered. In that case, the program returns exit code 70
	failOnErrorNotification?: bool
	failureConditions?:       #failureConditions

	// Which dependencies to exclude from the generated SBOM report
	dependencySbomExclude?: [...#dependencyIgnore]

	// Which submodules to include. Omitting this key will include all
	// submodules
	modulesToAnalyze?: [...] & [...{
		name?: string
		...
	}]

	// Whether to include dev dependencies in the analysis
	analyzeDevDependencies?: bool

	// Using package-search service for fetching license data for
	// dependencies (only for jvm libraries)
	enablePackageSearch?: bool

	// Show license problems like other inspections
	raiseLicenseProblems?: bool

	// Configuration for .NET solutions and projects
	#: "dot-net": matchN(>=1, [close({
		// The name of a .NET solution inside the Qodana project
		solution?: strings.MinRunes(1)
	}), close({
		// The name of a .NET project inside the Qodana project
		project?: strings.MinRunes(1)
	})])

	// Configures minimum thresholds for test coverage metrics. Absent
	// properties are not checked
	#coverageThresholds: {
		// The run fails if the percentage of total lines covered is lower
		// than this number.
		total?: int

		// The run fails if the percentage of fresh lines covered is lower
		// than this number
		fresh?: int
		...
	}

	// Configuration for Qodana for C/C++
	#cpp: close({
		// Name of a specific CMake preset to use during analysis
		cmakePreset?: strings.MinRunes(1)
	})

	// A dependency to add to license checks to Qodana
	#customDependency: close({
		// The dependency name
		name!: string

		// The dependency version
		version!: string

		// The dependency homepage
		url?: string

		// The dependency licenses
		licenses!: [...] & [...#license]
	})

	// A dependency to ignore for license checks in Qodana
	#dependencyIgnore: close({
		// The name of a dependency to ignore
		name?: string
	})

	// A dependency metadata to override for license checks in Qodana
	#dependencyOverride: close({
		// The dependency name
		name!: string

		// The dependency version
		version!: string

		// The dependency homepage
		url?: string

		// The dependency licenses
		licenses!: [...] & [...#license]
	})

	// Configuration for .NET solutions and projects
	#dotnet: matchN(>=1, [close({
		// The name of a .NET solution inside the Qodana project
		solution?: strings.MinRunes(1)
	}), close({
		// The name of a .NET project inside the Qodana project
		project?: strings.MinRunes(1)
	}), close({
		// The name of a configuration to be used for .NET solution or
		// project
		configuration?: strings.MinRunes(1)
	}), close({
		// The name of a platform to be used for .NET solution or project
		platform?: strings.MinRunes(1)
	}), close({
		// Semicolon-separated list of target framework monikers (TFM) to
		// be analyzed
		// (https://learn.microsoft.com/en-us/dotnet/standard/frameworks)
		frameworks?: strings.MinRunes(1)
	})])

	// The inspections or paths to exclude from analysis
	#exclude: close({
		// The ID of the inspection to exclude, or 'All'
		name!: string

		// The path in which to disable the inspection, relative to the
		// project root. Omitting the paths disables the inspection
		// everywhere
		paths?: [...] & [...string]
	})

	#failureConditions: {
		severityThresholds?:     #severityThresholds
		testCoverageThresholds?: #coverageThresholds
		...
	}

	// The inspections to run in addition to those from the profile
	#include: close({
		// The ID of the inspection to be added
		name!: string

		// The path in which to enable the inspection, relative to the
		// project root. Omitting the paths enables the inspection
		// everywhere
		paths?: [...] & [...string]
	})

	// A license to apply for license compatibility checks in Qodana
	#license: close({
		// The SPDX ID of the license
		key?: string

		// The license homepage
		url?: string
	})

	// Specifies the license of a dependency or project
	#licenseOverride: {
		// SPDX id of this license
		key?: string

		// Homepage of this license
		url?: net.AbsURL
		...
	}

	// A license rule to apply for license compatibility checks in
	// Qodana
	#licenseRule: close({
		// The list of project license SPDX IDs
		keys?: [...] & [...string]

		// The list of allowed dependency licenses for the project
		allowed?: [...] & [...string]

		// The list of prohibited dependency licenses for the project
		prohibited?: [...] & [...string]
	})

	// Configuration for PHP projects
	#php: close({
		// The PHP version to use for the code analysis
		version?: strings.MinRunes(1)
	})

	// A plugin to install for Qodana analysis
	#plugin: {
		// The plugin ID to install (can be copied from the plugin page on
		// the JetBrains Marketplace)
		id?: strings.MinRunes(1)
		...
	}

	// A profile is some template set of checks to run with Qodana
	// analysis
	#profile: matchN(>=1, [close({
		// The profile name (embedded or located in the project)
		name!: string
	}), close({
		// The path to the profile file relative to the project root
		path!: string
	})])

	// The default running scenario
	#script: close({
		// The name of the script
		name?: "default" | "php-migration" | "local-changes" | "teamcity-changes" | "migrate-classes"

		// The parameters to pass to the script
		parameters?: {
			...
		}
	})

	// Configures maximum thresholds for different problem severities.
	// Absent properties are not checked. If a baseline is given,
	// only new results are counted
	#severityThresholds: {
		// The run fails if the total amount of results exceeds this
		// number.
		any?: int

		// The run fails if the amount results with severity CRITICAL
		// exceeds this number.
		critical?: int

		// The run fails if the amount results with severity HIGH exceeds
		// this number.
		high?: int

		// The run fails if the amount results with severity MODERATE
		// exceeds this number.
		moderate?: int

		// The run fails if the amount results with severity LOW exceeds
		// this number.
		low?: int

		// The run fails if the amount results with severity INFO exceeds
		// this number.
		info?: int
		...
	}
	...
}

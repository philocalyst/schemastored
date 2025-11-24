// Sigrid scope configuration file
//
// Analysis scope configuration file used by Sigrid
// (sigrid-says.com)
package mypackage

import "strings"

#Sigrid_scope_file_schema: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/sigrid-scope-file.schema.json")

	// When true, excludes files and directories from the analysis
	// scope based on common conventions.
	default_excludes?: bool
	exclude?:          #file_pattern_list

	// Directory depth that will be used to define components.
	component_depth?:     int
	component_base_dirs?: #file_pattern_list
	components?:          #component_list

	// Enable experimental analysis features.
	experimental?: bool
	languages!:    #language_list
	model?:        #model
	dependencychecker?: close({
		// When this *or* the 'blocklist' option is provided, OSH analysis
		// is performed for every upload.
		enabled?: bool

		// List of patterns for library names that should not be sent to
		// external services.
		blocklist?: [...string]

		// Deprecated, use 'blocklist' instead.
		blacklist?: [...string]

		// When true, transitive dependencies are also checked and
		// included in the results.
		transitive?: bool

		// List of paths and/or dependencies that should be ignored for
		// Open Source Health.
		exclude?: [...matchN(>=1, [string, {
			// Excludes all dependencies in paths matching the specified
			// regular expression.
			path!: string
			...
		}, {
			// Excludes all vulnerabilities matching the specified identifier
			// (e.g. 'CVE-123').
			vulnerability!: string
			...
		}, {
			// Excludes license risks identified in dependencies with the
			// specified name.
			license!: string
			...
		}, {
			// Excludes activity risks identified in dependencies with the
			// specified name.
			activity!: string
			...
		}])]
		model?: #model

		// List of additional technologies to analyze, which are not
		// enabled by default.
		override_enabled_technologies?: [...string]

		// List of technologies for which the analysis should be disabled.
		override_disabled_technologies?: [...string]
		source?: #dependency_checker_source
	})
	architecture?: close({
		// When true, architecture analysis will be triggered for each
		// incoming upload.
		enabled?: bool
		model?:   #model
		exclude?: #file_pattern_list

		// Deprecated. This option is obsolete.
		custom_components?: bool

		// Automatic componentization based on @sigrid:component
		// annotations in source files.
		file_annotation_components?: bool
		flatten_directories?:        #file_pattern_list
		add_system_elements?:        #system_element_list
		remove_system_elements?:     #system_element_list
		add_dependencies?:           #dependency_list
		remove_dependencies?:        #dependency_list
		undesirable_dependencies?:   #dependency_list

		// Map of system elements for which to manually override the name.
		rename?: [string]: string

		// Default is false. When true, skips automated data store
		// detection and assumes one monolithic data store.
		merge_data_stores?: bool
		grouping?:          #architecture_group_list
		component_roles?:   #architecture_component_role_list

		// Deprecated. This option is obsolete.
		history_enabled?: bool

		// Deprecated. This option is obsolete.
		history?: matchN(>=1, [bool, string])

		// Period to use for repository history analysis, default is last
		// 12 months.
		history_period_months?: int
		history_start?:         #yyyymmdd
		history_end?:           #yyyymmdd
		history_interval?:      #interval

		// Filters commits with an abnormally large amount of churn from
		// the history analysis.
		history_filter_outliers?: bool
		branch?:                  #branches

		// Set to false to disable duplication detection, improves
		// performance for huge systems.
		duplication?: bool

		// Set to false to disable co-evolution detection, improves
		// performance for huge systems.
		co_evolution?: bool

		// List of metrics that should be removed from the analysis and
		// set to N/A.
		disabled_metrics?: [...string]
		custom_patterns?: #architecture_patterns
	})
	thirdpartyfindings?: close({
		// When true, third party findings analysis will be triggered for
		// each incoming upload.
		enabled?:            bool
		disabled_analyzers?: #analyzer_list

		// List of rule IDs that should not be reported by Sigrid.
		disabled_rules?: [...string]
		enabled_analyzers?: #analyzer_list

		// List of rule IDs that should be reported by Sigrid, even though
		// they are disabled by default.
		enabled_rules?: [...string]
		include?: #file_pattern_list
		exclude?: #file_pattern_list
	})
	checkmarx?: _|_

	#analyzer_list: [...string]

	#architecture_component_role: close({
		role!:    string
		include!: #file_pattern_list
		exclude?: #file_pattern_list
	})

	#architecture_component_role_list: [...#architecture_component_role]

	#architecture_group: close({
		name!:       string
		annotation?: string
		include!:    #file_pattern_list
		exclude?:    #file_pattern_list
	})

	#architecture_group_list: [...#architecture_group]

	#architecture_pattern: {
		description!: string
		...
	}

	#architecture_patterns: [...#architecture_pattern]

	#branches: =~"^[0-9a-zA-Z]+(,[0-9a-zA-Z]+)*$"

	#component: matchN(>=1, [null, close({
		include?:  #file_pattern_list
		exclude?:  #file_pattern_list
		override?: bool
	})])

	#component_list: [...close({
		name?:    string
		include?: #file_pattern_list
		exclude?: #file_pattern_list
	})]

	#dependency: close({
		source!:        string
		target!:        string
		type?:          string
		count?:         int
		bidirectional?: bool
	})

	#dependency_checker_source: "all" | "sbom"

	#dependency_list: [...#dependency]

	#file_pattern_list: [...string]

	#interval: "week" | "month"

	#language: matchN(>=1, [close({
		name?:          #language_name
		production?:    #component
		test?:          #component
		generated?:     #component
		supplementary?: #component
	}), #language_name])

	#language_list: [...#language] & [_, ...]

	#language_name: strings.MinRunes(1)

	#model: matchN(>=1, [=~"20[0-9]{2}", int & <2100 & >=2000])

	#organization: =~"^[a-z0-9]{2,}$"

	#pattern_list: [...string]

	#system: =~"^[a-z0-9]+(-[a-z0-9]+)*$"

	#system_element: {
		name!: string
		type?: string
		...
	}

	#system_element_list: [...#system_element]

	#yyyymmdd: matchN(>=1, [=~"20\\d{2}-?\\d{2}-?\\d{2}", int & <21000000 & >=20000000])
	...
}

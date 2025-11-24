package mypackage

import "time"

#Bitrise_step: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")

	#StepModel

	#AptGetDepModel: close({
		name?:     string
		bin_name?: string
	})

	#BashStepToolkitModel: close({
		entry_file?: string
	})

	#BrewDepModel: close({
		name?:     string
		bin_name?: string
	})

	#CheckOnlyDepModel: close({
		name?: string
	})

	#DependencyModel: close({
		manager?: string
		name?:    string
	})

	#DepsModel: close({
		brew?: [...#BrewDepModel]
		apt_get?: [...#AptGetDepModel]
		check_only?: [...#CheckOnlyDepModel]
	})

	#GoStepToolkitModel: close({
		package_name!: string
	})

	#StepModel: close({
		title?:           string
		summary?:         string
		description?:     string
		website?:         string
		source_code_url?: string
		support_url?:     string
		published_at?:    time.Time
		source?:          #StepSourceModel
		asset_urls?: {
			{[=~".*"]: string}
			...
		}
		host_os_tags?: [...string]
		project_type_tags?: [...string]
		type_tags?: [...string]
		dependencies?: [...#DependencyModel]
		toolkit?:                #StepToolkitModel
		deps?:                   #DepsModel
		is_requires_admin_user?: bool
		is_always_run?:          bool
		is_skippable?:           bool
		run_if?:                 string
		timeout?:                int
		meta?: {
			{[=~".*"]: null | bool | number | string | [...] | {
				...
			}}
			...
		}
		inputs?: [...{
			{[=~".*"]: null | bool | number | string | [...] | {
				...
			}}
			...
		}]
		outputs?: [...{
			{[=~".*"]: null | bool | number | string | [...] | {
				...
			}}
			...
		}]
	})

	#StepSourceModel: close({
		git?:    string
		commit?: string
	})

	#StepToolkitModel: close({
		bash?: #BashStepToolkitModel
		go?:   #GoStepToolkitModel
	})
}

package mypackage

import "math"

#Tizen_workspace: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/tizen_workspace.json")
	auto_gen_build_files!:            bool
	type!:                            =~"^(native|web|dotnet|hybrid)$"
	profile!:                         string
	api_version!:                     math.MultipleOf(0.1)
	profiles_xml_path!:               string
	signing_profile!:                 string
	build_type!:                      =~"^(test|debug|release)$"
	rootstrap!:                       string
	compiler!:                        =~"^(llvm|gcc)$"
	skip_vs_files!:                   bool
	dotnet_cli_path!:                 string
	msbuild_path!:                    string
	dotnet_build_tool!:               =~"^(dotnet-cli|msbuild)$"
	tizen_net_version!:               =~"^((?:.?[0-9]+){3,}(?:[-a-z]+)?)$"
	tizen_net_sdk_verison!:           =~"^((?:.?[0-9]+){3,}(?:[-a-z]+)?)$"
	xamarin_forms_version!:           =~"^((?:.?[0-9]+){3,}(?:[-a-z]+)?)$"
	msbuild_tasks_version!:           =~"^((?:.?[0-9]+){3,}(?:[-a-z]+)?)$"
	tizen_wearable_circleui_version!: =~"^((?:.?[0-9]+){3,}(?:[-a-z]+)?)$"
	tizen_opentk_version!:            =~"^((?:.?[0-9]+){3,}(?:[-a-z]+)?)$"
	tizen_nuixaml_version!:           =~"^((?:.?[0-9]+){3,}(?:[-a-z]+)?)$"
	tizen_hotreload_version!:         =~"^((?:.?[0-9]+){3,}(?:[-a-z]+)?)$"
	working_folder!:                  null | string
	chrome_path!:                     string
	chrome_simulator_options!: [...string]
	chrome_simulator_data_path!: string
	tv_simulator_path!:          string
	chrome_inspector_options!: [...string]
	chrome_inspector_data_path!: string
	arch!:                       =~"^(x86|x86_64|arm|aarch64)$"
	opt!:                        bool
	src_file_patterns!: [...string]
	test_file_patterns!: [...string]
	projects!: [string]: [...string]
	...
}

// The Root Schema
//
// The hemtt.json or hemtt.toml file is used to configure your
// HEMTT Project. All examples are done using JSON, but both
// files support every feature of HEMTT. hemtt.toml will be used
// if both files are present.
package mypackage

#Hemtt_0_6_2: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/hemtt-0.6.2.json")

	// The Name Schema
	//
	// Long name of your project.
	name!: =~"^(.*)$"

	// The Prefix Schema
	//
	// Prefix used for CBA macros and the release directory name.
	prefix!: =~"^(.*)$"

	// The Author Schema
	//
	// Author of the project.
	author!: =~"^(.*)$"

	// The Version Schema
	//
	// HEMTT will look for ```addons/main/script_version.hpp``` and
	// use it for the version number. If you are not using the CBA
	// project structure or do not have that file you can add a
	// version number in the HEMTT project file.
	version?: =~"^(.*)$"

	// The Files Schema
	//
	// HEMTT will copy the files to the release directory after a
	// successful release build. Supports glob patterns.
	files?: [...=~"^(.*)$"]

	// The Include Schema
	//
	// HEMTT will include matching relative or absolute paths when
	// building.
	include?: [...=~"^(.*)$"]

	// The Exclude Schema
	//
	// HEMTT will exclude matching files when building.
	exclude?: [...=~"^(.*)$"]

	// The Optionals Schema
	//
	// HEMTT will build the specified addons from the ./optionals
	// folder.
	optionals?: [...=~"^(.*)$"]

	// The Folder_optionals Schema
	//
	// HEMTT will by default build optionals into their own mod
	// folders, which can be directly launched by the user. This can
	// be turned off to build optional PBOs directly into optionals
	// folder.
	folder_optionals?: bool

	// The Skip Schema
	//
	// HEMTT will skip building the specified addons.
	skip?: [...=~"^(.*)$"]

	// The Headerexts Schema
	//
	// HEMTT will apply specified header extensions to each PBO.
	// Supports templating.
	headerexts?: [...=~"^(.*)$"]

	// The Modname Schema
	//
	// HEMTT will use the specified mod name (without @) to form @mod
	// folder. Supports templating.
	modname?: =~"^(.*)$"

	// The Keyname Schema
	//
	// HEMTT will use the specified key name for .bikey and
	// .biprivatekey names. Supports templating.
	keyname?: =~"^(.*)$"

	// The Signame Schema
	//
	// HEMTT will use the specified signature name as part of the full
	// signature (.bisign) name. Supports templating.
	signame?: =~"^(.*)$"

	// The Sigversion Schema
	//
	// HEMTT will use the specified signature version. Currently
	// Supported: V2, V3 (Experimental).
	sigversion?: int

	// The Reuse_private_key Schema
	//
	// If set to true, HEMTT will use (and reuse)
	// releases/keys/{keyname}.biprivatekey. It will be generated if
	// it doesn't exist. The default behaviour is to generate a new
	// private key each time and discard it immediately. HEMTT
	// strongly recommends that you only reuse the key if you are
	// making a client-side mod where it will not matter if clients
	// are running different versions of the mod.
	reuse_private_key?: bool

	// The Postbuild Schema
	postbuild?: [...=~"^(.*)$"]

	// The Prebuild Schema
	prebuild?: [...=~"^(.*)$"]

	// The Releasebuild Schema
	releasebuild?: [...=~"^(.*)$"]

	// The Scripts Schema
	scripts?: [string]: #."parallel-requires-foreach-to-be-true" & {
		...
	} & {
		// The Steps Schema
		steps?: [...=~"^(.*)$"]

		// The Steps_linux Schema
		//
		// steps_windows and steps_linux can be used to run different
		// steps on the respective platforms.
		steps_linux?: [...=~"^(.*)$"]

		// The Steps_windows Schema
		//
		// steps_windows and steps_linux can be used to run different
		// steps on the respective platforms.
		steps_windows?: [...=~"^(.*)$"]

		// The Show_output Schema
		//
		// All output is hidden by default. Setting show_output will
		// display the command being executed and its output.
		show_output?: bool

		// The Foreach Schema
		//
		// Scripts can be ran for each addons. Inside prebuild the script
		// will be ran for each addon that HEMTT will build, including
		// addons that will be skipped if they are already built. Inside
		// postbuild and releasebuild only addons that were successfully
		// built with be used, excluding addons that were skipped for
		// being up to date.
		foreach?: bool

		// The Parallel Schema
		//
		// Requires foreach to be true. If a script is thread safe
		// parallel can be used to process multiple addons at a time.
		parallel?: bool
		...
	}

	#: "is-parallel-true": null | bool | number | string | [...] | {
		parallel?: true
		...
	}

	#: "parallel-requires-foreach-to-be-true": matchN(>=1, [matchN(0, [#."is-parallel-true"]), null | bool | number | string | [...] | {
		foreach!: true
		...
	}])
	...
}

// JSON schema for .NET Core project.json files
package mypackage

import (
	"list"
	"net"
	"strings"
)

#Project: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/project.json")

	// The author of the application.
	authors?: list.UniqueItems() & [...string]

	// path options
	//
	// [Deprecated] Pairs of destination folders and glob patterns
	// specifying additional files to include in the output NuGet
	// package. (data type: JSON map). Example: { "tools/":
	// "tools/**/*.*" }. Use 'files' in 'packOptions' instead.
	packInclude?: {
		...
	}

	// [Deprecated] Glob pattern to specify files to exclude from
	// publish output. (data type: string or array with glob
	// pattern(s)). Example: [ "Folder1/*.ext", "Folder2/*.ext" ].
	// Use 'publishOptions' instead.
	publishExclude?: string | [...string]

	// [Deprecated] Glob pattern to specify files to compile. (data
	// type: string or array with glob pattern(s)). Example: [
	// "Folder1/*.ext", "Folder2/*.ext" ]. Use 'compile' in
	// 'buildOptions' instead.
	compile?: string | [...string]

	// [Deprecated] Glob pattern to specify files to exclude from
	// compilation. (data type: string or array with glob
	// pattern(s)). Example: [ "Folder1/*.ext", "Folder2/*.ext" ].
	// Use 'compile' in 'buildOptions' instead.
	compileExclude?: string | [...string]

	// [Deprecated] Files to include in compilation (overrides
	// 'compileExclude'). (data type: string or array). Example: [
	// "Folder1/File1.ext", "Folder2/File2.ext" ]. Use 'compile' in
	// 'buildOptions' instead.
	compileFiles?: string | [...string]

	// [Deprecated] Glob pattern to specify files to include as
	// content. (data type: string or array with glob pattern(s)).
	// Example: [ "Folder1/*.ext", "Folder2/*.ext" ]. Use
	// 'publishOptions' to publish or 'copyToOutput' in
	// 'buildOptions' to copy to build output instead.
	content?: string | [...string]

	// [Deprecated] Glob pattern to specify files to exclude from the
	// content list. (data type: string or array with glob
	// pattern(s)). Example: [ "Folder1/*.ext", "Folder2/*.ext" ].
	// Use 'publishOptions' to publish or 'copyToOutput' in
	// 'buildOptions' to copy to build output instead.
	contentExclude?: string | [...string]

	// [Deprecated] Files to include as content (overrides
	// 'contentExclude'). (data type: string or array). Example: [
	// "Folder1/File1.ext", "Folder2/File2.ext" ]. Use
	// 'publishOptions' to publish or 'copyToOutput' in
	// 'buildOptions' to copy to build output instead.
	contentFiles?: string | [...string]

	// Glob pattern to specify files to use for preprocessing. (data
	// type: string or array with glob pattern(s)). Example: [
	// "Folder1/*.ext", "Folder2/*.ext" ]
	preprocess?: string | [...string]

	// Glob pattern to specify files to exclude from use for
	// preprocessing. (data type: string or array with glob
	// pattern(s)). Example: [ "Folder1/*.ext", "Folder2/*.ext" ]
	preprocessExclude?: string | [...string]

	// Files to include to use for preprocessing (overrides
	// 'preprocessExclude'). (data type: string or array). Example: [
	// "Folder1/File1.ext", "Folder2/File2.ext" ]
	preprocessFiles?: string | [...string]

	// [Deprecated] Glob pattern to specify files to include as
	// resources. (data type: string or array with glob pattern(s)).
	// Example: [ "Folder1/*.ext", "Folder2/*.ext" ]. Use 'embed' in
	// 'buildOptions' instead.
	resource?: string | [...string]

	// [Deprecated] Glob pattern to specify files to exclude from the
	// resources list. (data type: string or array with glob
	// pattern(s)). Example: [ "Folder1/*.ext", "Folder2/*.ext" ].
	// Use 'embed' in 'buildOptions' instead.
	resourceExclude?: string | [...string]

	// [Deprecated] Files to include as resources (overrides
	// 'resourceExclude'). (data type: string or array). Example: [
	// "Folder1/File1.ext", "Folder2/File2.ext" ]. Use 'embed' in
	// 'buildOptions' instead.
	resourceFiles?: string | [...string]

	// Glob pattern to specify files to share with dependent projects.
	// (data type: string or array with glob pattern(s)). Example: [
	// "Folder1/*.ext", "Folder2/*.ext" ]
	shared?: string | [...string]

	// Glob pattern to specify files to exclude from sharing with
	// dependent projects. (data type: string or array with glob
	// pattern(s)). Example: [ "Folder1/*.ext", "Folder2/*.ext" ]
	sharedExclude?: string | [...string]

	// Files to include for sharing with dependent projects (overrides
	// 'sharedExclude'). (data type: string or array). Example: [
	// "Folder1/File1.ext", "Folder2/File2.ext" ]
	sharedFiles?: string | [...string]

	// [Deprecated] Glob pattern to indicate files to exclude from
	// other glob patterns, in addition to the default patterns
	// specified in 'excludeBuiltIn'. (data type: string or array
	// with glob pattern(s)). Example: [ "Folder1/*.ext",
	// "Folder2/*.ext" ]. Use 'exclude' within 'compile' or 'embed'
	// instead.
	exclude?: string | [...string]

	// [Deprecated] Default glob pattern to indicate files to exclude
	// from other glob patterns. (data type: string or array with
	// glob pattern(s)). Example: [ "Folder1/*.ext", "Folder2/*.ext"
	// ]. Use 'exclude' within 'compile' or 'embed' instead.
	excludeBuiltIn?: string | [...string]

	// The name of the test runner to use with this project
	testRunner?: string

	// command options
	commands?: [string]: string
	compilationOptions?: #compilationOptions
	buildOptions?:       #buildOptions
	packOptions?:        #packOptions
	runtimeOptions?:     #runtimeOptions
	publishOptions?:     #publishOptions

	// configuration options
	//
	// Configurations are named groups of compilation settings. There
	// are two defaults built into the runtime: 'Debug' and
	// 'Release'.
	configurations?: [string]: {
		compilationOptions?: #compilationOptions
		buildOptions?:       #buildOptions
		...
	}
	dependencies?: #dependencies

	// Copyright details for the package.
	copyright?: string

	// [Deprecated] A URL for the image to use as the icon for the
	// package. This should be a 32x32-pixel .png file that has a
	// transparent background. Use this in 'packOptions' instead.
	iconUrl?: string

	// [Deprecated] A link to the license for the package. Use this in
	// 'packOptions' instead.
	licenseUrl?: string

	// [Deprecated] A Boolean value that specifies whether the client
	// needs to ensure that the package license (described by
	// licenseUrl) is accepted before the package is installed. Use
	// this in 'packOptions' instead.
	requireLicenseAcceptance?: bool

	// [Deprecated] List of owners of the package. Use this in
	// 'packOptions' instead.
	owners?: list.UniqueItems() & [...string]

	// A URL for the home page of the package.
	projectUrl?: string

	// [Deprecated] A short description of the package. Use this in
	// 'packOptions' instead.
	summary?: string

	// [Deprecated] A space-delimited list of tags and keywords that
	// describe the package. Use this in 'packOptions' instead.
	tags?: list.UniqueItems() & [...string]

	// The human-friendly title of the package
	title?: string

	// [Deprecated] A description of the changes made in each release
	// of the package. Use this in 'packOptions' instead.
	releaseNotes?: string

	// The locale ID for the package, such as en-us.
	language?: string

	// The description of the project/package.
	description?: string

	// framework options
	//
	// Target frameworks that will be built, and dependencies that are
	// specific to the build of this project for that framework.
	frameworks?: [string]: #configType

	// resource options
	//
	// Overrides the generated resource names with custom ones.
	namedResource?: [string]: string

	// repository options
	//
	// [Deprecated] Contains information about the repository where
	// the project is stored. Use this in 'packOptions' instead.
	repository?: {
		type?: "git"
		url?:  net.AbsURL
		{[!~"^(type|url)$"]: string}
	}

	// script options
	//
	// Scripts to execute during the various stages.
	scripts?: {
		precompile?:  #script
		postcompile?: #script
		prepack?:     #script
		postpack?:    #script
		prepublish?:  #script
		postpublish?: #script
		prerestore?:  #script
		postrestore?: #script
		prepare?:     #script
		...
	}

	// The version of the project/package. Examples: 1.2.3,
	// 1.2.3-beta, 1.2.3-*
	version?: string

	// tool options
	//
	// Project-specific command line tools accessible when in the
	// project.json directory.
	tools?: [string]: string | {
		version?: string
		...
	}

	// runtime options
	//
	// List of runtime identifiers supported by this project (used
	// when building standalone applications).
	runtimes?: {
		...
	}

	// Specify a unique identifier for the development time user
	// secrets of the project.
	userSecretsId?: string

	// build options
	//
	// Options that are passed to the compiler.
	#buildOptions: {
		define?: list.UniqueItems() & [...string]
		nowarn?: list.UniqueItems() & [...string]
		warningsAsErrors?: bool
		allowUnsafe?:      bool
		emitEntryPoint?:   bool
		optimize?:         bool
		platform?:         "anycpu" | "anycpu32bitpreferred" | "ARM" | "x86" | "x64" | "Itanium"
		languageVersion?:  "csharp1" | "csharp2" | "csharp3" | "csharp4" | "csharp5" | "csharp6" | "experimental"
		keyFile?:          string
		delaySign?:        bool
		publicSign?:       bool
		debugType?:        "portable" | "full" | "none"

		// Set this option to preserve reference assemblies and other
		// context data to allow for runtime compilation.
		preserveCompilationContext?: bool
		outputName?:                 string
		compilerName?:               string

		// Defines glob patterns and file path to include for compilation.
		compile?: _#defs."/definitions/buildOptions/properties/compile"
		embed?: matchN(2, [_#defs."/definitions/buildOptions/properties/compile", _])
		copyToOutput?: matchN(2, [_#defs."/definitions/buildOptions/properties/compile", _])
		xmlDoc?: bool
		additionalArguments?: [...string]
		...
	}

	// compilation options
	//
	// [Deprecated] Options that are passed to the compiler. Use
	// 'buildOptions' instead.
	#compilationOptions: {
		define?: list.UniqueItems() & [...string]
		nowarn?: list.UniqueItems() & [...string]
		warningsAsErrors?: bool
		allowUnsafe?:      bool
		emitEntryPoint?:   bool
		optimize?:         bool
		platform?:         "anycpu" | "anycpu32bitpreferred" | "ARM" | "x86" | "x64" | "Itanium"
		languageVersion?:  "csharp1" | "csharp2" | "csharp3" | "csharp4" | "csharp5" | "csharp6" | "experimental"
		keyFile?:          string
		delaySign?:        bool
		publicSign?:       bool
		debugType?:        "portable" | "full"

		// Set this option to preserve reference assemblies and other
		// context data to allow for runtime compilation
		preserveCompilationContext?: bool
		outputName?:                 string
		...
	}

	// config options
	#configType: {
		dependencies?:        #dependencies
		compilationOptions?:  #compilationOptions
		buildOptions?:        #buildOptions
		frameworkAssemblies?: #dependencies

		// Allow packages supporting these frameworks to be installed in
		// this target, regardless of the compatibility rules.
		imports?: string | [...string]
		...
	}

	// dependency options
	//
	// Each dependency is defined by a name and a version.
	// Dependencies are resolved from NuGet feeds defined by your
	// package sources and projects located in the directories
	// specified by the 'global.json' file.
	#dependencies: [string]: string | {
		version?: string
		type?:    "default" | "build" | "platform"

		// Restrict this dependency to matching only a Project or a
		// Package.
		target?:         "project" | "package"
		include?:        #libraryIncludeFlags
		exclude?:        #libraryIncludeFlags
		suppressParent?: #libraryIncludeFlags
		...
	}

	#libraryIncludeFlag: "all" | "runtime" | "compile" | "build" | "contentFiles" | "native" | "analyzers" | "none"

	#libraryIncludeFlags: matchN(1, [#libraryIncludeFlag, [...#libraryIncludeFlag]])

	// pack options
	//
	// Defines options pertaining to the packaging of the project
	// output into a NuGet package.
	#packOptions: {
		// A short description of the package.
		summary?: string

		// A space-delimited list of tags and keywords that describe the
		// package.
		tags?: list.UniqueItems() & [...string]

		// List of owners of the package.
		owners?: list.UniqueItems() & [...string]

		// A description of the changes made in each release of the
		// package.
		releaseNotes?: string

		// A URL for the image to use as the icon for the package. This
		// should be a 32x32-pixel .png file that has a transparent
		// background.
		iconUrl?: string

		// A link to the license for the package.
		licenseUrl?: string

		// A Boolean value that specifies whether the client needs to
		// ensure that the package license (described by licenseUrl) is
		// accepted before the package is installed.
		requireLicenseAcceptance?: bool

		// repository options
		//
		// Contains information about the repository where the project is
		// stored.
		repository?: {
			type?: "git"
			url?:  net.AbsURL
			{[!~"^(type|url)$"]: string}
		}
		files?: matchN(2, [_#defs."/definitions/buildOptions/properties/compile", _])
		...
	}

	#publishOptions: matchN(2, [_#defs."/definitions/buildOptions/properties/compile", _])

	// runtime options
	#runtimeOptions: {
		// config options
		configProperties?: {
			// Enables/disables server garbage collection.
			"System.GC.Server"?: bool

			// Enables/disables concurrent garbage collection.
			"System.GC.Concurrent"?: bool

			// Limits the number of heaps created by the garbage collector.
			"System.GC.HeapCount"?: int & >=0

			// Specifies the exact processors that garbage collector threads
			// should use.
			"System.GC.HeapAffinitizeMask"?: int & >=0

			// Specifies the list of processors to use for garbage collector
			// threads.
			"System.GC.GCHeapAffinitizeRanges"?: strings.MinRunes(1)

			// Specifies whether to affinitize garbage collection threads with
			// processors. To affinitize a GC thread means that it can only
			// run on its specific CPU. A heap is created for each GC thread.
			"System.GC.NoAffinitize"?: bool

			// Specifies the maximum commit size, in bytes, for the GC heap
			// and GC bookkeeping.
			"System.GC.HeapHardLimit"?: string

			// Specifies the GC heap usage as a percentage of the total
			// memory.
			"System.GC.HeapHardLimitPercent"?: number

			// Configures whether segments that should be deleted are put on a
			// standby list for future use or are released back to the
			// operating system (OS).
			"System.GC.RetainVM"?: bool

			// Specifies the threshold size, in bytes, that causes objects to
			// go on the large object heap (LOH).
			"System.GC.LOHThreshold"?: int

			// Sets the minimum number of threads for the thread pool.
			"System.Threading.ThreadPool.MinThreads"?: int & >=1

			// Sets the maximum number of threads for the thread pool.
			"System.Threading.ThreadPool.MaxThreads"?: int & >=1
			...
		}

		// framework options
		//
		// Properties of the shared framework to use when activating the
		// application.
		framework?: {
			name?:    string
			version?: string
			...
		}

		// Determines if the framework version is strictly obeyed by the
		// host.
		applyPatches?: bool
		...
	}

	// A command line script or scripts. Available variables:
	// %project:Directory% - The project directory %project:Name% -
	// The project name %project:Version% - The project version
	#script: string | [...string]

	// Defines glob patterns and file path to include for compilation.
	_#defs: "/definitions/buildOptions/properties/compile": string | [...string] | {
		// List of file globbing patterns to be included.
		include?: string | [...string]

		// List of file globbing patterns to be excluded.
		exclude?: string | [...string]

		// List of file paths to be included.
		includeFiles?: string | [...string]

		// List of file paths to be excluded.
		excludeFiles?: string | [...string]
		builtIns?: string | [...string] | {
			// List of file globbing patterns to be included.
			include?: string | [...string]

			// List of file globbing patterns to be included.
			exclude?: string | [...string]
			...
		}

		// mapping options
		//
		// Pairs of destination folders and glob patterns specifying
		// additional files to include/exclude.
		mappings?: {
			...
		}
		...
	}
	...
}

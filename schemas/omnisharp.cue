package mypackage

#Omnisharp: {
	@jsonschema(schema="http://json-schema.org/draft-04/schema#")
	@jsonschema(id="https://json.schemastore.org/omnisharp.json")

	// Used to control C# formatting
	FormattingOptions?: {
		EnableEditorConfigSupport?:                            bool
		NewLine?:                                              string
		UseTabs?:                                              bool
		TabSize?:                                              int
		IndentationSize?:                                      int
		SpacingAfterMethodDeclarationName?:                    bool
		SpaceWithinMethodDeclarationParenthesis?:              bool
		SpaceBetweenEmptyMethodDeclarationParentheses?:        bool
		SpaceAfterMethodCallName?:                             bool
		SpaceWithinMethodCallParentheses?:                     bool
		SpaceBetweenEmptyMethodCallParentheses?:               bool
		SpaceAfterControlFlowStatementKeyword?:                bool
		SpaceWithinExpressionParentheses?:                     bool
		SpaceWithinCastParentheses?:                           bool
		SpaceWithinOtherParentheses?:                          bool
		SpaceAfterCast?:                                       bool
		SpacesIgnoreAroundVariableDeclaration?:                bool
		SpaceBeforeOpenSquareBracket?:                         bool
		SpaceBetweenEmptySquareBrackets?:                      bool
		SpaceWithinSquareBrackets?:                            bool
		SpaceAfterColonInBaseTypeDeclaration?:                 bool
		SpaceAfterComma?:                                      bool
		SpaceAfterDot?:                                        bool
		SpaceAfterSemicolonsInForStatement?:                   bool
		SpaceBeforeColonInBaseTypeDeclaration?:                bool
		SpaceBeforeComma?:                                     bool
		SpaceBeforeDot?:                                       bool
		SpaceBeforeSemicolonsInForStatement?:                  bool
		SpacingAroundBinaryOperator?:                          string
		IndentBraces?:                                         bool
		IndentBlock?:                                          bool
		IndentSwitchSection?:                                  bool
		IndentSwitchCaseSection?:                              bool
		IndentSwitchCaseSectionWhenBlock?:                     bool
		LabelPositioning?:                                     string
		WrappingPreserveSingleLine?:                           bool
		WrappingKeepStatementsOnSingleLine?:                   bool
		NewLinesForBracesInTypes?:                             bool
		NewLinesForBracesInMethods?:                           bool
		NewLinesForBracesInProperties?:                        bool
		NewLinesForBracesInAccessors?:                         bool
		NewLinesForBracesInAnonymousMethods?:                  bool
		NewLinesForBracesInControlBlocks?:                     bool
		NewLinesForBracesInAnonymousTypes?:                    bool
		NewLinesForBracesInObjectCollectionArrayInitializers?: bool
		NewLinesForBracesInLambdaExpressionBody?:              bool
		NewLineForElse?:                                       bool
		NewLineForCatch?:                                      bool
		NewLineForFinally?:                                    bool
		NewLineForMembersInObjectInit?:                        bool
		NewLineForMembersInAnonymousTypes?:                    bool
		NewLineForClausesInQuery?:                             bool
		...
	}

	// Used to define refactorings, code actions and analyzer
	// locations that OmniSharp should use (i.e. Roslynator)
	RoslynExtensionsOptions?: {
		EnableDecompilationSupport?: bool

		// If set to false, only refactorings are available
		EnableAnalyzersSupport?:    bool
		DocumentAnalysisTimeoutMs?: int
		LocationPaths?: [...string]
		...
	}

	// Used to define which directories and files should be included
	// in OmniSharp's project file / solution file discovery process.
	// Not individual .cs files.
	FileOptions?: {
		// Recommended for manual editing
		SystemExcludeSearchPatterns?: [...string]

		// Can be used by tools such as VS Code to automatically share its
		// exclusion settings with OmniSharp
		ExcludeSearchPatterns?: [...string]
		...
	}
	RenameOptions?: {
		RenameOverloads?:  bool
		RenameInStrings?:  bool
		RenameInComments?: bool
		...
	}
	ImplementTypeOptions?: {
		InsertionBehavior?:          "WithOtherMembersOfTheSameKind" | "AtTheEnd"
		PropertyGenerationBehavior?: "PreferThrowingProperties" | "PreferAutoProperties"
		...
	}
	Plugins?: {
		LocationPaths?: [...string]
		...
	}

	// Used to configure MSBuild solutions and projects
	msbuild?: {
		enabled?: bool

		// Value of ToolsVersion to use when building projects passed to
		// this task
		ToolsVersion?: matchN(>=1, ["Current" | "2.0" | "3.5" | "4.0" | "15.0", string])
		VisualStudioVersion?: string

		// Build configuration used for project evaluation
		Configuration?: matchN(>=1, ["Debug" | "Release", string])

		// Specifies which version of the Common Language Runtime (CLR)
		// use for project evaluation
		Platform?: matchN(>=1, ["AnyCPU" | "x86" | "x64" | "ARM" | "ARM64" | "Itanium", string])
		EnablePackageAutoRestore?: bool

		// MSBuild extensions path. On Standalone this defaults to the
		// MSBuild folder. In VisualStudio mode this folder will be
		// %VSINSTALLDIR%\MSBuild
		MSBuildExtensionsPath?: string

		// Root directory where the target framework will be looked for.
		// Uses default path if this is null
		TargetFrameworkRootPath?: string

		// Path to the Sdks folder for this MSBuild instance
		MSBuildSDKsPath?:   string
		RoslynTargetsPath?: string

		// Local Roslyn path (e.g. <MSBuildPath>/Current/Bin/Roslyn)
		CscToolPath?: string

		// FileName of C# compiler
		CscToolExe?: string

		// If true, MSBuild project system will only be loading projects
		// for files that were opened in the editor as well as referenced
		// projects, recursively
		loadProjectsOnDemand?: bool
		...
	}

	// Used to configure C# scripting (CSX files)
	script?: {
		enabled?: bool
		defaultTargetFramework?: matchN(>=1, ["netstandard1.0" | "netstandard1.1" | "netstandard1.2" | "netstandard1.3" | "netstandard1.4" | "netstandard1.5" | "netstandard1.6" | "netstandard2.0" | "netstandard2.1" | "netcoreapp1.0" | "netcoreapp1.1" | "netcoreapp2.0" | "netcoreapp2.1" | "netcoreapp2.2" | "netcoreapp3.0" | "netcoreapp3.1" | "net11" | "net20" | "net35" | "net40" | "net403" | "net45" | "net451" | "net452" | "net46" | "net461" | "net462" | "net47" | "net471" | "net472" | "net48", string])
		enableScriptNuGetReferences?: bool

		// A response file (.rsp) is used to provide the command line
		// arguments that are used to run the roslyn script compiler
		// process. You can use this to override the default namespace
		// includes among other things.
		rspFilePath?: string
		...
	}

	// Used to configure Cake (cake files)
	cake?: {
		enabled?:    bool
		bakeryPath?: string
		...
	}
	...
}

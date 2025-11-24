// Pyright Configuration Schema
package mypackage

#Partial_pyright: {
	@jsonschema(schema="http://json-schema.org/draft-07/schema#")
	@jsonschema(id="https://json.schemastore.org/partial-pyright.json")

	// Path to configuration file that this configuration extends
	//
	// Path to another `.json` or `.toml` file that is used as a "base
	// configuration", allowing this configuration to inherit
	// configuration settings. Top-level keys within this
	// configuration overwrite top-level keys in the base
	// configuration. Multiple levels of inheritance are supported.
	// Relative paths specified in a configuration file are resolved
	// relative to the location of that configuration file.
	extends?: string

	// Files and directories included in type analysis
	//
	// Paths of directories or files that should be considered part of
	// the project. If no paths are specified, pyright defaults to
	// the directory that contains the config file. Paths may contain
	// wildcard characters: `**` (a directory or multiple levels of
	// directories), `*` (a sequence of zero or more characters), or
	// `?` (a single character). If no include paths are specified,
	// the root path for the workspace is assumed.
	include?: [...string]

	// Files and directories excluded from type analysis
	//
	// Paths of directories or files that should not be considered
	// part of the project. These override the includes directories
	// and files, allowing specific subdirectories to be excluded.
	// Note that files in the exclude paths may still be included in
	// the analysis if they are referenced (imported) by source files
	// that are not excluded. Paths may contain wildcard characters:
	// `**` (a directory or multiple levels of directories), `*` (a
	// sequence of zero or more characters), or `?` (a single
	// character). If no exclude paths are specified, Pyright
	// automatically excludes the following: `**/node_modules`,
	// `**/__pycache__`, `**/.*` and any virtual environment
	// directories.
	exclude?: [...string]

	// Files and directories whose diagnostics are suppressed
	//
	// Paths of directories or files whose diagnostic output (errors
	// and warnings) should be suppressed even if they are an
	// included file or within the transitive closure of an included
	// file. Paths may contain wildcard characters: `**` (a directory
	// or multiple levels of directories), `*` (a sequence of zero or
	// more characters), or `?` (a single character).
	ignore?: [...string]

	// Files and directories that should use "strict" type checking
	// rules
	//
	// Paths of directories or files that should use "strict" analysis
	// if they are included. This is the same as manually adding a `#
	// pyright: strict` comment. In strict mode, most type-checking
	// rules are enabled. Paths may contain wildcard characters: `**`
	// (a directory or multiple levels of directories), `*` (a
	// sequence of zero or more characters), or `?` (a single
	// character).
	strict?: [...string]

	// Identifiers that should be treated as constants
	//
	// Set of identifiers that should be assumed to contain a constant
	// value wherever used within this program. For example, `{
	// "DEBUG": true }` indicates that pyright should assume that the
	// identifier `DEBUG` will always be equal to `True`. If this
	// identifier is used within a conditional expression (such as
	// `if not DEBUG:`) pyright will use the indicated value to
	// determine whether the guarded block is reachable or not.
	// Member expressions that reference one of these constants (e.g.
	// `my_module.DEBUG`) are also supported.
	defineConstant?: [string]: bool | string

	// Specifies the default rule set to use for type checking
	//
	// Specifies the default rule set to use. Some rules can be
	// overridden using additional configuration flags documented
	// below. If set to `off`, all type-checking rules are disabled,
	// but Python syntax and semantic errors are still reported.
	typeCheckingMode?: "off" | "basic" | "standard" | "strict"

	// Use library implementations to extract type information when
	// type stub is not present
	//
	// Determines whether pyright reads, parses and analyzes library
	// code to extract type information in the absence of type stub
	// files. Type information will typically be incomplete. We
	// recommend using type stubs where possible.
	useLibraryCodeForTypes?: bool

	// Path to directory containing `typeshed` type stub files
	//
	// Path to a directory that contains `typeshed` type stub files.
	// Pyright ships with a bundled copy of `typeshed` type stubs. If
	// you want to use a different version of `typeshed` stubs, you
	// can clone the `typeshed` GitHub repo
	// (https://github.com/python/typeshed) to a local directory and
	// reference the location with this path. This option is useful
	// if you're actively contributing updates to `typeshed`.
	typeshedPath?: string

	// Path to directory containing custom type stub files
	//
	// Path to a directory that contains custom type stubs. Each
	// package's type stub file(s) are expected to be in its own
	// subdirectory.
	stubPath?:                            string
	disableBytesTypePromotions?:          #disableBytesTypePromotions
	strictListInference?:                 #strictListInference
	strictSetInference?:                  #strictSetInference
	strictDictionaryInference?:           #strictDictionaryInference
	analyzeUnannotatedFunctions?:         #analyzeUnannotatedFunctions
	strictParameterNoneValue?:            #strictParameterNoneValue
	enableExperimentalFeatures?:          #enableExperimentalFeatures
	enableTypeIgnoreComments?:            #enableTypeIgnoreComments
	enableReachabilityAnalysis?:          #enableReachabilityAnalysis
	deprecateTypingAliases?:              #deprecateTypingAliases
	reportGeneralTypeIssues?:             #reportGeneralTypeIssues
	reportPropertyTypeMismatch?:          #reportPropertyTypeMismatch
	reportFunctionMemberAccess?:          #reportFunctionMemberAccess
	reportMissingImports?:                #reportMissingImports
	reportMissingModuleSource?:           #reportMissingModuleSource
	reportInvalidTypeForm?:               #reportInvalidTypeForm
	reportMissingTypeStubs?:              #reportMissingTypeStubs
	reportImportCycles?:                  #reportImportCycles
	reportUnusedImport?:                  #reportUnusedImport
	reportUnusedClass?:                   #reportUnusedClass
	reportUnusedFunction?:                #reportUnusedFunction
	reportUnusedVariable?:                #reportUnusedVariable
	reportDuplicateImport?:               #reportDuplicateImport
	reportWildcardImportFromLibrary?:     #reportWildcardImportFromLibrary
	reportAbstractUsage?:                 #reportAbstractUsage
	reportArgumentType?:                  #reportArgumentType
	reportAssertTypeFailure?:             #reportAssertTypeFailure
	reportAssignmentType?:                #reportAssignmentType
	reportAttributeAccessIssue?:          #reportAttributeAccessIssue
	reportCallIssue?:                     #reportCallIssue
	reportInconsistentOverload?:          #reportInconsistentOverload
	reportIndexIssue?:                    #reportIndexIssue
	reportInvalidTypeArguments?:          #reportInvalidTypeArguments
	reportNoOverloadImplementation?:      #reportNoOverloadImplementation
	reportOperatorIssue?:                 #reportOperatorIssue
	reportOptionalSubscript?:             #reportOptionalSubscript
	reportOptionalMemberAccess?:          #reportOptionalMemberAccess
	reportOptionalCall?:                  #reportOptionalCall
	reportOptionalIterable?:              #reportOptionalIterable
	reportOptionalContextManager?:        #reportOptionalContextManager
	reportOptionalOperand?:               #reportOptionalOperand
	reportRedeclaration?:                 #reportRedeclaration
	reportReturnType?:                    #reportReturnType
	reportTypedDictNotRequiredAccess?:    #reportTypedDictNotRequiredAccess
	reportUntypedFunctionDecorator?:      #reportUntypedFunctionDecorator
	reportUntypedClassDecorator?:         #reportUntypedClassDecorator
	reportUntypedBaseClass?:              #reportUntypedBaseClass
	reportUntypedNamedTuple?:             #reportUntypedNamedTuple
	reportPrivateUsage?:                  #reportPrivateUsage
	reportTypeCommentUsage?:              #reportTypeCommentUsage
	reportPrivateImportUsage?:            #reportPrivateImportUsage
	reportConstantRedefinition?:          #reportConstantRedefinition
	reportDeprecated?:                    #reportDeprecated
	reportIncompatibleMethodOverride?:    #reportIncompatibleMethodOverride
	reportIncompatibleVariableOverride?:  #reportIncompatibleVariableOverride
	reportInconsistentConstructor?:       #reportInconsistentConstructor
	reportOverlappingOverload?:           #reportOverlappingOverload
	reportPossiblyUnboundVariable?:       #reportPossiblyUnboundVariable
	reportMissingSuperCall?:              #reportMissingSuperCall
	reportUninitializedInstanceVariable?: #reportUninitializedInstanceVariable
	reportInvalidStringEscapeSequence?:   #reportInvalidStringEscapeSequence
	reportUnknownParameterType?:          #reportUnknownParameterType
	reportUnknownArgumentType?:           #reportUnknownArgumentType
	reportUnknownLambdaType?:             #reportUnknownLambdaType
	reportUnknownVariableType?:           #reportUnknownVariableType
	reportUnknownMemberType?:             #reportUnknownMemberType
	reportMissingParameterType?:          #reportMissingParameterType
	reportMissingTypeArgument?:           #reportMissingTypeArgument
	reportInvalidTypeVarUse?:             #reportInvalidTypeVarUse
	reportCallInDefaultInitializer?:      #reportCallInDefaultInitializer
	reportUnnecessaryIsInstance?:         #reportUnnecessaryIsInstance
	reportUnnecessaryCast?:               #reportUnnecessaryCast
	reportUnnecessaryComparison?:         #reportUnnecessaryComparison
	reportUnnecessaryContains?:           #reportUnnecessaryContains
	reportAssertAlwaysTrue?:              #reportAssertAlwaysTrue
	reportSelfClsParameterName?:          #reportSelfClsParameterName
	reportImplicitStringConcatenation?:   #reportImplicitStringConcatenation
	reportUnboundVariable?:               #reportUnboundVariable
	reportUnhashable?:                    #reportUnhashable
	reportUndefinedVariable?:             #reportUndefinedVariable
	reportInvalidStubStatement?:          #reportInvalidStubStatement
	reportIncompleteStub?:                #reportIncompleteStub
	reportUnsupportedDunderAll?:          #reportUnsupportedDunderAll
	reportUnusedCallResult?:              #reportUnusedCallResult
	reportUnusedCoroutine?:               #reportUnusedCoroutine
	reportUnusedExcept?:                  #reportUnusedExcept
	reportUnusedExpression?:              #reportUnusedExpression
	reportUnnecessaryTypeIgnoreComment?:  #reportUnnecessaryTypeIgnoreComment
	reportMatchNotExhaustive?:            #reportMatchNotExhaustive
	reportUnreachable?:                   #reportUnreachable
	reportImplicitOverride?:              #reportImplicitOverride
	extraPaths?:                          #extraPaths
	pythonVersion?:                       #pythonVersion
	pythonPlatform?:                      #pythonPlatform

	// Path to directory containing a folder of virtual environments
	//
	// Path to a directory containing one or more subdirectories, each
	// of which contains a virtual environment. When used in
	// conjunction with a `venv` setting, pyright will search for
	// imports in the virtual environment's site-packages directory
	// rather than the paths specified by the default Python
	// interpreter. If you are working on a project with other
	// developers, it is best not to specify this setting in the
	// config file, since this path will typically differ for each
	// developer. Instead, it can be specified on the command line or
	// in a per-user setting.
	venvPath?: string

	// Name of virtual environment subdirectory within `venvPath`
	//
	// Used in conjunction with the `venvPath`, specifies the virtual
	// environment to use.
	venv?: string

	// Output verbose logging
	//
	// Specifies whether output logs should be verbose. This is useful
	// when diagnosing certain problems like import resolution
	// issues.
	verboseOutput?: bool

	// Analysis settings to use for specified subdirectories of code
	//
	// Specifies a list of execution environments. Execution
	// environments are searched from start to finish by comparing
	// the path of a source file with the root path specified in the
	// execution environment.
	executionEnvironments?: [...{
		// Path to code subdirectory to which these settings apply
		//
		// Root path for the code that will execute within this execution
		// environment.
		root!:                                string
		disableBytesTypePromotions?:          #disableBytesTypePromotions
		strictListInference?:                 #strictListInference
		strictSetInference?:                  #strictSetInference
		strictDictionaryInference?:           #strictDictionaryInference
		analyzeUnannotatedFunctions?:         #analyzeUnannotatedFunctions
		strictParameterNoneValue?:            #strictParameterNoneValue
		enableExperimentalFeatures?:          #enableExperimentalFeatures
		enableTypeIgnoreComments?:            #enableTypeIgnoreComments
		enableReachabilityAnalysis?:          #enableReachabilityAnalysis
		deprecateTypingAliases?:              #deprecateTypingAliases
		reportGeneralTypeIssues?:             #reportGeneralTypeIssues
		reportPropertyTypeMismatch?:          #reportPropertyTypeMismatch
		reportFunctionMemberAccess?:          #reportFunctionMemberAccess
		reportMissingImports?:                #reportMissingImports
		reportMissingModuleSource?:           #reportMissingModuleSource
		reportInvalidTypeForm?:               #reportInvalidTypeForm
		reportMissingTypeStubs?:              #reportMissingTypeStubs
		reportImportCycles?:                  #reportImportCycles
		reportUnusedImport?:                  #reportUnusedImport
		reportUnusedClass?:                   #reportUnusedClass
		reportUnusedFunction?:                #reportUnusedFunction
		reportUnusedVariable?:                #reportUnusedVariable
		reportDuplicateImport?:               #reportDuplicateImport
		reportWildcardImportFromLibrary?:     #reportWildcardImportFromLibrary
		reportAbstractUsage?:                 #reportAbstractUsage
		reportArgumentType?:                  #reportArgumentType
		reportAssertTypeFailure?:             #reportAssertTypeFailure
		reportAssignmentType?:                #reportAssignmentType
		reportAttributeAccessIssue?:          #reportAttributeAccessIssue
		reportCallIssue?:                     #reportCallIssue
		reportInconsistentOverload?:          #reportInconsistentOverload
		reportIndexIssue?:                    #reportIndexIssue
		reportInvalidTypeArguments?:          #reportInvalidTypeArguments
		reportNoOverloadImplementation?:      #reportNoOverloadImplementation
		reportOperatorIssue?:                 #reportOperatorIssue
		reportOptionalSubscript?:             #reportOptionalSubscript
		reportOptionalMemberAccess?:          #reportOptionalMemberAccess
		reportOptionalCall?:                  #reportOptionalCall
		reportOptionalIterable?:              #reportOptionalIterable
		reportOptionalContextManager?:        #reportOptionalContextManager
		reportOptionalOperand?:               #reportOptionalOperand
		reportRedeclaration?:                 #reportRedeclaration
		reportReturnType?:                    #reportReturnType
		reportTypedDictNotRequiredAccess?:    #reportTypedDictNotRequiredAccess
		reportUntypedFunctionDecorator?:      #reportUntypedFunctionDecorator
		reportUntypedClassDecorator?:         #reportUntypedClassDecorator
		reportUntypedBaseClass?:              #reportUntypedBaseClass
		reportUntypedNamedTuple?:             #reportUntypedNamedTuple
		reportPrivateUsage?:                  #reportPrivateUsage
		reportTypeCommentUsage?:              #reportTypeCommentUsage
		reportPrivateImportUsage?:            #reportPrivateImportUsage
		reportConstantRedefinition?:          #reportConstantRedefinition
		reportDeprecated?:                    #reportDeprecated
		reportIncompatibleMethodOverride?:    #reportIncompatibleMethodOverride
		reportIncompatibleVariableOverride?:  #reportIncompatibleVariableOverride
		reportInconsistentConstructor?:       #reportInconsistentConstructor
		reportOverlappingOverload?:           #reportOverlappingOverload
		reportPossiblyUnboundVariable?:       #reportPossiblyUnboundVariable
		reportMissingSuperCall?:              #reportMissingSuperCall
		reportUninitializedInstanceVariable?: #reportUninitializedInstanceVariable
		reportInvalidStringEscapeSequence?:   #reportInvalidStringEscapeSequence
		reportUnknownParameterType?:          #reportUnknownParameterType
		reportUnknownArgumentType?:           #reportUnknownArgumentType
		reportUnknownLambdaType?:             #reportUnknownLambdaType
		reportUnknownVariableType?:           #reportUnknownVariableType
		reportUnknownMemberType?:             #reportUnknownMemberType
		reportMissingParameterType?:          #reportMissingParameterType
		reportMissingTypeArgument?:           #reportMissingTypeArgument
		reportInvalidTypeVarUse?:             #reportInvalidTypeVarUse
		reportCallInDefaultInitializer?:      #reportCallInDefaultInitializer
		reportUnnecessaryIsInstance?:         #reportUnnecessaryIsInstance
		reportUnnecessaryCast?:               #reportUnnecessaryCast
		reportUnnecessaryComparison?:         #reportUnnecessaryComparison
		reportUnnecessaryContains?:           #reportUnnecessaryContains
		reportAssertAlwaysTrue?:              #reportAssertAlwaysTrue
		reportSelfClsParameterName?:          #reportSelfClsParameterName
		reportImplicitStringConcatenation?:   #reportImplicitStringConcatenation
		reportUnboundVariable?:               #reportUnboundVariable
		reportUnhashable?:                    #reportUnhashable
		reportUndefinedVariable?:             #reportUndefinedVariable
		reportInvalidStubStatement?:          #reportInvalidStubStatement
		reportIncompleteStub?:                #reportIncompleteStub
		reportUnsupportedDunderAll?:          #reportUnsupportedDunderAll
		reportUnusedCallResult?:              #reportUnusedCallResult
		reportUnusedCoroutine?:               #reportUnusedCoroutine
		reportUnusedExcept?:                  #reportUnusedExcept
		reportUnusedExpression?:              #reportUnusedExpression
		reportUnnecessaryTypeIgnoreComment?:  #reportUnnecessaryTypeIgnoreComment
		reportMatchNotExhaustive?:            #reportMatchNotExhaustive
		reportUnreachable?:                   #reportUnreachable
		reportImplicitOverride?:              #reportImplicitOverride
		extraPaths?:                          #extraPaths
		pythonVersion?:                       #pythonVersion
		pythonPlatform?:                      #pythonPlatform
		...
	}]

	// Analyze and report diagnostics for functions that have no
	// annotations
	//
	// Analyze and report errors for functions and methods that have
	// no type annotations for input parameters or return types.
	#analyzeUnannotatedFunctions: bool

	// Treat typing-specific aliases to standard types as deprecated
	//
	// PEP 585 indicates that aliases to types in standard collections
	// that were introduced solely to support generics are deprecated
	// as of Python 3.9. This switch controls whether these are
	// treated as deprecated. This applies only when `pythonVersion`
	// is 3.9 or newer. The default value for this setting is `false`
	// but may be switched to `true` in the future.
	#deprecateTypingAliases: bool

	#diagnostic: "none" | "information" | "warning" | "error" | true | false

	// Do not treat `bytearray` and `memoryview` as implicit subtypes
	// of `bytes`
	//
	// Disables legacy behavior where `bytearray` and `memoryview` are
	// considered subtypes of bytes. PEP 688 deprecates this
	// behavior, but this switch is provided to restore the older
	// behavior.
	#disableBytesTypePromotions: bool

	// Enable the use of experimental features that are not part of
	// the Python typing spec
	//
	// Enables a set of experimental (mostly undocumented) features
	// that correspond to proposed or exploratory changes to the
	// Python typing standard. These features will likely change or
	// be removed, so they should not be used except for
	// experimentation purposes.
	#enableExperimentalFeatures: bool

	// Identify code determined to be unreachable through type
	// analysis
	//
	// If enabled, code that is determined to be unreachable by type
	// analysis is reported using a tagged hint. This setting does
	// not affect code that is determined to be unreachable
	// independent of type analysis; such code is always reported as
	// unreachable using a tagged hint. This setting also has no
	// effect when using the command-line version of pyright because
	// it never emits tagged hints for unreachable code.
	#enableReachabilityAnalysis: bool

	// Allow `# type: ignore` comments
	//
	// PEP 484 defines support for `# type: ignore` comments. This
	// switch enables or disables support for these comments. This
	// does not affect `# pyright: ignore` comments.
	#enableTypeIgnoreComments: bool

	// Additional import search resolution paths
	//
	// Additional search paths that will be used when searching for
	// modules imported by files.
	#extraPaths: [...string]

	// Python platform to assume during type analysis
	//
	// Specifies the target platform that will be used to execute the
	// source code. Should be one of `Windows`, `Darwin`, `Linux`, or
	// `All`. If specified, pyright will tailor its use of type stub
	// files, which conditionalize type definitions based on the
	// platform. If no platform is specified, pyright will use the
	// current platform.
	#pythonPlatform: "Windows" | "Darwin" | "Linux" | "All"

	// Python version to assume during type analysis
	//
	// Specifies the version of Python that will be used to execute
	// the source code. The version should be specified as a string
	// in the format `M.m` where `M` is the major version and `m` is
	// the minor (e.g. `3.0` or `3.6`). If a version is provided,
	// pyright will generate errors if the source code makes use of
	// language features that are not supported in that version. It
	// will also tailor its use of type stub files, which
	// conditionalizes type definitions based on the version. If no
	// version is specified, pyright will use the version of the
	// current python interpreter, if one is present.
	#pythonVersion: =~"^3\\.[0-9]+$"

	#reportAbstractUsage: #diagnostic

	#reportArgumentType: #diagnostic

	#reportAssertAlwaysTrue: #diagnostic

	#reportAssertTypeFailure: #diagnostic

	#reportAssignmentType: #diagnostic

	#reportAttributeAccessIssue: #diagnostic

	#reportCallInDefaultInitializer: #diagnostic

	#reportCallIssue: #diagnostic

	#reportConstantRedefinition: #diagnostic

	#reportDeprecated: #diagnostic

	#reportDuplicateImport: #diagnostic

	#reportFunctionMemberAccess: #diagnostic

	#reportGeneralTypeIssues: #diagnostic

	#reportImplicitOverride: #diagnostic

	#reportImplicitStringConcatenation: #diagnostic

	#reportImportCycles: #diagnostic

	#reportIncompatibleMethodOverride: #diagnostic

	#reportIncompatibleVariableOverride: #diagnostic

	#reportIncompleteStub: #diagnostic

	#reportInconsistentConstructor: #diagnostic

	#reportInconsistentOverload: #diagnostic

	#reportIndexIssue: #diagnostic

	#reportInvalidStringEscapeSequence: #diagnostic

	#reportInvalidStubStatement: #diagnostic

	#reportInvalidTypeArguments: #diagnostic

	#reportInvalidTypeForm: #diagnostic

	#reportInvalidTypeVarUse: #diagnostic

	#reportMatchNotExhaustive: #diagnostic

	#reportMissingImports: #diagnostic

	#reportMissingModuleSource: #diagnostic

	#reportMissingParameterType: #diagnostic

	#reportMissingSuperCall: #diagnostic

	#reportMissingTypeArgument: #diagnostic

	#reportMissingTypeStubs: #diagnostic

	#reportNoOverloadImplementation: #diagnostic

	#reportOperatorIssue: #diagnostic

	#reportOptionalCall: #diagnostic

	#reportOptionalContextManager: #diagnostic

	#reportOptionalIterable: #diagnostic

	#reportOptionalMemberAccess: #diagnostic

	#reportOptionalOperand: #diagnostic

	#reportOptionalSubscript: #diagnostic

	#reportOverlappingOverload: #diagnostic

	#reportPossiblyUnboundVariable: #diagnostic

	#reportPrivateImportUsage: #diagnostic

	#reportPrivateUsage: #diagnostic

	#reportPropertyTypeMismatch: #diagnostic

	#reportRedeclaration: #diagnostic

	#reportReturnType: #diagnostic

	#reportSelfClsParameterName: #diagnostic

	#reportTypeCommentUsage: #diagnostic

	#reportTypedDictNotRequiredAccess: #diagnostic

	#reportUnboundVariable: #diagnostic

	#reportUndefinedVariable: #diagnostic

	#reportUnhashable: #diagnostic

	#reportUninitializedInstanceVariable: #diagnostic

	#reportUnknownArgumentType: #diagnostic

	#reportUnknownLambdaType: #diagnostic

	#reportUnknownMemberType: #diagnostic

	#reportUnknownParameterType: #diagnostic

	#reportUnknownVariableType: #diagnostic

	#reportUnnecessaryCast: #diagnostic

	#reportUnnecessaryComparison: #diagnostic

	#reportUnnecessaryContains: #diagnostic

	#reportUnnecessaryIsInstance: #diagnostic

	#reportUnnecessaryTypeIgnoreComment: #diagnostic

	#reportUnreachable: #diagnostic

	#reportUnsupportedDunderAll: #diagnostic

	#reportUntypedBaseClass: #diagnostic

	#reportUntypedClassDecorator: #diagnostic

	#reportUntypedFunctionDecorator: #diagnostic

	#reportUntypedNamedTuple: #diagnostic

	#reportUnusedCallResult: #diagnostic

	#reportUnusedClass: #diagnostic

	#reportUnusedCoroutine: #diagnostic

	#reportUnusedExcept: #diagnostic

	#reportUnusedExpression: #diagnostic

	#reportUnusedFunction: #diagnostic

	#reportUnusedImport: #diagnostic

	#reportUnusedVariable: #diagnostic

	#reportWildcardImportFromLibrary: #diagnostic

	// Infer strict types for dictionary expressions
	//
	// When inferring the type of a dictionary's keys and values, use
	// strict type assumptions. For example, the expression `{'a': 1,
	// 'b': 'a'}` could be inferred to be of type `dict[str, Any]` or
	// `dict[str, int | str]`. If this setting is `true`, it will use
	// the latter (stricter) type.
	#strictDictionaryInference: bool

	// Infer strict types for list expressions
	//
	// When inferring the type of a list, use strict type assumptions.
	// For example, the expression `[1, 'a', 3.4]` could be inferred
	// to be of type `list[Any]` or `list[int | str | float]`. If
	// this setting is `true`, it will use the latter (stricter)
	// type.
	#strictListInference: bool

	// Allow implicit Optional when default parameter value is None
	//
	// PEP 484 indicates that when a function parameter is assigned a
	// default value of `None`, its type should implicitly be
	// `Optional` even if the explicit type is not. When enabled,
	// this rule requires that parameter type annotations use
	// `Optional` explicitly in this case.
	#strictParameterNoneValue: bool

	// Infer strict types for set expressions
	//
	// When inferring the type of a set, use strict type assumptions.
	// For example, the expression `{1, 'a', 3.4}` could be inferred
	// to be of type `set[Any]` or `set[int | str | float]`. If this
	// setting is `true`, it will use the latter (stricter) type.
	#strictSetInference: bool
	...
}
